import 'package:flutter/material.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  String _selectedStatus = 'Semua';

  final _history = [
    {
      'status': 'Done',
      'method': 'Tunai',
      'code': 'TRX-100-10102030405',
      'amount': 'Rp 125.000',
      'time': '24 Jan 2021. 11:02',
    },
    {
      'status': 'Draft',
      'method': 'Tunai',
      'code': 'TRX-100-10102030405',
      'amount': 'Rp 125.000',
      'time': '24 Jan 2021. 11:02',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final visibleList = _selectedStatus == 'Semua'
        ? _history
        : _history.where((e) => e['status'] == _selectedStatus).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: ['Semua', 'Done', 'Draft'].map((status) {
                final active = _selectedStatus == status;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(status),
                    selected: active,
                    onSelected: (_) => setState(() => _selectedStatus = status),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: visibleList.length,
              itemBuilder: (context, index) {
                final row = visibleList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text('${row['status']} • ${row['method']} ${row['code']}'),
                    subtitle: Text(row['time']!),
                    trailing: Text(
                      row['amount']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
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
