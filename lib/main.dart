import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'Services/API Services/products_api.dart';
import 'ViewModels/LoginScreen/Login_Bloc.dart';
import 'View/LoginScreen/LoginPage.dart';
import 'ViewModels/Product Card/Product_Card_Bloc.dart';
import 'Services/Repositories/Product_Repository.dart';
import 'ViewModels/Product Card/Product_Card_Event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(
          create: (_) => LoginBloc(),
        ),
        BlocProvider<ProductBloc>(
          create: (_) => ProductBloc(
            repository: ProductRepository(ProductApiService()),
          )..add(FetchProduct()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(), // or HomeScreen
      ),
    );
  }
}
