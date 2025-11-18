import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_provider.dart';
import 'login_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login page',
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  final List<Map<String, String>> customers = const [
    {
      "name": "Alice Johnson",
      "email": "alice@example.com",
      "image": "https://randomuser.me/api/portraits/women/1.jpg"
    },
    {
      "name": "Bob Smith",
      "email": "bob@example.com",
      "image": "https://randomuser.me/api/portraits/men/2.jpg"
    },
    {
      "name": "Clara Davis",
      "email": "clara@example.com",
      "image": "https://randomuser.me/api/portraits/women/3.jpg"
    },
    {
      "name": "David Lee",
      "email": "david@example.com",
      "image": "https://randomuser.me/api/portraits/men/4.jpg"
    },
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        title: Text("Home"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Person"),
        ],
      ),


      body: ListView.builder(
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final customer = customers[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(customer['image']!),
              ),
              title: Text(customer['name']!),
              subtitle: Text(customer['email']!),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {
                  // You can navigate to customer details page here
                },
              ),
            ),
          );
        },
      ),
















    );
  }
}
