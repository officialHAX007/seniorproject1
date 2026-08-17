import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'onboarding_screen.dart';
class SplashScreen extends StatelessWidget{
 const SplashScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(body:Container(width:double.infinity,decoration:const BoxDecoration(gradient:LinearGradient(colors:[AppTheme.background,Color(0xFF171642),AppTheme.background])),child:SafeArea(child:Padding(padding:const EdgeInsets.all(28),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
 Container(width:100,height:100,decoration:BoxDecoration(gradient:const LinearGradient(colors:[AppTheme.primary,AppTheme.accent]),borderRadius:BorderRadius.circular(30)),child:const Center(child:Text('S',style:TextStyle(fontSize:48,fontWeight:FontWeight.bold)))),
 const SizedBox(height:30),const Text('SmartSync',style:TextStyle(fontSize:38,fontWeight:FontWeight.bold)),const SizedBox(height:10),
 const Text('Discover. Connect. Experience.',style:TextStyle(color:AppTheme.textSecondary,fontSize:16)),const SizedBox(height:14),
 const Text('Find activities nearby and connect with people who share your interests.',textAlign:TextAlign.center,style:TextStyle(color:AppTheme.textSecondary,height:1.5)),const SizedBox(height:50),
 SizedBox(width:double.infinity,height:56,child:ElevatedButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const OnboardingScreen())),child:const Text('Get Started')))
])))));
}