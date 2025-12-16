abstract class BannerEvent {}

class LoadBanners extends BannerEvent {}

class BannerPageChanged extends BannerEvent {
  final int index;
  BannerPageChanged(this.index);
}

