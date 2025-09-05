import 'package:flutter/material.dart';

class MenageEntries extends StatefulWidget {
  const MenageEntries({super.key});

  @override
  State<MenageEntries> createState() => _MenageEntriesState();
}

class _MenageEntriesState extends State<MenageEntries> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menage Entries'),
      ),
      body: Center(
        child: Text('Manage your entries here'),
      ),
    );
  }
}
