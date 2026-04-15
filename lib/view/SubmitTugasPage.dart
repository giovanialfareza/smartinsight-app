import 'package:flutter/material.dart';

class SubmitTugasPage extends StatefulWidget {
  final String namaMK;

  const SubmitTugasPage({super.key, required this.namaMK});

  @override
  State<SubmitTugasPage> createState() => _SubmitTugasPageState();
}

class _SubmitTugasPageState extends State<SubmitTugasPage> {
  final _formKey = GlobalKey<FormState>();
  String tugas = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Submit Tugas ${widget.namaMK}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Isi Tugas",
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tugas tidak boleh kosong";
                  }
                  return null;
                },
                onSaved: (value) => tugas = value!,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Tugas berhasil dikumpulkan")),
                    );

                    Navigator.pop(context);
                  }
                },
                child: const Text("Submit"),
              )
            ],
          ),
        ),
      ),
    );
  }
}