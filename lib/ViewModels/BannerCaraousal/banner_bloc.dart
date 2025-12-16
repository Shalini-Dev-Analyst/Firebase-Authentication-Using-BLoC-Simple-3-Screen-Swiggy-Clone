import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Models/Banner Model/banner.dart';
import 'banner_event.dart';
import 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  Timer? _timer;
  int _currentIndex = 0;
  late List<BannerModel> _banners;

  BannerBloc() : super(BannerLoading()) {
    on<LoadBanners>((event, emit) {
      _banners = [
        BannerModel(imagePath: 'assets/baner1.jpeg'),
        BannerModel(imagePath: 'assets/banner2.png'),
        BannerModel(imagePath: 'assets/banner3.jpg'),
      ];

      emit(BannerLoaded(_banners, _currentIndex));

      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 3), (_) {
        _currentIndex = (_currentIndex + 1) % _banners.length;
        emit(BannerLoaded(_banners, _currentIndex));
      });
    });

    on<BannerPageChanged>((event, emit) {
      _currentIndex = event.index;
      emit(BannerLoaded(_banners, _currentIndex));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}


