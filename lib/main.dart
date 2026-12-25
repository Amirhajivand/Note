import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'data/app_database.dart';
import 'screens/home_screen.dart';
import 'services/notification_service.dart';
import 'services/app_preferences.dart';

Future<void> main()async{WidgetsFlutterBinding.ensureInitialized();await AppDatabase.instance.database;await NotificationService.instance.initialize();await AppPreferences.load();runApp(const RoseNoteApp());}
class RoseNoteApp extends StatelessWidget{const RoseNoteApp({super.key});@override Widget build(BuildContext context)=>ValueListenableBuilder2<ThemeMode,Color>(first:AppPreferences.themeMode,second:AppPreferences.seedColor,builder:(context,mode,color,_)=>MaterialApp(title:'ROSE NOTE',debugShowCheckedModeBanner:false,themeMode:mode,theme:_theme(color, Brightness.light),darkTheme:_theme(color,Brightness.dark),locale:const Locale('fa','IR'),supportedLocales:const [Locale('fa','IR'),Locale('en','US')],localizationsDelegates:GlobalMaterialLocalizations.delegates,home:const HomeScreen()));}
ThemeData _theme(Color seed,Brightness brightness){final scheme=ColorScheme.fromSeed(seedColor:seed,brightness:brightness);return ThemeData(useMaterial3:true,colorScheme:scheme,scaffoldBackgroundColor:brightness==Brightness.dark?const Color(0xff111318):const Color(0xfff7f6fb),fontFamily:null,cardTheme:CardThemeData(color:brightness==Brightness.dark?const Color(0xff1d2027):Colors.white,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(18))),appBarTheme:const AppBarTheme(centerTitle:false));}
class ValueListenableBuilder2<A,B> extends StatelessWidget{const ValueListenableBuilder2({super.key,required this.first,required this.second,required this.builder});final ValueListenable<A> first;final ValueListenable<B> second;final Widget Function(BuildContext,A,B,Widget?) builder;@override Widget build(BuildContext context)=>ValueListenableBuilder<A>(valueListenable:first,builder:(c,a,_)=>ValueListenableBuilder<B>(valueListenable:second,builder:(c,b,child)=>builder(c,a,b,child)));}
