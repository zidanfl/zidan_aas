import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddTransactionPage extends StatefulWidget {
  final Map<String, dynamic>? item;
  const AddTransactionPage({super.key, this.item});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedType = 'expense';

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _titleController.text = widget.item!['title'];
      _amountController.text = widget.item!['amount'].toString();
      _selectedType = widget.item!['type'];
    }
  }

  Future<void> simpanData() async {
    if (_titleController.text.isEmpty || _amountController.text.isEmpty) return;

    final user = Supabase.instance.client.auth.currentUser;

    final data = {
      'title': _titleController.text,
      'amount': int.parse(_amountController.text),
      'type': _selectedType,
      'user_id': user?.id, // Sangat penting!
    };

    if (widget.item == null) {
      await Supabase.instance.client.from('transactions').insert(data);
    } else {
      await Supabase.instance.client.from('transactions').update(data).match({'id': widget.item!['id']});
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item == null ? 'Tambah Transaksi' : 'Edit Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: InputDecoration(labelText: 'Nama Transaksi', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            const SizedBox(height: 16),
            TextField(controller: _amountController, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Nominal', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
              items: const [
                DropdownMenuItem(value: 'income', child: Text('Pemasukan (+)')),
                DropdownMenuItem(value: 'expense', child: Text('Pengeluaran (-)')),
              ],
              onChanged: (v) => setState(() => _selectedType = v!),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: simpanData,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                child: const Text('Simpan Perubahan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}