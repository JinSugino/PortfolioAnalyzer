import 'package:flutter/material.dart';

import 'StockManagePage.dart';
import 'ChartViewPage.dart';
import 'EfficientPortfolioPage.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio Analyzer',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    StockManagePage(),
    ChartViewPage(),
    EfficientPortfolioPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<String> _titles = [
    '銘柄管理',
    'チャート表示',
    'ポートフォリオ',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.download),
            label: '管理',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'チャート',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: 'ポートフォリオ',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
