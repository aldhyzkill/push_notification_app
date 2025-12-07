import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Testing App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String hari = "Rabu";
  String kegiatan = "";

  @override
  Widget build(BuildContext context) {
    switch (hari) {
      case "Senin":
        kegiatan = "Rapat Tim";
      case "Selasa":
        kegiatan = "Kerja Normal";
      case "Rabu":
        kegiatan = "Kerja Normal";
      case "Kamis":
        kegiatan = "Kerja Normal";
      case "Jum'at":
        kegiatan = "Rilis Aplikasi";
      case "Sabtu":
        kegiatan = "Kerja Normal";
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[Text("Hari ini : $hari"), Text(kegiatan)],
        ),
      ),
    );
  }
}
