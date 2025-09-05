import 'package:flutter/material.dart';

class GetEntryResultScreen extends StatelessWidget {
  final List<dynamic> results;

  const GetEntryResultScreen({Key? key, required this.results})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LDAP Search Results'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Scrollbar(
        thumbVisibility: true,
        interactive: true,
        child: ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(results[index].toString()),
            );
          },
        ),
      ),
    );
  }
}
