import 'package:flutter/material.dart';

// Importing individual screen widgets
import 'matches.dart';
import 'news.dart';
import 'following.dart';
import 'more.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soka Live',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
       home: const MyHomePage(title: 'Soka Live'), // Set MyHomePage as the home screen
    );
  }
}

/// Main home page with bottom navigation
class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  // List of pages corresponding to each bottom nav item
  static const List<Widget> _pages = <Widget>[
    Matches(),
    News(),
    Following(),
    More(),
  ];

  // Bottom navigation bar items
  final List<BottomNavigationBarItem> _navItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.sports_soccer),
      label: 'Matches',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.article),
      label: 'News',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.star_border),
      label: 'Following',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.list),
      label: 'More',
    ),
  ];

  // Handle navigation item tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: _navItems,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}