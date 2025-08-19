import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:hourglass/pages/clock_page.dart';
import 'package:hourglass/pages/pomodoro_page.dart';
import 'package:hourglass/pages/stopwatch_page.dart';
import 'package:hourglass/pages/timer_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Poppins'),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  int index = 0;

  final nameof = [
    'Clock',
    'Pomodoro',
    'Stopwatch',
    'Timer',
  ];

  final screens = [
    ClockPage(),
    PomodoroPage(),
    StopwatchPage(),
    TimerPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      Icon(Icons.access_time_filled, size: 30),
      Icon(Icons.self_improvement, size: 30),
      Icon(Icons.hourglass_top, size: 30),
      Icon(Icons.timer, size: 30),
    ];

    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: Text(nameof[index],style: TextStyle(fontSize: 34),), backgroundColor: Colors.transparent),
      body: screens[index],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        height: 75,
        index: index,
        items: items,
        onTap: (index) => setState(() => this.index = index),
      ),
    );
  }
}
