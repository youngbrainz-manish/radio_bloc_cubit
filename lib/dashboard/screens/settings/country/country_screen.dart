import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/dashboard/screens/settings/country/country.dart';
import 'package:myapp/widgets/gradient_scaffold.dart';

class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key});

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  List<Country> _countries = [];
  List<Country> _filteredCountries = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCountries();
    _searchController.addListener(_filterCountries);
  }

  Future<void> _loadCountries() async {
    final String response = await rootBundle.loadString('lib/data/country.json');
    final List<dynamic> data = json.decode(response);
    setState(() {
      _countries = data.map((json) => Country.fromJson(json)).toList();
      _filteredCountries = _countries;
    });
  }

  void _filterCountries() {
    final String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCountries = _countries
          .where((country) => country.name.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: AppBar(title: const Text('Select Country'),),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for a country',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCountries.length,
              itemBuilder: (context, index) {
                final Country country = _filteredCountries[index];
                return Card(
                  child: ListTile(
                    title: Text(country.name),
                    subtitle: Text('ISO: ${country.iso31661}'),
                    trailing: Text('${country.stationcount} stations'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
