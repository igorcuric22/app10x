import 'package:flutter/material.dart';
import 'zada1.dart';
import 'zada2.dart';
import 'zada3.dart';
import 'zada4.dart';


class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Container(
              height: 100,
              child: const DrawerHeader(
                decoration: BoxDecoration(color: Colors.grey),
                child: Text('NAVIGACIJA', style: TextStyle(color: Colors.white, fontSize: 24)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.functions),
              title: const Text('Zadatak 1'),
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Zada1()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Zadatak 2'),
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Zada2()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Zadatak 3'),
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Zada3()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Zadatak 4'),
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Zada4()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
