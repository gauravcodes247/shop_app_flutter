import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app/home_page.dart';
import 'package:shop_app/cart_provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
        return ChangeNotifierProvider(
          create: (context)=>  CartProvider(),
          child: MaterialApp(
            title: 'Shopping App',
            theme: ThemeData(
              fontFamily: 'Montserrat',
              colorScheme: ColorScheme.fromSeed(seedColor: Color.fromRGBO(255, 206 , 1, 1),
              primary: Color.fromRGBO(255, 206 , 1, 1),
             surface: const Color(0xFFF5F5F5)
              
              ),
              appBarTheme: AppBarTheme(
                titleTextStyle: TextStyle(
                  fontSize: 16,
                  color: Colors.black
                ),
              ),
              inputDecorationTheme: const InputDecorationTheme(
                hintStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ) ,
              ),
              textTheme: TextTheme(
                titleMedium: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
                titleSmall: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16
                ),
                titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 35),
              )
            ),
            home:  HomePage()
          ),
        );
   
  }
  
}