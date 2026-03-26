import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';
import 'package:novox_admin/features/dashboard/widgets/grid_tile.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});
  List<int> values = [200, 150, 50, 23];
  List<String> titles = [
    'Total Students',
    'present Today',
    'Absent Today',
    'leave Requests',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 10),
        title: Text(
          'Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: appBackground,
        leading: Image.asset('assets/images/logo.png'),
        actions: [
          Icon(Icons.notification_add_sharp, color: Colors.white),
          SizedBox(width: 10),
          SizedBox(
            width: 25,
            child: CircleAvatar(backgroundColor: Colors.white),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 1.3,
                  crossAxisSpacing: 15,
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                ),
                itemBuilder: (c, ind) {
                  return DashTile(
                    icon: Icons.people,
                    title: titles[ind],
                    value: values[ind].toString(),
                  );
                },
                itemCount: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
