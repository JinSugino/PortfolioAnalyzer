import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'widgets/StockInputWidget.dart';  // widgetsフォルダ内のStockInputWidget.dartをimport

class StockManagePage extends StatefulWidget {
  @override
  _StockManagePageState createState() => _StockManagePageState();
}

class _StockManagePageState extends State<StockManagePage> {
  String _message = '';

  Future<void> _downloadStock(String country, String exchange, String ticker) async {
    // API側の仕様に合わせて適宜bodyを調整してください
    final response = await http.post(
      Uri.parse('http://localhost:8000/download_stock'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'ticker': ticker}),
    );

    if (response.statusCode == 200) {
      setState(() {
        _message = 'ダウンロード成功: $ticker';
      });
    } else {
      setState(() {
        _message = 'エラー: ${response.statusCode}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('銘柄コードでダウンロード')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StockInputWidget(
              onSubmit: (country, exchange, ticker) {
                _downloadStock(country, exchange, ticker);
              },
            ),
            SizedBox(height: 20),
            Text(_message),
          ],
        ),
      ),
    );
  }
}
