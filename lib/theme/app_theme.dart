import 'package:flutter/material.dart';
class AppTheme {
 static const background=Color(0xFF0F172A), card=Color(0xFF1E293B), primary=Color(0xFF4F46E5), accent=Color(0xFF22D3EE), purple=Color(0xFFA855F7), textSecondary=Color(0xFF94A3B8);
 static ThemeData get darkTheme => ThemeData(brightness:Brightness.dark,scaffoldBackgroundColor:background,colorScheme:const ColorScheme.dark(primary:primary,secondary:accent,surface:card),useMaterial3:true);
}