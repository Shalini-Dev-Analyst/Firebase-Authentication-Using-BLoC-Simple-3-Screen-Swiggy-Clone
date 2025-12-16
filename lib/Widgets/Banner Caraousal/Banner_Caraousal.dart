import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../ViewModels/BannerCaraousal/banner_bloc.dart';
import '../../ViewModels/BannerCaraousal/banner_event.dart';
import '../../ViewModels/BannerCaraousal/banner_state.dart';

class BannerCarousel extends StatefulWidget {
  final double height;

  const BannerCarousel({super.key, required this.height});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  late final PageController _pageController;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // AUTO SCROLL TIMER every 3 seconds
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      final bannerBloc = context.read<BannerBloc>();
      final state = bannerBloc.state;

      if (state is BannerLoaded && _pageController.hasClients) {
        int nextPage = state.currentIndex + 1;
        if (nextPage >= state.banners.length) nextPage = 0;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut, // smooth easing
        );

        bannerBloc.add(BannerPageChanged(nextPage));
      }
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<BannerBloc, BannerState>(
      builder: (context, state) {
        if (state is BannerLoading) {
          return SizedBox(
            height: widget.height,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is BannerLoaded) {
          return Column(
            children: [
              SizedBox(
                height: widget.height,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: state.banners.length,
                  onPageChanged: (index) {
                    context.read<BannerBloc>().add(BannerPageChanged(index));
                  },
                  itemBuilder: (_, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          state.banners[index].imagePath,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Pagination dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  state.banners.length,
                      (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.005),
                    height: screenHeight * 0.008,
                    width: state.currentIndex == index ? 20 : 8,
                    decoration: BoxDecoration(
                      color: state.currentIndex == index
                          ? Colors.orange
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return const SizedBox();
      },
    );
  }
}
