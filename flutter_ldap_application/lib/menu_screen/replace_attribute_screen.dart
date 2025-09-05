import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';

class ReplaceAttributeScreen extends StatefulWidget {
  const ReplaceAttributeScreen({super.key});

  @override
  State<ReplaceAttributeScreen> createState() => _ReplaceAttributeScreenState();
}

class _ReplaceAttributeScreenState extends State<ReplaceAttributeScreen> {
  final TextEditingController dnController = TextEditingController();
  final TextEditingController replaceAttributesController = TextEditingController();
  final TextEditingController attributeValueController =
      TextEditingController();

  LdapService ldapService = LdapService('http://10.0.2.2:5000');

  void replaceEntry() async {
    var data = {
      'distinguished_name': dnController.text,
      'replace_attribute_name': replaceAttributesController.text,
      'attribute_value':
          attributeValueController.text.split('\n') // 여러 줄로 입력된 속성들
    };

    var result = await ldapService.replaceLdapAttribute(data);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(result['success']
            ? 'Replace Attribute Successful'
            : 'Replace Attribute Failed'),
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
        title: const Text('5) Modify Replace Attribute for entry'),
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
                controller: replaceAttributesController,
                decoration: const InputDecoration(
                  labelText: 'Attributes Name',
                  hintText: 'Enter the replace attribute (e.g., description)',
                ),
              ),
              TextField(
                controller: attributeValueController,
                decoration: const InputDecoration(
                  labelText: 'Attributes Value',
                  hintText:
                      'Enter attributes in the format "attributeName: attributeValue", separated by new lines.',
                ),
                maxLines: 5,
              ),
              ElevatedButton(
                onPressed: replaceEntry,
                child: const Text('Replace Attributes for Entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
