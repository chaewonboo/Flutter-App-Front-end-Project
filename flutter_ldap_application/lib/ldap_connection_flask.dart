import 'package:flutter/material.dart';
import 'ldap_service_flask.dart';
import 'ldap_menu.dart';

class LdapConnection extends StatefulWidget {
  const LdapConnection({super.key});

  @override
  State<LdapConnection> createState() => _LdapConnectionState();
}

class _LdapConnectionState extends State<LdapConnection> {
  // User Data Input Controller 생성
  final TextEditingController serverNameController = TextEditingController();
  final TextEditingController hostController = TextEditingController();
  final TextEditingController portController = TextEditingController();
  final TextEditingController bindDNController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController baseDNController = TextEditingController();
  bool ssl = false;

  // Android Emulator Setting
  LdapService ldapService = LdapService('http://10.0.2.2:5000');
  // LdapService ldapService = LdapService('http://localhost:5000');

  void connect() async {
    var credentials = {
      'server_name': serverNameController.text,
      'address': hostController.text,
      'port': int.parse(portController.text),
      'bind_DN': bindDNController.text,
      'bind_PW': passwordController.text,
      'base_DN': baseDNController.text,
      'use_ssl': ssl
    };

    var result = await ldapService.connectToLdap(credentials);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
            result['success'] ? 'Connection Successful' : 'Connection Failed'),
        content: Text(result['message']),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (result['success']) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const LdapMenuScreen()),
                );
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 240, 240, 241),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 240, 241),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              'assets/icons/ChakanLDAP_logo.png',
              width: 140,
              height: 24
            ),
            const Text('ChakanLDAP Server Control Panel - Server to Administer',
            style: TextStyle(color: Colors.black)),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.0),
          child: Container(
            color: Colors.black,
            height: 1.0,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              TextField(
                controller: serverNameController,
                decoration: const InputDecoration(
                    labelText: 'Server Name',
                    hintText: 'Enter Server Name e.g., Ubuntu22.04.03'),
              ),
              TextField(
                controller: hostController,
                decoration: const InputDecoration(
                    labelText: 'IP Address',
                    hintText:
                        'Enter LDAP Server IP Address e.g., 192.168.56.103'),
              ),
              TextField(
                controller: portController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Port Number',
                  hintText: 'Enter LDAP Server Port number e.g., 2389',
                ),
              ),
              TextField(
                controller: bindDNController,
                decoration: const InputDecoration(
                    labelText: 'User Account',
                    hintText: 'Enter the User Account a.k.a. BindDN'),
              ),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                    labelText: 'Password', hintText: 'Enter Password'),
              ),
              TextField(
                controller: baseDNController,
                decoration: const InputDecoration(
                    labelText: 'Base DN',
                    hintText: 'Enter Base DN e.g., o=dsmentoring'),
              ),
              SwitchListTile(
                title: const Text('Use SSL/TLS'),
                value: ssl,
                onChanged: (bool value) {
                  setState(() {
                    ssl = value;
                  });
                },
              ),
              ElevatedButton(
                onPressed: connect,
                child: const Text('Connect'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
