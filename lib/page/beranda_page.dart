import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String, String, String) onSubmit;

  const BerandaPage({
    super.key,
    required this.onSubmit,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _skillController = TextEditingController();
  final TextEditingController _expController = TextEditingController();
  final TextEditingController _eduController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // SUBMIT CV
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Konfirmasi"),
                  content: AlertContentText("Input data CV sekarang?"),
                  onConfirmButtonPressed: (ctx) {
                    Navigator.pop(context);

                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Input Data CV"),
                        content: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: _namaController,
                                decoration: const InputDecoration(
                                  labelText: "Nama",
                                ),
                              ),
                              TextField(
                                controller: _skillController,
                                decoration: const InputDecoration(
                                  labelText: "Skills",
                                ),
                              ),
                              TextField(
                                controller: _expController,
                                decoration: const InputDecoration(
                                  labelText: "Experience",
                                ),
                              ),
                              TextField(
                                controller: _eduController,
                                decoration: const InputDecoration(
                                  labelText: "Education",
                                ),
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Batal"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              widget.onSubmit(
                                _namaController.text,
                                _skillController.text,
                                _expController.text,
                                _eduController.text,
                              );

                              Navigator.pop(context);

                              CherryToast.success(
                                title: const Text(
                                  "Data Berhasil Tersimpan!",
                                ),
                              ).show(context);
                            },
                            child: const Text("Simpan"),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: _buildButton("Submit CV", Colors.green),
            ),

            const SizedBox(height: 15),

            // DELETE
            _buildButton("Delete", Colors.red),

            const SizedBox(height: 15),

            // SHOW DIALOG
            _buildButton("Show Dialog", Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color color) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}