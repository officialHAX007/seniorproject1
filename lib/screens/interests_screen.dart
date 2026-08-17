import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
class InterestsScreen extends StatefulWidget{const InterestsScreen({super.key});@override State<InterestsScreen> createState()=>_State();}
class _State extends State<InterestsScreen>{
 final interests=['⚽ Football','🏀 Basketball','☕ Coffee','📚 Study','🎮 Gaming','🎵 Music','🏋️ Fitness','✈️ Travel','🍜 Food','📸 Photography','🎬 Movies','🏃 Running'];
 final Set<String> selected={};
 @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:Padding(padding:const EdgeInsets.all(24),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  const Text('What are you into?',style:TextStyle(fontSize:30,fontWeight:FontWeight.bold)),const SizedBox(height:8),
  const Text('Choose at least 3 interests so SmartSync can personalize activity recommendations.',style:TextStyle(color:AppTheme.textSecondary,height:1.5)),const SizedBox(height:30),
  Expanded(child:SingleChildScrollView(child:Wrap(spacing:10,runSpacing:12,children:interests.map((x){final s=selected.contains(x);return ChoiceChip(label:Text(x),selected:s,onSelected:(_)=>setState(()=>s?selected.remove(x):selected.add(x)));}).toList()))),
  Text('${selected.length} selected',style:const TextStyle(color:AppTheme.textSecondary)),const SizedBox(height:12),
  SizedBox(width:double.infinity,height:56,child:ElevatedButton(onPressed:selected.length>=3?()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const HomeScreen())):null,child:const Text('Start Exploring')))
 ]))));
}