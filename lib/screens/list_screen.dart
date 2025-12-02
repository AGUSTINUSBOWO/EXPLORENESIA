// lib/screens/list_screen.dart

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ListScreen extends StatefulWidget {
  const ListScreen({Key? key}) : super(key: key);

  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  List<dynamic> _allItems = [];
  List<dynamic> _filteredItems = [];
  bool _loading = true;
  String _error = '';
  final TextEditingController _searchController = TextEditingController();


  final String apiKey = "cace3cdc1e23dddabb138968";

  @override
  void initState() {
    super.initState();
    fetchData();
    _searchController.addListener(_filterCurrencies);
  }


  Future<void> fetchData() async {

    final Uri url = Uri.parse("https://v6.exchangerate-api.com/v6/$apiKey/codes");

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['result'] == 'success') {
          setState(() {
       
            _allItems = data['supported_codes'];
            _filteredItems = _allItems;
            _loading = false;
          });
        } else {
          setState(() {
            _error = 'Gagal memuat data: ${data['error-type']}';
            _loading = false;
          });
        }
      } else {
        setState(() {
          _error = 'Gagal terhubung ke server. Kode: ${response.statusCode}';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Terjadi kesalahan jaringan: $e';
        _loading = false;
      });
    }
  }

  void _filterCurrencies() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredItems = _allItems.where((item) {
        final code = item[0].toString().toLowerCase();
        final name = item[1].toString().toLowerCase();
        return code.contains(query) || name.contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Mata Uang"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Cari berdasarkan kode atau nama...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[200],
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(_error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.red)),
        ),
      );
    }
    if (_filteredItems.isEmpty) {
      return const Center(
        child: Text('Tidak ada mata uang yang ditemukan.'),
      );
    }

    return ListView.builder(
      itemCount: _filteredItems.length,
      itemBuilder: (context, index) {
        final item = _filteredItems[index];
        final String currencyCode = item[0];
        final String currencyName = item[1];

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              child: Text(
                currencyCode[0],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            title: Text(currencyName, style: const TextStyle(fontWeight: FontWeight.w500)),
            subtitle: Text(currencyCode),
            onTap: () {
              Navigator.pop(context, currencyCode);
            },
          ),
        );
      },
    );
  }
}