import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';

class DeleteEntryScreen extends StatefulWidget {
  const DeleteEntryScreen({super.key});

  @override
  State<DeleteEntryScreen> createState() => _DeleteEntryScreenState();
}

class _DeleteEntryScreenState extends State<DeleteEntryScreen> {
  final TextEditingController dnController = TextEditingController();

  LdapService ldapService = LdapService('http://10.0.2.2:5000');
  void deleteEntry() async {
    var data = {'distinguished_name': dnController.text};

    var result = await ldapService.deleteLdapEntry(data);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
            result['success'] ? 'Delete Entry Successful' : 'Delete Entry Failed'),
        content: Text(result['message']),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3) Delete LDAP Entry'),
        backgroundColor: Color.fromARGB(255, 7, 31, 73),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              TextField(
                controller: dnController,
                decoration: const InputDecoration(
                  labelText: 'Distinguished Name',
                  hintText: 'Enter the DN (e.g., cn=Test.0,c=KR)',
                ),
              ),
              ElevatedButton(
                onPressed: deleteEntry,
                child: const Text('Delete Entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
