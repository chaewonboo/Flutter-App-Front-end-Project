// lib/services/ldap_service.dart
import 'package:http/http.dart' as http;
import 'dart:convert';

class LdapService {
  final String serverUrl;

  LdapService(this.serverUrl);

  // LDAP_Bind function /connect
  Future<Map<String, dynamic>> connectToLdap(
      Map<String, dynamic> credentials) async {
    var url = Uri.parse('$serverUrl/connect');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(credentials));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Connected successfully'};
    } else {
      print('${response.body}');
      return {
        'success': false,
        'message': 'Failed to connect: ${response.body}'
      };
    }
  }

  // get_LDAP_Entry function /search
  Future<Map<String, dynamic>> getLdapEntry(
      Map<String, dynamic> searchParameters) async {
    var url = Uri.parse('$serverUrl/search');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(searchParameters));
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return {
        'success': true,
        'message': 'Search successfully',
        'entries': data['entries']
      };
    } else {
      print('${response.body}');
      return {'success': false, 'message': 'Search failed: ${response.body}'};
    }
  }

  Future<Map<String, dynamic>> addLdapEntry(Map<String, dynamic> data) async {
    var url = Uri.parse('$serverUrl/add_entry');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(data));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Entry added successfully'};
    } else {
      return {
        'success': false,
        'message': 'Failed to add entry: ${response.body}'
      };
    }
  }

  Future<Map<String, dynamic>> deleteLdapEntry(
      Map<String, dynamic> data) async {
    var url = Uri.parse('$serverUrl/delete_entry');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(data));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Entry deleted successfully'};
    } else {
      return {
        'success': false,
        'message': 'Failed to delete entry: ${response.body}'
      };
    }
  }

  Future<Map<String, dynamic>> addLdapAttribute(
      Map<String, dynamic> data) async {
    var url = Uri.parse('$serverUrl/add_attribute');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(data));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Attributes add successfully'};
    } else {
      return {
        'success': false,
        'message': 'Failed to add attributes: ${response.body}'
      };
    }
  }

  Future<Map<String, dynamic>> replaceLdapAttribute(
      Map<String, dynamic> data) async {
    var url = Uri.parse('$serverUrl/replace_attribute');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(data));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Attributes replace successfully'};
    } else {
      return {
        'success': false,
        'message': 'Failed to replace attributes: ${response.body}'
      };
    }
  }

  Future<Map<String, dynamic>> deleteLdapAttribute(
      Map<String, dynamic> data) async {
    var url = Uri.parse('$serverUrl/delete_attribute');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(data));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Attributes delete successfully'};
    } else {
      return {
        'success': false,
        'message': 'Failed to delete attributes: ${response.body}'
      };
    }
  }

  Future<Map<String, dynamic>> renameLdapEntry(
      Map<String, dynamic> data) async {
    var url = Uri.parse('$serverUrl/rdn_entry');
    var response = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: jsonEncode(data));

    if (response.statusCode == 200) {
      return {'success': true, 'message': 'Rename Entry successfully'};
    } else {
      return {
        'success': false,
        'message': 'Failed to Rename Entry: ${response.body}'
      };
    }
  }

  Future<Map<String, dynamic>> metricsLdap() async {
    var url = Uri.parse('$serverUrl/metrics');
    var response =
        await http.post(url, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return {'success': true, 'message': 'Metrics retrieved successfully', 'usage': data['usage']};
    } else {
      return {
        'success': false,
        'message': 'Failed to retrieve Entry: ${response.body}'
      };
    }
  }
}
