import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/site_content.dart';
import '../utils/carousel_scroll.dart';
import 'icons.dart';

String carouselTrackId(String projectSlug) {
  final sanitized = projectSlug.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '-');
  return 'carousel-track-$sanitized';
}

class ProjectCarousel extends StatefulComponent {
  const ProjectCarousel({
    required this.projectSlug,
    super.key,
  });

  final String projectSlug;

  @override
  State<ProjectCarousel> createState() => _ProjectCarouselState();
}

class _ProjectCarouselState extends State<ProjectCarousel> {
  int currentIndex = 0;
  int? _pendingTargetIndex;
  Timer? _pendingTimer;

  ProjectEntry get _project => SiteContent.projects.firstWhere(
    (entry) => entry.slug == component.projectSlug,
    orElse: () => SiteContent.projects.first,
  );

  String get _trackId => carouselTrackId(component.projectSlug);

  @override
  void didUpdateComponent(ProjectCarousel oldComponent) {
    super.didUpdateComponent(oldComponent);
    if (oldComponent.projectSlug != component.projectSlug) {
      _clearPendingTarget();
      currentIndex = 0;
      scrollCarouselToIndex(_trackId, 0, smooth: false);
    }
  }

  @override
  void dispose() {
    _pendingTimer?.cancel();
    super.dispose();
  }

  void _clearPendingTarget() {
    _pendingTimer?.cancel();
    _pendingTimer = null;
    _pendingTargetIndex = null;
  }

  void _goTo(int index, int total) {
    if (total <= 0) return;

    final targetIndex = ((index % total) + total) % total;
    _clearPendingTarget();
    _pendingTargetIndex = targetIndex;
    _pendingTimer = Timer(const Duration(milliseconds: 700), _clearPendingTarget);

    setState(() {
      currentIndex = targetIndex;
    });
    scrollCarouselToIndex(_trackId, targetIndex);
  }

  void _previous(int total) => _goTo(currentIndex - 1, total);

  void _next(int total) => _goTo(currentIndex + 1, total);

  void _onTrackScroll(int total) {
    final index = readCarouselSlideIndex(_trackId, total);
    if (index == null) return;

    if (_pendingTargetIndex case final pending?) {
      if (index == pending) {
        _clearPendingTarget();
      } else {
        return;
      }
    }

    if (index != currentIndex) {
      setState(() {
        currentIndex = index;
      });
    }
  }

  void _onTrackScrollEnd(int total) {
    _clearPendingTarget();
    final index = readCarouselSlideIndex(_trackId, total);
    if (index != null && index != currentIndex) {
      setState(() {
        currentIndex = index;
      });
    }
  }

  @override
  Component build(BuildContext context) {
    final slides = _project.slides;
    if (slides.isEmpty) {
      return const Component.empty();
    }

    final safeIndex = currentIndex.clamp(0, slides.length - 1);
    final slide = slides[safeIndex];
    final slideNum = (safeIndex + 1).toString().padLeft(2, '0');
    final totalNum = slides.length.toString().padLeft(2, '0');
    final hasPlaceholder = slides.any((entry) => entry.imageSrc == null);
    final viewportClasses = hasPlaceholder
        ? 'carousel-viewport carousel-viewport--has-placeholder'
        : 'carousel-viewport';

    return div(
      classes: 'carousel-shell',
      attributes: {
        'role': 'region',
        'aria-roledescription': 'carousel',
        'aria-label': '${_project.name} screenshots',
      },
      [
        // Screenshot Viewport
        div(classes: viewportClasses, [
          div(
            id: _trackId,
            classes: 'carousel-track',
            events: {
              'scroll': (_) => _onTrackScroll(slides.length),
              'scrollend': (_) => _onTrackScrollEnd(slides.length),
              'pointerdown': (_) => _clearPendingTarget(),
              'touchstart': (_) => _clearPendingTarget(),
              'wheel': (_) => _clearPendingTarget(),
            },
            [
              for (var i = 0; i < slides.length; i++)
                div(
                  classes: 'carousel-slide',
                  attributes: {
                    'aria-hidden': i == safeIndex ? 'false' : 'true',
                  },
                  [
                    if (slides[i].imageSrc case final src?)
                      img(
                        src: src,
                        alt: '${_project.name}: ${slides[i].title}',
                        classes: 'carousel-image',
                        attributes: {
                          'draggable': 'false',
                          if (i > 0) 'loading': 'lazy',
                        },
                      )
                    else
                      div(classes: 'carousel-placeholder', [
                        div(classes: 'carousel-placeholder__grid', []),
                        div(classes: 'carousel-placeholder__content', [
                          div(classes: 'carousel-placeholder__icon', [
                            const MaterialIcon('image', size: 32),
                          ]),
                          span(classes: 't-label-sm carousel-placeholder__tag', [.text(slides[i].tag)]),
                          span(classes: 't-headline-md carousel-placeholder__title', [.text(slides[i].title)]),
                          span(
                            classes: 't-body-sm carousel-placeholder__hint',
                            [.text('Screenshots and feature details coming soon.')],
                          ),
                        ]),
                      ]),
                  ],
                ),
            ],
          ),

          if (slides.length > 1) ...[
            button(
              classes: 'carousel-arrow carousel-arrow--prev',
              attributes: const {'aria-label': 'Previous screenshot'},
              onClick: () => _previous(slides.length),
              [const MaterialIcon('chevron_left', size: 22)],
            ),
            button(
              classes: 'carousel-arrow carousel-arrow--next',
              attributes: const {'aria-label': 'Next screenshot'},
              onClick: () => _next(slides.length),
              [const MaterialIcon('chevron_right', size: 22)],
            ),
            div(classes: 'carousel-counter t-label-sm', [
              .text('$slideNum / $totalNum'),
            ]),
          ],
        ]),

        // Mobile Controls Bar (below viewport) + Slide Dots
        if (slides.length > 1) ...[
          div(classes: 'carousel-mobile-controls', [
            button(
              classes: 'carousel-mobile-btn',
              attributes: const {'aria-label': 'Previous screenshot'},
              onClick: () => _previous(slides.length),
              [const MaterialIcon('chevron_left', size: 22)],
            ),
            div(
              classes: 'carousel-mobile-counter t-label-sm',
              attributes: const {'aria-live': 'polite'},
              [.text('$slideNum / $totalNum')],
            ),
            button(
              classes: 'carousel-mobile-btn',
              attributes: const {'aria-label': 'Next screenshot'},
              onClick: () => _next(slides.length),
              [const MaterialIcon('chevron_right', size: 22)],
            ),
          ]),
          div(classes: 'carousel-dots-row', [
            for (var i = 0; i < slides.length; i++)
              button(
                classes: i == safeIndex ? 'carousel-dot is-active' : 'carousel-dot',
                attributes: {
                  'aria-label': 'View slide ${i + 1}: ${slides[i].title}',
                  if (i == safeIndex) 'aria-current': 'true',
                },
                onClick: () => _goTo(i, slides.length),
                [span(classes: 'carousel-dot__indicator', [])],
              ),
          ]),
        ],

        // Description & Features Under the Carousel
        div(classes: 'carousel-caption-panel', [
          div(classes: 'carousel-caption-panel__head', [
            span(classes: 't-label-sm section-kicker', [.text(slide.tag)]),
            h3(classes: 't-headline-md story-copy__title', [.text(slide.captionTitle ?? slide.title)]),
            p(classes: 't-body-md story-copy__body', [.text(slide.description)]),
          ]),
          if (slide.features.isNotEmpty)
            ul(classes: 'carousel-feature-list', [
              for (final feature in slide.features)
                li(classes: 'carousel-feature-item t-body-sm', [
                  const MaterialIcon('star', size: 16, classes: 'carousel-feature-icon'),
                  span([.text(feature)]),
                ]),
            ]),
        ]),
      ],
    );
  }
}
