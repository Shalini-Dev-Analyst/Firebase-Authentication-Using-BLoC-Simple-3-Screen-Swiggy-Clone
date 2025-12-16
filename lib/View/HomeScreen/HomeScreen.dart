import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled/ViewModels/BannerCaraousal/banner_event.dart';

import '../../ViewModels/BannerCaraousal/banner_bloc.dart';
import '../../ViewModels/BannerCaraousal/banner_event.dart';
import '../../ViewModels/Product Card/Product_Card_Bloc.dart';
import '../../ViewModels/Product Card/Product_Card_State.dart';
import '../../Widgets/Banner Caraousal/Banner_Caraousal.dart';
import '../../Widgets/Product Cards Widget/Product_Cards.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  String locationFull = 'Fetching...';
  bool locationFetched = false;
  List<dynamic> searchResults = [];
  bool isLoading = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    //LOCATION FETCH
    _fetchLocation();
    //SEARCH LISTENER
    _searchController.addListener(() {
      if (_searchController.text.isEmpty) {
        setState(() {
          searchResults = [];
          isLoading = false;
        });
      } else {
        null;
      }
    });
  }

  ///FUNCTIONS USED
  //FETCHING LOCATION
  Future<void> _fetchLocation() async {
    try {
      // Check permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            locationFull = 'Permission denied';
          });
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() {
          locationFull = 'Permission denied forever';
        });
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Convert coordinates to address
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        setState(() {
          locationFull =
              "${p.subLocality ?? p.locality ?? ''} - ${p.postalCode ?? ''}";
          locationFetched = true;
        });
      } else {
        setState(() {
          locationFull = "Unknown address";
        });
      }
    } catch (e) {
      setState(() {
        locationFull = "Error fetching address";
      });
    }
  }

  //FETCHING CURRENT ADDRESS
  Future<String> getCurrentAddress() async {
    try {
      // Check permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return "Permission denied";
      }
      if (permission == LocationPermission.deniedForever) {
        return "Permission denied forever";
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Convert coordinates to address
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        return "${placemark.subLocality ?? placemark.locality ?? ''} - ${placemark.postalCode ?? ''}";
      }

      return "Unknown location";
    } catch (e) {
      return "Error Fetching Location";
    }
  }

  //FETCHING FULL ADDRESS
  Future<String> getFullAddress() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        // Format: street, subLocality, locality, postalCode
        return "${p.subLocality ?? p.locality ?? ''} - ${p.postalCode ?? ''}";
      }

      return "Unknown address";
    } catch (e) {
      return "Error fetching address";
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return BlocProvider(
      create: (_) => BannerBloc()..add(LoadBanners()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "assets/doo-removebg-preview.png",
                opacity: AlwaysStoppedAnimation(0.03),
                fit: BoxFit.fill,
                color: Color(0XFFFC8019),
              ),
            ),
            // Background Image - always visible
            Positioned.fill(
              child: Image.asset(
                "assets/doodle-removebg-preview.png",
                opacity: AlwaysStoppedAnimation(0.05),
                fit: BoxFit.contain,
              ),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //TOP BAR (LOCATION+LOGO)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.06,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_sharp,
                                size: screenHeight * 0.03,
                                color: Color(0XFFFC8019),
                              ),
                              SizedBox(width: screenWidth * 0.015),
                              Text(
                                "Delivery:",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w700,
                                  fontSize: screenHeight * 0.016,
                                ),
                              ),
                              SizedBox(width: screenWidth * 0.02),
                              Flexible(
                                child: Text(
                                  locationFull,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: screenHeight * 0.016,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Image.asset(
                          "assets/logo.png",
                          height: screenHeight * 0.04,
                        ),
                      ],
                    ),
                  ),
                  //SEARCH BAR
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: screenHeight * 0.045,
                          width: screenWidth * 0.9,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color(0XFFFCFCFC),
                            border: Border.all(color: Colors.grey),
                          ),
                          alignment: Alignment.center,
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: "    Search Products or Categories...",
                              hintStyle: GoogleFonts.roboto(
                                color: Color(0XFF8D8D8D),
                                fontWeight: FontWeight.w500,
                                fontSize: screenHeight * 0.02,
                              ),
                              suffixIcon: Icon(
                                Icons.search_outlined,
                                size: screenHeight * 0.04,
                                color: Color(0XFFFC8019),
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //BANNER
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                    ),
                    child: BannerCarousel(height: screenHeight * 0.25),
                  ),
                  //PRODUCTS
                  SizedBox(height: screenHeight * 0.03),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                    ),
                    child: Text(
                      "Top Selling Products",
                      style: GoogleFonts.roboto(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight * 0.024,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {
                      if (state is ProductLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Color(0XFFFC8019),
                          ),
                        );
                      }

                      if (state is ProductLoaded) {
                        final products = state.products.take(6).toList();

                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.25,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.04,
                            ),
                            itemCount: products.length,
                            separatorBuilder: (_, __) => SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              return ProductCard(product: products[index]);
                            },
                          ),
                        );
                      }

                      if (state is ProductFailure) {
                        return Center(child: Text(state.errormessage));
                      }

                      return SizedBox();
                    },
                  ),
                  //PRODUCTS
                  SizedBox(height: screenHeight * 0.03),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                    ),
                    child: Text(
                      "Tasty Sale",
                      style: GoogleFonts.roboto(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight * 0.024,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {
                      if (state is ProductLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Color(0XFFFC8019),
                          ),
                        );
                      }

                      if (state is ProductLoaded) {
                        final products = state.products.take(6).toList();

                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.25,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.04,
                            ),
                            itemCount: products.length,
                            separatorBuilder: (_, __) => SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              return ProductCard(product: products[index]);
                            },
                          ),
                        );
                      }

                      if (state is ProductFailure) {
                        return Center(child: Text(state.errormessage));
                      }

                      return SizedBox();
                    },
                  ),
                  //PRODUCTS
                  SizedBox(height: screenHeight * 0.03),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                    ),
                    child: Text(
                      "Try Our New Launches",
                      style: GoogleFonts.roboto(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight * 0.024,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {
                      if (state is ProductLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Color(0XFFFC8019),
                          ),
                        );
                      }

                      if (state is ProductLoaded) {
                        final products = state.products.take(6).toList();

                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.25,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.04,
                            ),
                            itemCount: products.length,
                            separatorBuilder: (_, __) => SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              return ProductCard(product: products[index]);
                            },
                          ),
                        );
                      }

                      if (state is ProductFailure) {
                        return Center(child: Text(state.errormessage));
                      }

                      return SizedBox();
                    },
                  ),
                  SizedBox(height: screenHeight * 0.07),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
