import 'package:flutter/material.dart';
import 'ldap_service_dart.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect to LDAP Server'),
        backgroundColor: Color.fromARGB(255, 7, 31, 73),
      ),
      body: SingleChildScrollView(
        // Scroll 추가하여 Padding Keybord Pixel 문제 해결
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              TextField(
                // User Input Widget 구현
                controller: serverNameController,
                decoration: const InputDecoration(
                  labelText: 'Server Name',
                  hintText: 'Enter Server Name e.g., Ubuntu22.04.03'
                  ),
              ),
              TextField(
                controller: hostController,
                decoration: const InputDecoration(
                  labelText: 'IP Address',
                  hintText: 'Enter LDAP Server IP Address e.g., 192.168.56.103'
                ),
              ),
              TextField(
                controller: portController,
                decoration: const InputDecoration(
                  labelText: 'Port Number',
                  hintText: 'Enter LDAP Server Port numer e.g., 2389',
                ),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: bindDNController,
                decoration: const InputDecoration(
                  labelText: 'User Account',
                  hintText: 'Enter the User Account a.k.a. BindDN'
                ),
              ),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  hintText: 'Enter Password'
                  ),
                obscureText: true,
              ),
              TextField(
                controller: baseDNController,
                decoration: const InputDecoration(
                  labelText: 'Base DN',
                  hintText: 'Enter Base DN e.g., o=dsmentoring'
                  ),
              ),
              SwitchListTile(
                title: const Text('Use SSL/TLS'),
                value: ssl,
                onChanged: (bool value){
                  setState(() {
                    ssl = value;
                  });
                },
              ),
              ElevatedButton(
                // Connection Button 구현
                onPressed: () async{
                  // User Input Variable save
                  final ldapService = LdapService(
                    serverNameController.text // serverName
                    , hostController.text // host
                    , int.parse(portController.text) // port
                    , bindDNController.text // bindDN (cn=Directory Manager)
                    , passwordController.text
                    , baseDNController.text
                    , ssl);
                  try {
                    final connection = await ldapService.connect();
                    showDialog(
                      context: context, 
                      builder: (context) => AlertDialog(
                        title: const Text('Connection Successful'),
                        content: Text('Connected to LDAP Server at ${hostController.text}:${portController.text}'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                    connection.close();
                  } catch(e) {
                    showDialog(
                      context: context, 
                      builder: (context) => AlertDialog(
                        title: const Text('Connection Failed'),
                        content: Text('Failed to connection: ${e}'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: const Text('Connection'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
