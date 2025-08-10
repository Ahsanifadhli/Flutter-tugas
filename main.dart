import 'package:flutter/material.dart';

void main() => runApp(SiswaApp());

class SiswaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Siswa',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> siswaList = ['Budi', 'Siti'];

  void _tambahSiswa(String namaBaru) {
    setState(() {
      siswaList.add(namaBaru);
    });
  }

  void _bukaFormTambah() {
    showDialog(
      context: context,
      builder: (context) {
        return TambahSiswaForm(onSubmit: _tambahSiswa);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Siswa')),
      body: ListView.builder(
        itemCount: siswaList.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(siswaList[index]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaFormTambah,
        child: Icon(Icons.add),
        tooltip: 'Tambah Siswa',
      ),
    );
  }
}

class TambahSiswaForm extends StatefulWidget {
  final Function(String) onSubmit;

  TambahSiswaForm({required this.onSubmit});

  @override
  State<TambahSiswaForm> createState() => _TambahSiswaFormState();
}

class _TambahSiswaFormState extends State<TambahSiswaForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(_namaController.text.trim());
      Navigator.of(context).pop(); // Tutup dialog
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Tambah Siswa'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _namaController,
          decoration: InputDecoration(labelText: 'Nama Siswa'),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Nama tidak boleh kosong';
            } else if (value.trim().length < 3) {
              return 'Minimal 3 karakter';
            }
            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text('Simpan'),
        ),
      ],
    );
  }
}
