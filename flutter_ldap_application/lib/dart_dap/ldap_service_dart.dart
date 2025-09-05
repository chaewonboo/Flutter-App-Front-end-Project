import 'package:dartdap/dartdap.dart';

class LdapService {
  final String serverName;
  final String host;
  final int port;
  final String bindDN;
  final String password;
  final String baseDN;
  final bool ssl; // false = LDAP, true = ssl/tls

  // 생성자
  LdapService(this.serverName, this.host, this.port, this.bindDN,
      this.password, this.baseDN, this.ssl);

  // 비동기 방식으로 LDAP Server connection을 구현
  Future<LdapConnection> connect() async {
    var connection = LdapConnection(
        host: host, ssl: ssl, port: port, bindDN: bindDN, password: password);
    try {
      await connection.open();
      await connection.bind();
      String msg = '''
                       --- Connection Info --- 
        Current LDAP Server address is: [$host:$port]
        Administrator user bind DN is: [$bindDN]
        Password for user '$bindDN': [$password]
        ------------------------------------------------------
      ''';
      print(msg);
    } catch (e) {
      print("Failed to connect to LDAP server: $e");
      throw Exception("Failed to connect to LDAP server: $e");
    }
    return connection;
  }
}
