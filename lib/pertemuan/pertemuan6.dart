import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

// Nama class saya ubah ke Pertemuan6 agar sesuai dengan navigasi di Dashboard kamu
class Pertemuan6 extends StatefulWidget {
  const Pertemuan6({super.key});

  @override
  _FormCheckboxExampleState createState() => _FormCheckboxExampleState();
}

class _FormCheckboxExampleState extends State<Pertemuan6> {
  // Form controllers
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _kelasController = TextEditingController();
  
  // Checkbox states
  bool _isCheckedSyarat = false;
  String _errorText = '';
  
  // Hobby checkboxes
  final Map<String, bool> _hobbies = {    
    'Membaca': false,    
    'Olahraga': false,    
    'Musik': false,    
    'Game': false,    
    'Traveling': false,
  };
  
  // Form validation errors
  String _namaError = '';
  String _nimError = '';
  String _kelasError = '';
  String _hobbyError = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(        
        backgroundColor: Colors.grey.shade100,        
        appBar: AppBar(          
          backgroundColor: Colors.indigo, // Saya sesuaikan ke Indigo agar senada dengan Dashboard
          foregroundColor: Colors.white,
          title: const Text(
            'Latihan Pertemuan 6',            
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
          ),          
          shape: const RoundedRectangleBorder(            
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),          
          elevation: 0,          
          centerTitle: true,
        ),        
        body: SingleChildScrollView(          
          child: Container(            
            padding: const EdgeInsets.all(24),            
            child: Column(              
              crossAxisAlignment: CrossAxisAlignment.start,              
              children: [
                // Form Section
                Card(                  
                  elevation: 8,                  
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),                  
                  child: Container(                    
                    padding: const EdgeInsets.all(20),                    
                    child: Column(                      
                      crossAxisAlignment: CrossAxisAlignment.start,                      
                      children: [
                        Row(                          
                          children: [
                            Container(                              
                              width: 4,                              
                              height: 24,                              
                              decoration: BoxDecoration(color: Colors.indigo, borderRadius: BorderRadius.circular(2)),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Data Diri',                              
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildTextField(_namaController, 'Nama Lengkap', 'Masukkan nama lengkap', Icons.person_outline, _namaError),
                        const SizedBox(height: 16),
                        _buildTextField(_nimController, 'NIM', 'Masukkan NIM Anda', Icons.numbers, _nimError, isNumber: true),
                        const SizedBox(height: 16),
                        _buildTextField(_kelasController, 'Kelas', 'Contoh: 01SIFP001', Icons.class_, _kelasError),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Hobi Section
                Card(                  
                  elevation: 8,                  
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),                  
                  child: Container(                    
                    padding: const EdgeInsets.all(20),                    
                    child: Column(                      
                      crossAxisAlignment: CrossAxisAlignment.start,                      
                      children: [
                        Row(                          
                          children: [
                            Container(                              
                              width: 4,                              
                              height: 24,                              
                              decoration: BoxDecoration(color: Colors.orange.shade600, borderRadius: BorderRadius.circular(2)),
                            ),
                            const SizedBox(width: 12),
                            const Text('Hobi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            const Text('(Pilih minimal 1)', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        GridView.count(                            
                          shrinkWrap: true,                            
                          crossAxisCount: 2,                            
                          physics: const NeverScrollableScrollPhysics(),                            
                          childAspectRatio: 3,                            
                          children: _hobbies.keys.map((hobby) {
                            return CheckboxListTile(                                
                              title: Text(hobby, style: const TextStyle(fontSize: 14)),                                
                              value: _hobbies[hobby],                                
                              onChanged: (bool? value) {
                                setState(() {
                                  _hobbies[hobby] = value ?? false;
                                  if (_hobbies.values.any((selected) => selected)) _hobbyError = '';
                                });
                              },                                
                              activeColor: Colors.orange.shade600,                                
                              controlAffinity: ListTileControlAffinity.leading,
                            );
                          }).toList(),
                        ),
                        if (_hobbyError.isNotEmpty) _buildErrorText(_hobbyError),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Syarat Section
                Card(                  
                  elevation: 4,                  
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),                  
                  child: CheckboxListTile(                          
                    title: const Text('Saya menyetujui syarat dan ketentuan', style: TextStyle(fontSize: 14)),                          
                    value: _isCheckedSyarat,                          
                    onChanged: (bool? value) {
                      setState(() {
                        _isCheckedSyarat = value ?? false;
                        if (_isCheckedSyarat) _errorText = '';
                      });
                    },                          
                    activeColor: Colors.green,                          
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
                if (_errorText.isNotEmpty) _buildErrorText(_errorText),
                
                const SizedBox(height: 24),
                
                SizedBox(                  
                  width: double.infinity,                  
                  child: ElevatedButton(                    
                    onPressed: () => _validateAndSubmit(context),                    
                    style: ElevatedButton.styleFrom(                      
                      backgroundColor: Colors.indigo,                      
                      foregroundColor: Colors.white,                      
                      padding: const EdgeInsets.symmetric(vertical: 14),                      
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),                    
                    child: const Text('DAFTAR SEKARANG', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  }

  // Widget helper untuk merapikan textfield
  Widget _buildTextField(TextEditingController controller, String label, String hint, IconData icon, String error, {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.indigo),
        errorText: error.isNotEmpty ? error : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildErrorText(String msg) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 8),
      child: Text(msg, style: const TextStyle(color: Colors.red, fontSize: 12)),
    );
  }
  
  void _validateAndSubmit(BuildContext context) {
    setState(() {
      _namaError = _namaController.text.isEmpty ? 'Nama tidak boleh kosong' : '';
      _nimError = _nimController.text.isEmpty ? 'NIM tidak boleh kosong' : (_nimController.text.length < 8 ? 'NIM minimal 8 karakter' : '');
      _kelasError = _kelasController.text.isEmpty ? 'Kelas tidak boleh kosong' : '';
      _hobbyError = !_hobbies.values.any((s) => s) ? 'Pilih minimal 1 hobi' : '';
      _errorText = !_isCheckedSyarat ? 'Anda harus menyetujui syarat' : '';
      
      if ([_namaError, _nimError, _kelasError, _hobbyError, _errorText].every((e) => e.isEmpty)) {
        _showSuccessDialog(context);
      }
    });
  }

  void _showSuccessDialog(BuildContext context) {
    List<String> selectedHobbies = _hobbies.keys.where((h) => _hobbies[h] == true).toList();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text('Berhasil!', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Nama: ${_namaController.text}'),
            Text('NIM: ${_nimController.text}'),
            Text('Hobi: ${selectedHobbies.join(', ')}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetForm();
              Fluttertoast.showToast(msg: "Data Berhasil Disimpan!");
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    _namaController.clear();
    _nimController.clear();
    _kelasController.clear();
    _hobbies.updateAll((k, v) => false);
    setState(() => _isCheckedSyarat = false);
  }
}