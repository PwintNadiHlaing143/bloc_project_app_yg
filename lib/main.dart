import 'package:bloc_eg/responsitory/api_service.dart';
import 'package:bloc_eg/screens/login_screen.dart';
import 'package:bloc_eg/screens/home_screen.dart';
import 'package:bloc_eg/util/share_data.dart';
import 'package:bloc_eg/viewmodel/favorite_provider.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_bloc.dart';
import 'package:bloc_eg/viewmodel/product_bloc/product_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ShareData();
  ApiService apiService = ApiService();
  runApp(
    MultiProvider(
      providers: [
        BlocProvider(
          create: (context) => ProductBloc(apiService)..add(FetchProducts()),
        ),
        ChangeNotifierProvider(create: (context) => FavoriteProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Login BLoC',
      theme: ThemeData(textTheme: GoogleFonts.poppinsTextTheme()),
      home: LoginScreen(),
    );
  }
}
