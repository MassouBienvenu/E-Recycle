import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:erecycle/view/screens/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:nb_utils/nb_utils.dart';
import '../../base/widgets.dart';
import '../home/home_screen.dart';
import '../learn/learn_screen.dart';
import '../qrscan/operation_screen.dart';

class DashboardScreen extends StatefulWidget {
  final int pageIndex;
  DashboardScreen({required this.pageIndex});

  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  var _pages = <Widget>[
    HomeScreen(),
    LearnScreen(),
    SizedBox(),
    HomeScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.pageIndex;
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    changeStatusBarColor(Theme.of(context).primaryColor);
    return Scaffold(
      body: _pages.elementAt(_selectedIndex),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: Padding(
        padding: EdgeInsets.all(6.0),
        child: FloatingActionButton(
          backgroundColor: Theme.of(context).primaryColor,
          child: Icon(BootstrapIcons.qr_code_scan, color: Colors.white),
          onPressed: () {
            OperationScreen().launch(context);
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        clipBehavior: Clip.antiAlias,
        child: BottomNavigationBar(
          backgroundColor: context.cardColor,
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index == 2 ? _selectedIndex : index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
                icon: Icon(BootstrapIcons.house_door), label: 'Acceuil'),
            BottomNavigationBarItem(
                icon: Icon(BootstrapIcons.mortarboard), label: 'Apprendre'),
            BottomNavigationBarItem(icon: Icon(null), label: ''),
            BottomNavigationBarItem(
                icon: Icon(BootstrapIcons.trash2), label: 'Historique'),
            BottomNavigationBarItem(
                icon: Icon(BootstrapIcons.person), label: 'Profile')
          ],
        ),
      ),
    );
  }
}
