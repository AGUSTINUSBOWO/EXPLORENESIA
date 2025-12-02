import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
class CurrencyPickerModal extends StatefulWidget {
  final Map<String, String> currencies;

  const CurrencyPickerModal({Key? key, required this.currencies})
      : super(key: key);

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
    setState(() {
      _searchQuery = query;
      _filteredCurrencies = Map.fromEntries(
        widget.currencies.entries.where((entry) {
          final key = entry.key.toLowerCase();
          final value = entry.value.toLowerCase();
          final search = query.toLowerCase();
          return key.contains(search) || value.contains(search);
        }),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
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
            height: 5,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: _filterCurrencies,
              decoration: InputDecoration(
                hintText: 'Cari mata uang (mis: IDR atau Rupiah)',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCurrencies.length,
              itemBuilder: (context, index) {
                final currencyCode = _filteredCurrencies.keys.elementAt(index);
                final currencyName = _filteredCurrencies.values.elementAt(index);
                return ListTile(
                  title: Text(currencyCode,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(currencyName),
                  onTap: () {
                    Navigator.pop(context, currencyCode);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
