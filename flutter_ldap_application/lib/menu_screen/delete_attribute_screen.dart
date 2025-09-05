import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';

class DeleteAttributeScreen extends StatefulWidget {
  const DeleteAttributeScreen({super.key});

  @override
  State<DeleteAttributeScreen> createState() => _DeleteAttributeScreenState();
}

class _DeleteAttributeScreenState extends State<DeleteAttributeScreen> {
  final TextEditingController dnController = TextEditingController();
  final TextEditingController deleteAttributesController = TextEditingController();
  final TextEditingController attributeValueController =
      TextEditingController();

  LdapService ldapService = LdapService('http://10.0.2.2:5000');

  void deleteEntry() async {
    var data = {
      'distinguished_name': dnController.text,
      'delete_attribute_name': deleteAttributesController.text,
      'attribute_value':
          attributeValueController.text.isNotEmpty ? attributeValueController.text.split('\n') : null,
    };

    var result = await ldapService.deleteLdapAttribute(data);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(result['success']
            ? 'Delete Attribute Successful'
            : 'Delete Attribute Failed'),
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
        title: const Text('6) Modify Delete Attribute for entry'),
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
                controller: deleteAttributesController,
                decoration: const InputDecoration(
                  labelText: 'Attributes Name',
                  hintText: 'Enter the delete attribute (e.g., description)',
                ),
              ),
              TextField(
                controller: attributeValueController,
                decoration: const InputDecoration(
                  labelText: 'Attributes Value',
                  hintText:
                      'Enter attributes in the format "attributeName: attributeValue", separated by new lines.\n *Warning: If you do not input any format All Attributes Name delete.',
                ),
                maxLines: 5,
              ),
              ElevatedButton(
                onPressed: deleteEntry,
                child: const Text('Delete Attributes for Entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
