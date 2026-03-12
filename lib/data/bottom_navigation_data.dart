import 'package:booking_app/screen/home.dart';
import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';

List<Map<String, dynamic>> icons = const [
  {"icon": FluentSystemIcons.ic_fluent_home_regular, "label": "home", "activeIcon": FluentSystemIcons.ic_fluent_home_filled},
  {"icon": FluentSystemIcons.ic_fluent_ticket_regular, "label": "ticket", "activeIcon": FluentSystemIcons.ic_fluent_ticket_filled},
  {"icon": FluentSystemIcons.ic_fluent_channel_notifications_regular, "label": "notifications", "activeIcon": FluentSystemIcons.ic_fluent_channel_notifications_filled},
  {"icon": FluentSystemIcons.ic_fluent_settings_regular, "label": "settings", "activeIcon": FluentSystemIcons.ic_fluent_settings_filled},
];


List<dynamic> classes = const [
  Home(),
];