import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'contacts/contact_controller.dart';
import 'contacts/screens/home_screen.dart';

void main() {
  runApp(const  ContactApp());
}
class ContactApp extends StatelessWidget{
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ContactController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Route Contacts',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}


