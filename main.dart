import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ID Card App',
      home: IDCardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class IDCardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My ID Card',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/fatu.png'),
                ),
                SizedBox(height: 15),
                Text(
                  'Fatima Begum',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Department of CSE',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                Divider(height: 30, thickness: 1),
                ListTile(
                  leading: Icon(Icons.badge, color: Colors.deepPurple),
                  title: Text('ID: 0182310012101175'),
                ),
                ListTile(
                  leading: Icon(Icons.email, color: Colors.deepPurple),
                  title: Text('fatima@gmail.com'),
                ),
                ListTile(
                  leading: Icon(Icons.phone, color: Colors.deepPurple),
                  title: Text('+880 1533-629758'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
