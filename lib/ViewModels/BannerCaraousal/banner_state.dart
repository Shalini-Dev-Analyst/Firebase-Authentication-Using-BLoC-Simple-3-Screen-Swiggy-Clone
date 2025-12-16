import '../../Models/Banner Model/banner.dart';

abstract class BannerState {}

class BannerLoading extends BannerState {}

class BannerLoaded extends BannerState {
  final List<BannerModel> banners;
  final int currentIndex;

  BannerLoaded(this.banners, this.currentIndex);
}
