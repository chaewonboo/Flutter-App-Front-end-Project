// get_ldap_entry_screen.dart
import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';
import '../menu_result_screen/get_ldap_entry_result_screen.dart';

class GetLdapEntryScreen extends StatefulWidget {
  const GetLdapEntryScreen({super.key});

  @override
  State<GetLdapEntryScreen> createState() => _GetLdapEntryScreenState();
}

class _GetLdapEntryScreenState extends State<GetLdapEntryScreen> {
  final TextEditingController searchBaseController = TextEditingController();
  final TextEditingController searchFilterController = TextEditingController();
  final TextEditingController attributesController = TextEditingController();

  LdapService ldapService = LdapService('http://10.0.2.2:5000');

  List<dynamic> ldapResults = [];

  void search() async {
    var credentials = {
      'search_base': searchBaseController.text,
      'search_filter': searchFilterController.text,
      'attributes': attributesController.text.split(' ')
    };

    var result = await ldapService.getLdapEntry(credentials);
    if (result['success']) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => GetEntryResultScreen(results: result['entries']),
      ));
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Search Failed'),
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('1) Get LDAP Entry'),
        backgroundColor: Color.fromARGB(255, 7, 31, 73),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              TextField(
                controller: searchBaseController,
                decoration: const InputDecoration(
                    labelText: 'Search Base',
                    hintText: 'Enter the search base (e.g., c=KR)'),
              ),
              TextField(
                controller: searchFilterController,
                decoration: const InputDecoration(
                    labelText: 'Search Filter',
                    hintText: 'Enter the search filter (e.g., objectclass=*)'),
              ),
              TextField(
                controller: attributesController,
                decoration: const InputDecoration(
                    labelText: 'Attributes Input',
                    hintText:
                        'Enter the attributes to retrieve, separated by space (e.g., cn sn description)'),
              ),
              ElevatedButton(
                onPressed: search,
                child: const Text('Search'),
              ),
              // 검색 결과 표시
              ListView.builder(
                shrinkWrap: true,
                itemCount: ldapResults.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title:
                        Text(ldapResults[index].toString()), // 각 엔트리를 문자열로 표시
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
