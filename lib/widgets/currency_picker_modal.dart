import 'package:flutter/material.dart';

class CurrencyPickerModal extends StatefulWidget {
  final Map<String, String> currencies;
  const CurrencyPickerModal({Key? key, required this.currencies}) : super(key: key);

  @override
  _CurrencyPickerModalState createState() => _CurrencyPickerModalState();
}

class _CurrencyPickerModalState extends State<CurrencyPickerModal> {
  String _searchQuery = '';
  Map<String, String> _filteredCurrencies = {};

  @override
  void initState() {
    super.initState();
    _filteredCurrencies = widget.currencies;
  }

  void _filterCurrencies(String query) {
    _searchQuery = query.toLowerCase();
    setState(() {
      _filteredCurrencies = Map.fromEntries(
        widget.currencies.entries.where((entry) {
          final code = entry.key.toLowerCase();
          final name = entry.value.toLowerCase();
          return code.contains(_searchQuery) || name.contains(_searchQuery);
        }),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      builder: (_, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  onChanged: _filterCurrencies,
                  decoration: InputDecoration(
                    labelText: 'Cari mata uang (Kode atau Nama)',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Theme.of(context).primaryColor),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  itemCount: _filteredCurrencies.length,
                  itemBuilder: (context, index) {
                    final code = _filteredCurrencies.keys.elementAt(index);
                    final name = _filteredCurrencies.values.elementAt(index);
                    return ListTile(
                      title: Text('$code - $name'),
                      onTap: () {
                        Navigator.pop(context, code);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}