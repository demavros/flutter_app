import 'package:flutter/material.dart';
import 'package:flutter_app/data/notifiers.dart';
import 'package:flutter_app/views/pages/home_page.dart';
import 'package:flutter_app/views/pages/profile_page.dart';
import 'package:flutter_app/views/pages/settings_page.dart';
import 'package:flutter_app/views/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<Widget> pages = [HomePage(), ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Flutter Map")),
        actions: [
          IconButton(onPressed: () async {
            isDarkModeNotifier.value = !isDarkModeNotifier.value;
            final SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setBool('themeKey', isDarkModeNotifier.value);
          }, 
          icon: ValueListenableBuilder(
            valueListenable: isDarkModeNotifier,
            builder: (BuildContext context, dynamic isDarkMode, Widget? child) {
              return Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode);
            },
          ),
          ),
          IconButton(onPressed: () {
            Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) {
                  return SettingsPage(title: "Settings Qwer");
                },
              ),
            );
          }, 
          icon: Icon(Icons.settings))
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, selectedPage, child) {
          return pages.elementAt(selectedPage);
        },
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
