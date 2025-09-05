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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            customButton('1)   Get LDAP entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const GetLdapEntryScreen()));
            }),
            customButton('2)   Create entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AddEntryScreen()));
            }),
            customButton('3)   Modify delete entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const DeleteEntryScreen()));
            }),
            customButton('4)   Modify Add Attribute for entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AddAttributeScreen()));
            }),
            customButton('5)   Modify Replace Attribute for entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ReplaceAttributeScreen()));
            }),
            customButton('6)   Modify Delete Attribute for entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const DeleteAttributeScreen()));
            }),
            customButton('7)   Modify RDN Attribute for entry', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const RDNAttributeScreen()));
            }),
            customButton('8)   Modify Multi-Value Attribute Change for entry',
                () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MultiValueAttributeScreen()));
            }),
            customButton('9)   LDAP Metrics', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const LdapMetricScreen()));
            }),
            customButton('10)  Export DIT to ldif File', () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ExportDITScreen()));
            }),
            customButton('q)   quit', () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const QuitScreen()));
            }),
          ],
        ),
      ),
    );
  }
}
