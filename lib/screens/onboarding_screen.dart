import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'interests_screen.dart';
class OnboardingScreen extends StatefulWidget{const OnboardingScreen({super.key});@override State<OnboardingScreen> createState()=>_State();}
class _State extends State<OnboardingScreen>{
 final controller=PageController(); int current=0;
 final pages=const [
  [Icons.location_on_rounded,'Discover Nearby Activities','Find sports, study groups, cafes, fitness sessions and hangouts around you.'],
  [Icons.auto_awesome_rounded,'Intelligent Recommendations','Discover activities personalized around your interests, distance and preferences.'],
  [Icons.groups_rounded,'Connect in Real Life','Join activities and meet people who share similar interests.']
 ];
 void next(){if(current<2){controller.nextPage(duration:const Duration(milliseconds:300),curve:Curves.easeInOut);}else{Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const InterestsScreen()));}}
 @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:Padding(padding:const EdgeInsets.all(26),child:Column(children:[
  Align(alignment:Alignment.centerRight,child:TextButton(onPressed:()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const InterestsScreen())),child:const Text('Skip'))),
  Expanded(child:PageView.builder(controller:controller,itemCount:pages.length,onPageChanged:(i)=>setState(()=>current=i),itemBuilder:(_,i){final p=pages[i];return Column(mainAxisAlignment:MainAxisAlignment.center,children:[
   Container(width:125,height:125,decoration:BoxDecoration(color:AppTheme.primary.withOpacity(.15),borderRadius:BorderRadius.circular(40)),child:Icon(p[0] as IconData,size:65,color:AppTheme.accent)),
   const SizedBox(height:45),Text(p[1] as String,textAlign:TextAlign.center,style:const TextStyle(fontSize:28,fontWeight:FontWeight.bold)),const SizedBox(height:16),
   Text(p[2] as String,textAlign:TextAlign.center,style:const TextStyle(color:AppTheme.textSecondary,fontSize:15,height:1.6))
  ]);})),
  Row(mainAxisAlignment:MainAxisAlignment.center,children:List.generate(3,(i)=>Container(width:current==i?25:8,height:8,margin:const EdgeInsets.all(4),decoration:BoxDecoration(color:current==i?AppTheme.accent:Colors.white24,borderRadius:BorderRadius.circular(10))))),
  const SizedBox(height:30),SizedBox(width:double.infinity,height:56,child:ElevatedButton(onPressed:next,child:Text(current==2?'Choose My Interests':'Continue')))
 ]))));
}