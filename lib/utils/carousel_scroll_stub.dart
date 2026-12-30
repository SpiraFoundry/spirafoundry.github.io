void scrollCarouselToIndex(String trackId, int index, {bool smooth = true}) {}

int? readCarouselSlideIndex(String trackId, int total) => null;

bool isMobileViewport() => false;

void setBodyScrollLocked(bool locked) {}

void Function() listenLightboxDismiss({
  required void Function() onEscape,
  required void Function() onExitMobile,
}) => () {};
