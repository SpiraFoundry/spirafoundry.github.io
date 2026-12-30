import 'dart:js_interop';

const _mobileMediaQuery = '(max-width: 767px)';

@JS('document.getElementById')
external _CarouselElement? _getElementById(String id);

@JS('document.body')
external _HtmlElement? get _documentBody;

@JS('window.matchMedia')
external _MediaQueryList _matchMedia(String query);

@JS('window.addEventListener')
external void _windowAddEventListener(String type, JSFunction listener);

@JS('window.removeEventListener')
external void _windowRemoveEventListener(String type, JSFunction listener);

extension type _CarouselElement(JSObject _) implements JSObject {
  external num get scrollLeft;
  external num get clientWidth;
  external void scrollTo(_ScrollToOptions options);
}

extension type _ScrollToOptions._(JSObject _) implements JSObject {
  external factory _ScrollToOptions({
    required num left,
    required String behavior,
  });
}

extension type _HtmlElement(JSObject _) implements JSObject {
  external _StyleDeclaration get style;
  external _DomTokenList get classList;
}

extension type _StyleDeclaration(JSObject _) implements JSObject {
  external String get overflow;
  external set overflow(String value);
}

extension type _DomTokenList(JSObject _) implements JSObject {
  external void add(String token);
  external void remove(String token);
}

extension type _MediaQueryList(JSObject _) implements JSObject {
  external bool get matches;
  external void addEventListener(String type, JSFunction listener);
  external void removeEventListener(String type, JSFunction listener);
}

extension type _KeyboardEvent(JSObject _) implements JSObject {
  external String get key;
}

extension type _MediaQueryListEvent(JSObject _) implements JSObject {
  external bool get matches;
}

String? _previousBodyOverflow;

void scrollCarouselToIndex(String trackId, int index, {bool smooth = true}) {
  final element = _getElementById(trackId);
  if (element == null) return;

  final width = element.clientWidth;
  if (width <= 0) return;

  final targetLeft = index <= 0 ? 0 : index * width;
  element.scrollTo(
    _ScrollToOptions(
      left: targetLeft,
      behavior: smooth ? 'smooth' : 'auto',
    ),
  );
}

int? readCarouselSlideIndex(String trackId, int total) {
  if (total <= 0) return null;

  final element = _getElementById(trackId);
  if (element == null) return null;

  final width = element.clientWidth;
  if (width <= 0) return null;

  final rawIndex = (element.scrollLeft / width).round();
  return rawIndex.clamp(0, total - 1);
}

bool isMobileViewport() => _matchMedia(_mobileMediaQuery).matches;

void setBodyScrollLocked(bool locked) {
  final body = _documentBody;
  if (body == null) return;

  if (locked) {
    _previousBodyOverflow ??= body.style.overflow;
    body.style.overflow = 'hidden';
    body.classList.add('lightbox-open');
  } else {
    body.style.overflow = _previousBodyOverflow ?? '';
    _previousBodyOverflow = null;
    body.classList.remove('lightbox-open');
  }
}

void Function() listenLightboxDismiss({
  required void Function() onEscape,
  required void Function() onExitMobile,
}) {
  final keyListener = ((_KeyboardEvent event) {
    if (event.key == 'Escape') {
      onEscape();
    }
  }).toJS;

  final mediaQuery = _matchMedia(_mobileMediaQuery);
  final mediaListener = ((_MediaQueryListEvent event) {
    if (!event.matches) {
      onExitMobile();
    }
  }).toJS;

  _windowAddEventListener('keydown', keyListener);
  mediaQuery.addEventListener('change', mediaListener);

  var disposed = false;
  return () {
    if (disposed) return;
    disposed = true;
    _windowRemoveEventListener('keydown', keyListener);
    mediaQuery.removeEventListener('change', mediaListener);
  };
}
