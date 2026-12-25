import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static final ValueNotifier<ThemeMode> themeMode=ValueNotifier(ThemeMode.system);
  static final ValueNotifier<Color> seedColor=ValueNotifier(const Color(0xff6750a4));
  static Future<void> load()async{final p=await SharedPreferences.getInstance();themeMode.value=ThemeMode.values[p.getInt('theme_mode')??0];seedColor.value=Color(p.getInt('seed_color')??0xff6750a4);}
  static Future<void> setTheme(ThemeMode v)async{themeMode.value=v;final p=await SharedPreferences.getInstance();await p.setInt('theme_mode',v.index);}
  static Future<void> setColor(Color v)async{seedColor.value=v;final p=await SharedPreferences.getInstance();await p.setInt('seed_color',v.value);}
}
