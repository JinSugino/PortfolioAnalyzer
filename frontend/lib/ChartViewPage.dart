import 'package:flutter/material.dart';
import 'widgets/stock_file_list_widget.dart';
import 'widgets/stock_line_chart_widget.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fl_chart/fl_chart.dart';

class ChartViewPage extends StatefulWidget {
  @override
  _ChartViewPageState createState() => _ChartViewPageState();
}

class _ChartViewPageState extends State<ChartViewPage> {
  List<String> _files = [];
  String? _selectedFile;
  List<FlSpot> _spots = [];
  List<String> _dates = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _fetchFileList();
  }

  Future<void> _fetchFileList() async {
    final response = await http.get(Uri.parse('http://localhost:8000/list_data_files'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        _files = List<String>.from(data['files']);
      });
    }
  }

  Future<void> _fetchFileContent(String filename) async {
    setState(() {
      _loading = true;
      _selectedFile = filename;
      _spots = [];
      _dates = [];
    });

    final response = await http.get(Uri.parse('http://localhost:8000/data/$filename'));
    if (response.statusCode == 200) {
      final lines = response.body.split('\n');
      final spots = <FlSpot>[];
      final dates = <String>[];

      for (int i = 3; i < lines.length; i++) { // ヘッダー3行スキップ
        final row = lines[i].split(',');
        if (row.length >= 2 && row[1].trim().isNotEmpty) {
          try {
            final x = (i - 3).toDouble();
            final y = double.tryParse(row[1]) ?? 0;
            spots.add(FlSpot(x, y));
            dates.add(row[0]);
          } catch (_) {}
        }
      }

      setState(() {
        _spots = spots;
        _dates = dates;
        _loading = false;
      });
    } else {
      setState(() {
        _spots = [];
        _dates = [];
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('銘柄チャート')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StockFileListWidget(
              filesWithNames: {for (var f in _files) f: f}, // 銘柄名がファイル名と同じでよければこれでOK
              selectedFile: _selectedFile,
              onFileSelected: _fetchFileContent,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _loading
                  ? Center(child: CircularProgressIndicator())
                  : StockLineChartWidget(spots: _spots, dates: _dates),
            ),
          ],
        ),
      ),
    );
  }
}
