import 'package:flutter/material.dart';
import 'package:flutter_pro/detail_page.dart';
import 'package:flutter_pro/home_page.dart';
import 'package:flutter_pro/profile_page.dart';
import 'package:flutter_pro/settings_page.dart';

class AppRoutes{

  static const String route_home="/";
  static const String route_setting = "/setting";
  static const String route_profile = "/profile";
  static const String route_detail = "/detail";

  static Map<String, WidgetBuilder> mRoutes = {
    route_home: (context)=> HomePage(),
    route_setting: (context)=>SettingsPage(),
    route_profile: (context)=>ProfilePage(),
    route_detail: (context)=>DetailPage(),
  };

}