import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/daily_activity_page.dart';
import 'pages/progress_report_page.dart';
import 'pages/item_search_page.dart';
import 'pages/user_settings_page.dart';
import 'widgets/custom_nav_bar.dart';
import 'providers/activity_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ActivityProvider(),
      child: MaterialApp(
        title: '5‑Page App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 2; // Default to Center (Daily Activity)

  static const List<Widget> _pages = <Widget>[
    ItemSearchPage(),
    ProgressReportPage(),
    DailyActivityPage(),
    Center(child: Text('Saved Items')),
    UserSettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
