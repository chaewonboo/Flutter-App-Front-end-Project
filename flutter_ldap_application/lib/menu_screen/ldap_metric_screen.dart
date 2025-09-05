import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../ldap_service_flask.dart';

class LdapMetricScreen extends StatefulWidget {
  const LdapMetricScreen({super.key});

  @override
  State<LdapMetricScreen> createState() => _LdapMetricScreenState();
}

class _LdapMetricScreenState extends State<LdapMetricScreen> {

  LdapService ldapService =
      LdapService('http://10.0.2.2:5000'); // 서버 URL을 적절히 수정
  Map<String, dynamic> metrics = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchMetrics();
  }

  void fetchMetrics() async {
    var result = await ldapService.metricsLdap();
    if (result['success']) {
      setState(() {
        metrics = result['usage'];
        loading = false;
      });
    } else {
      setState(() {
        loading = false;
      });
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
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
        title: const Text('LDAP Metrics'),
        backgroundColor: Color.fromARGB(255, 7, 31, 73),
      ),
      body: Scrollbar(
        thumbVisibility: true,
        interactive: true,
        child: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      ...metrics.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Text('${entry.key}: ${entry.value}'),
                      );
                    }).toList(),
                    const SizedBox(height: 20),
                    const Text('Metrics Graph', 
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      )),
                    SizedBox(
                      height: 300,
                      child: PieChart(
                        PieChartData(
                          sections: [
                            PieChartSectionData(value: 10),
                            PieChartSectionData(value: 20),
                            PieChartSectionData(value: 30),
                            PieChartSectionData(value: 40),
                          ]
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      )
    );
  }
}
