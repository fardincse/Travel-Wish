import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'App_UI/OnBording/on_bording.dart';
import 'package:provider/provider.dart';
import 'Provider/DetailsProvider/details_provider.dart';
import 'Provider/WishlistProvider/wishlist_provider.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => TravelProvider()),
      ChangeNotifierProvider(create: (_) => WishlistProvider())
    ],
    child: const MyApp()
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child){
        return MaterialApp(
          debugShowCheckedModeBanner: false,
        title: 'Travel Wish',
        home: const OnBording(),
      );
      },
    );
  }
}

