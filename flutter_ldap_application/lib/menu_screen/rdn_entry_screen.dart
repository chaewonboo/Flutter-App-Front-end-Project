import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';

class RDNAttributeScreen extends StatefulWidget {
  const RDNAttributeScreen({super.key});

  @override
  State<RDNAttributeScreen> createState() => _RDNAttributeScreenState();
}

class _RDNAttributeScreenState extends State<RDNAttributeScreen> {
  final TextEditingController dnController = TextEditingController();
  final TextEditingController relativeDnController = TextEditingController();
  bool deleteOldDnController = false;

  LdapService ldapService = LdapService('http://10.0.2.2:5000');

  void rdnEntry() async {
    var data = {
      'distinguished_name': dnController.text,
      'relative_distinguished_name': relativeDnController.text,
      'delete_old_dn': deleteOldDnController
    };

    var result = await ldapService.renameLdapEntry(data);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(result['success']
            ? 'Rename Entry Successful'
            : 'Rename Entry Failed'),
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
        title: const Text('7) Modify RDN Attribute for entry'),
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
                  hintText: 'Enter the DN (e.g., cn=Test.0,o=dsmentoring)',
                ),
              ),
              TextField(
                controller: relativeDnController,
                decoration: const InputDecoration(
                  labelText: 'Relative DN',
                  hintText: 'Enter the Rename DN (e.g., cn=Test.999)',
                ),
              ),
              SwitchListTile(
                title: const Text('Delete Old DN'),
                value: deleteOldDnController,
                onChanged: (bool value) {
                  setState(() {
                    deleteOldDnController = value;
                  });
                },
              ),
              ElevatedButton(
                onPressed: rdnEntry,
                child: const Text('Rename Entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
