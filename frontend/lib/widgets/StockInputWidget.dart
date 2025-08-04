import 'package:flutter/material.dart';

class StockInputWidget extends StatefulWidget {
  final void Function(String country, String exchange, String ticker) onSubmit;

  const StockInputWidget({required this.onSubmit, Key? key}) : super(key: key);

  @override
  _StockInputWidgetState createState() => _StockInputWidgetState();
}

class _StockInputWidgetState extends State<StockInputWidget> {
  String _selectedCountry = '日本';
  String _selectedExchange = '東証';
  final _tickerController = TextEditingController();
  String? _errorText;

  final Map<String, List<String>> _exchangesByCountry = {
    '日本': ['東証', '名証'],
    '米国': ['NYSE', 'NASDAQ'],
  };

  final Map<String, String> _placeholders = {
    '東証': '例: 7203.T',
    '名証': '例: 1234.N',
    'NYSE': '例: AAPL',
    'NASDAQ': '例: MSFT',
  };

  bool _validateTicker(String country, String exchange, String ticker) {
    if (country == '日本') {
      final pattern = exchange == '東証'
          ? r'^\d{4}\.T$'
          : exchange == '名証'
              ? r'^\d{4}\.N$'
              : null;
      if (pattern == null) return false;
      return RegExp(pattern, caseSensitive: false).hasMatch(ticker);
    } else if (country == '米国') {
      return RegExp(r'^[A-Za-z]{1,5}$').hasMatch(ticker);
    }
    return false;
  }

  void _onCountryChanged(String? newCountry) {
    if (newCountry == null) return;
    setState(() {
      _selectedCountry = newCountry;
      final exchanges = _exchangesByCountry[newCountry]!;
      _selectedExchange = exchanges.first;
      _tickerController.clear();
      _errorText = null;
    });
  }

  void _onExchangeChanged(String? newExchange) {
    if (newExchange == null) return;
    setState(() {
      _selectedExchange = newExchange;
      _tickerController.clear();
      _errorText = null;
    });
  }

  void _submit() {
    final ticker = _tickerController.text.trim();
    if (!_validateTicker(_selectedCountry, _selectedExchange, ticker)) {
      setState(() {
        _errorText = '銘柄コードの形式が正しくありません';
      });
      return;
    }
    setState(() {
      _errorText = null;
    });
    widget.onSubmit(_selectedCountry, _selectedExchange, ticker.toUpperCase());
  }

  @override
  Widget build(BuildContext context) {
    final exchanges = _exchangesByCountry[_selectedCountry] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('国を選択', style: TextStyle(fontWeight: FontWeight.bold)),
        DropdownButton<String>(
          value: _selectedCountry,
          items: _exchangesByCountry.keys
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          onChanged: _onCountryChanged,
        ),
        SizedBox(height: 12),
        Text('証券取引所を選択', style: TextStyle(fontWeight: FontWeight.bold)),
        DropdownButton<String>(
          value: _selectedExchange,
          items: exchanges
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: _onExchangeChanged,
        ),
        SizedBox(height: 12),
        Text('銘柄コードを入力', style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _tickerController,
          decoration: InputDecoration(
            hintText: _placeholders[_selectedExchange] ?? '',
            errorText: _errorText,
            border: OutlineInputBorder(),
          ),
          onSubmitted: (_) => _submit(),
        ),
        SizedBox(height: 8),
        ElevatedButton(
          onPressed: _submit,
          child: Text('検索'),
        ),
      ],
    );
  }
}
