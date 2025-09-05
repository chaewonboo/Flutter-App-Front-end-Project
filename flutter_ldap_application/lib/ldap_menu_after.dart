import 'package:flutter/material.dart';
import 'menu_screen/get_ldap_entry_screen.dart';
import 'menu_screen/create_ldap_entry_screen.dart';
import 'menu_screen/add_attribute_screen.dart';
import 'menu_screen/replace_attribute_screen.dart';
import 'menu_screen/delete_attribute_screen.dart';
import 'menu_screen/rdn_entry_screen.dart';
import 'menu_screen/multi_value_attribute_screen.dart';
import 'menu_screen/delete_entry_screen.dart';
import 'menu_screen/ldap_metric_screen.dart';
import 'menu_screen/export_dit_screen.dart';
import 'menu_screen/quit_screen.dart';
import 'control_panel_menu/manage_entries.dart';

class LdapMenuScreen extends StatelessWidget {
  const LdapMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // button size screen 80%
    double buttonWidth = MediaQuery.of(context).size.width * 0.8;

    Widget customButton(String text, VoidCallback onPressed) {
      return SizedBox(
        width: buttonWidth,
        child: ElevatedButton(
          onPressed: onPressed,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(text),
          ),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            alignment: Alignment.centerLeft,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Page'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Row(
        children: [
          // 왼쪽 메뉴 창
          Container(
            width: 250,
            color: Colors.blueGrey[50],
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                ExpansionTile(
                  title: const Text('디렉토리 데이터'),
                  backgroundColor: Color.fromARGB(113, 139, 135, 135),
                  children: <Widget>[
                    ListTile(
                        title: const Text('Manage Entries'),
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return Dialog(
                                child: Container(
                                  width: 600,
                                  height: 400,
                                  child: MenageEntries(),
                                ),
                              );
                            },
                          );
                        }),
                    ListTile(
                      title: const Text('1) Get LDAP entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const GetLdapEntryScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text('2) Create entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AddEntryScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text('3) Modify delete entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const DeleteEntryScreen()),
                        );
                      },
                    ),
                  ],
                ),
                ExpansionTile(
                  title: const Text('Attribute Operations'),
                  children: <Widget>[
                    ListTile(
                      title: const Text('4) Modify Add Attribute for entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AddAttributeScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title:
                          const Text('5) Modify Replace Attribute for entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const ReplaceAttributeScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text('6) Modify Delete Attribute for entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const DeleteAttributeScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text('7) Modify RDN Attribute for entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const RDNAttributeScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text(
                          '8) Modify Multi-Value Attribute Change for entry'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const MultiValueAttributeScreen()),
                        );
                      },
                    ),
                  ],
                ),
                ExpansionTile(
                  title: const Text('Miscellaneous Operations'),
                  children: <Widget>[
                    ListTile(
                      title: const Text('9) LDAP Metrics'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LdapMetricScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text('10) Export DIT to ldif File'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ExportDITScreen()),
                        );
                      },
                    ),
                    ListTile(
                      title: const Text('q) Quit'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const QuitScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 오른쪽 콘텐츠 영역
          Expanded(
            child: Center(
              child: Text('Select an option from the menu'),
            ),
          ),
        ],
      ),
    );
  }
}
