import 'dart:js_interop';

@JS('document.getElementById')
external _CarouselElement? _getElementById(String id);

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
