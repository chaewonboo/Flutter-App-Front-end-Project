import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final TextEditingController dnController = TextEditingController();
  final TextEditingController objectClassController = TextEditingController();
  final TextEditingController attributesController = TextEditingController();

  LdapService ldapService = LdapService('http://10.0.2.2:5000');

  void addEntry() async {
    var data = {
      'distinguished_name': dnController.text,
      'object_class_input': objectClassController.text,
      'attributes_input': attributesController.text.split('\n') // 여러 줄로 입력된 속성들
    };

    var result = await ldapService.addLdapEntry(data);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
            result['success'] ? 'Add Entry Successful' : 'Add Entry Failed'),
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
        title: const Text('2) Create LDAP Entry'),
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
              TextField(
                controller: objectClassController,
                decoration: const InputDecoration(
                  labelText: 'Object Classes',
                  hintText:
                      'Enter object classes separated by space (e.g., top person)',
                ),
              ),
              TextField(
                controller: attributesController,
                decoration: const InputDecoration(
                  labelText: 'Attributes',
                  hintText:
                      'Enter attributes in the format "attributeName: attributeValue", separated by new lines.',
                ),
                maxLines: 5,
              ),
              ElevatedButton(
                onPressed: addEntry,
                child: const Text('Add Entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
