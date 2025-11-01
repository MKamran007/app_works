import 'package:flutter/material.dart';
import 'package:app_works/res/image/image.dart';
import '../../res/color/color.dart';
import '../home_screen/home_screen.dart';
import '../my_appointments_screen/my_appointments_screen.dart';
import '../profile_screen/profile_screen.dart';


class BottomNavBar extends StatefulWidget {
  final int? index;
  const BottomNavBar({super.key, this.index});

  @override
  State<BottomNavBar> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(widget.index != null){
      _onItemTapped(widget.index!);
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(),
          MyAppointmentsScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.whiteColor,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 10,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: Colors.purple, // Set the selected label color
        unselectedItemColor: Colors.grey, // Set the unselected label color
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              AppImages.homeIcon,
              width: 22,
              height: 22,
            ),
            activeIcon: Image.asset(
              AppImages.homeIcon,
              width: 22,
              height: 22,
              color: AppColors.primaryColor,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppImages.appointmentsIcon,
              width: 22,
              height: 22,
            ),
            activeIcon: Image.asset(
              AppImages.appointmentsIcon,
              width: 22,
              height: 22,
              color: AppColors.primaryColor,
            ),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppImages.profileIcon,
              width: 22,
              height: 22,
            ),
            activeIcon: Image.asset(
              AppImages.profileIcon,
              width: 22,
              height: 22,
              color: AppColors.primaryColor,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
