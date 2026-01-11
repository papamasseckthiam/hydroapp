import 'package:flutter/material.dart';
import 'login_page.dart';
import 'nouveauSignalement.dart';
import 'acceuil.dart';
import 'compte.dart';
import 'signalement.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Signalement(),
    );
  }
}
//HomePage
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: LoginPage());
  }
}
//Signalement
class Signal extends StatefulWidget {
  const Signal({super.key});

  @override
  State<Signal> createState() => _SignalState();
}

class _SignalState extends State<Signal> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: acceuil());
  }
}

//nouveau signalement
class nouveauSignal extends StatefulWidget{
  const nouveauSignal({super.key});
  @override
  State<nouveauSignal> createState() => _nouveauSignalState();
}

class _nouveauSignalState extends State<nouveauSignal> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: nouveauSignalement());
  }
}
//Acceuil




