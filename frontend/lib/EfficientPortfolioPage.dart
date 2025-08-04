import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EfficientPortfolioPage extends StatefulWidget {
  @override
  _EfficientPortfolioPageState createState() => _EfficientPortfolioPageState();
}

class _EfficientPortfolioPageState extends State<EfficientPortfolioPage> {
  List<dynamic> assetsSummary = [];
  Map<String, dynamic> correlationMatrix = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPortfolioData();
  }

  Future<void> fetchPortfolioData() async {
    final url = Uri.parse('http://localhost:8000/portfolio/summary');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        setState(() {
          assetsSummary = jsonData['assets_summary'];
          correlationMatrix = jsonData['correlation_matrix'];
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('実行可能ポートフォリオ')),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.all(16),
              children: [
                Text('資産別リスクとリターン（散布図に使える）:', style: TextStyle(fontSize: 18)),
                ...assetsSummary.map((asset) => ListTile(
                      title: Text(asset['asset']),
                      subtitle: Text(
                          '期待リターン: ${(asset['expected_return'] * 100).toStringAsFixed(2)}%, リスク: ${(asset['risk'] * 100).toStringAsFixed(2)}%'),
                    )),
                SizedBox(height: 20),
                Text('相関行列（Correlation Matrix）', style: TextStyle(fontSize: 18)),
                ...correlationMatrix.entries.map((row) {
                  return Text('${row.key}: ${row.value}');
                }),
              ],
            ),
    );
  }
}
