import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
void main()=>runApp(const SmartSyncApp());
class SmartSyncApp extends StatelessWidget{
 const SmartSyncApp({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(title:'SmartSync',debugShowCheckedModeBanner:false,theme:AppTheme.darkTheme,home:const SplashScreen());
}