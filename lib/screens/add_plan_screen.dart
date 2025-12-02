// lib/screens/add_plan_screen.dart (UPDATED: Menerima data dari AI)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async'; 

import '../services/currency_service.dart';
import '../widgets/currency_picker_modal.dart';

import '../database/database_helper.dart';
import '../models/activity_model.dart';
import '../models/travel_plan_model.dart';
import '../utils/notification_helper.dart';

class AddPlanScreen extends StatefulWidget {
  final TravelPlan? plan;
  final String? prefilledDestination;
  
  // --- ▼▼▼ TAMBAHAN UNTUK AI ▼▼▼ ---
  final String? prefilledTitle;
  final String? prefilledNotes;
  // --- ▲▲▲ AKHIR TAMBAHAN ▲▲▲ ---

  const AddPlanScreen({
    Key? key,
    this.plan,
    this.prefilledDestination,
    this.prefilledTitle, // <-- Tambah di konstruktor
    this.prefilledNotes, // <-- Tambah di konstruktor
  }) : super(key: key);

  @override
  _AddPlanScreenState createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen> {
  // (Semua controller dan state lainnya tetap sama)
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _destinationController = TextEditingController();
  final _notesController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController(); 
  final dbHelper = DatabaseHelper();
  int? _userId;
  List<Activity> _activities = [];
  final CurrencyApi _currencyApi = CurrencyApi();
  Map<String, String> _allCurrencies = {};
  bool _isLoadingCurrencies = true;
  String _fromCurrency = 'IDR'; 
  String _toCurrency = 'USD'; 
  final _amountController = TextEditingController();
  String _convertedAmount = "0.00";
  bool _isConverting = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _loadCurrencies(); 
    _amountController.addListener(_onAmountChanged); 
  }

  @override
  void dispose() {
    _amountController.removeListener(_onAmountChanged);
    _amountController.dispose();
    _debounce?.cancel();
    _titleController.dispose();
    _destinationController.dispose();
    _notesController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }
  
  // --- ▼▼▼ FUNGSI INI DIMODIFIKASI ▼▼▼ ---
  Future<void> _loadInitialData() async {
    final prefs = await SharedPreferences.getInstance();
    _userId = prefs.getInt('userId');

    // Jika mode EDIT
    if (widget.plan != null) {
      _titleController.text = widget.plan!.title;
      _destinationController.text = widget.plan!.destination;
      _notesController.text = widget.plan!.notes ?? '';
      _dateController.text = widget.plan!.date;
      _timeController.text = widget.plan!.startTime ?? '';
      
      if (widget.plan!.budgetAmount != null && widget.plan!.budgetAmount! > 0) {
        _amountController.text = NumberFormat.decimalPattern('id_ID')
            .format(widget.plan!.budgetAmount);
      }
      if (widget.plan!.budgetCurrency != null && widget.plan!.budgetCurrency!.isNotEmpty) {
        setState(() {
          _fromCurrency = widget.plan!.budgetCurrency!;
        });
      }
      
      final activities = await dbHelper.getActivitiesForPlan(widget.plan!.id!);
      if (mounted) setState(() { _activities = activities; });
    }
    // Jika mode BUAT BARU DARI PETA
    else if (widget.prefilledDestination != null) {
      _destinationController.text = widget.prefilledDestination!;
    }
    
    // --- TAMBAHAN UNTUK AI ---
    // Jika mode BUAT BARU DARI AI
    if (widget.prefilledTitle != null) {
      _titleController.text = widget.prefilledTitle!;
    }
    if (widget.prefilledNotes != null) {
      _notesController.text = widget.prefilledNotes!;
    }
    // --- AKHIR TAMBAHAN AI ---
  }
  // --- ▲▲▲ AKHIR MODIFIKASI ▲▲▲ ---

  // (Sisa file: _savePlanAndActivities, _deletePlan, _addActivity, 
  //  _loadCurrencies, _onAmountChanged, _performConversion, 
  //  _showCurrencyPicker, _swapCurrencies, build, _buildBudgetingSection, 
  //  _buildCurrencySelectorBox, _inputDecoration, _buildSectionHeader
  //  TETAP SAMA SEPERTI JAWABAN SAYA SEBELUMNYA. 
  //  Cukup tambahkan `prefilledTitle` dan `prefilledNotes` di atas.)
  
  // (Saya sertakan kode lengkapnya di bawah agar aman)
  
  void _savePlanAndActivities() async {
    if (_formKey.currentState!.validate() && _userId != null) {
      
      final String budgetAmountStr = _amountController.text.replaceAll('.', '').replaceAll(',', '');
      final double? budgetAmount = double.tryParse(budgetAmountStr);
      
      final planData = TravelPlan(
        id: widget.plan?.id,
        userId: _userId!,
        title: _titleController.text,
        destination: _destinationController.text,
        date: _dateController.text,
        notes: _notesController.text,
        startTime: _timeController.text,
        budgetAmount: budgetAmount, 
        budgetCurrency: _fromCurrency,
      );
      
      int planId;
      if (widget.plan == null) {
        planId = await dbHelper.insertPlan(planData); // CREATE
      } else {
        await dbHelper.updatePlan(planData); // UPDATE
        planId = widget.plan!.id!;
      }
      
      await dbHelper.deleteActivitiesForPlan(planId);
      for (var activity in _activities) {
        await dbHelper.insertActivity(Activity(
            planId: planId,
            dayNumber: activity.dayNumber,
            time: activity.time,
            description: activity.description));
      }

      try {
        final String dateStr = planData.date;
        final String timeStr = planData.startTime ?? '09:00';
        final timeParts = timeStr.split(':');
        final formattedTimeStr = '${timeParts[0].padLeft(2, '0')}:${timeParts[1].padLeft(2, '0')}';
        final DateTime planDateTime = DateTime.parse('$dateStr $formattedTimeStr');
        final DateTime notificationDate = planDateTime.subtract(const Duration(hours: 1));
        
        if (notificationDate.isAfter(DateTime.now())) {
          await NotificationHelper().scheduleNotification(
              id: planId,
              title: 'Pengingat: ${planData.title}',
              body: 'Perjalanan ke ${planData.destination} dimulai 1 jam lagi!',
              scheduledDate: notificationDate);
        } else {
          await NotificationHelper().cancelNotification(planId);
        }
      } catch (e) {
        print("Gagal menjadwalkan notifikasi: $e");
      }

      if (mounted) {
        await NotificationHelper().showImmediateNotification(
          id: 9999 + planId, 
          title: 'Rencana Berhasil Disimpan!',
          body: 'Rencana "${planData.title}" telah disimpan.',
        );
        
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Rencana berhasil disimpan!'),
            backgroundColor: Colors.green));
        Navigator.pop(context, true);
      }
    }
  }
  
  void _deletePlan() async { 
     if (widget.plan != null) {
      await NotificationHelper().cancelNotification(widget.plan!.id!); 
      await dbHelper.deletePlan(widget.plan!.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Rencana berhasil dihapus.')));
        Navigator.pop(context, true);
      }
    }
  }

  void _addActivity() { 
    final dayController = TextEditingController();
    final timeController = TextEditingController();
    final descController = TextEditingController();
    final dialogFormKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        title: const Row( children: [ Icon(Icons.add_task, color: Colors.blueAccent), SizedBox(width: 8), Text('Tambah Kegiatan'),],),
        content: Form(
          key: dialogFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(controller: dayController, decoration: const InputDecoration(labelText: 'Hari ke-', hintText: '1'), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
              const SizedBox(height: 8),
              TextFormField(controller: timeController, decoration: const InputDecoration(labelText: 'Waktu', hintText: '09:00 - 12:00'), validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
              const SizedBox(height: 8),
              TextFormField(controller: descController, decoration: const InputDecoration(labelText: 'Deskripsi Kegiatan'), validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (dialogFormKey.currentState!.validate()) {
                setState(() {
                  _activities.add(Activity(planId: widget.plan?.id ?? 0, dayNumber: int.tryParse(dayController.text) ?? 1, time: timeController.text, description: descController.text));
                  _activities.sort((a, b) => a.dayNumber.compareTo(b.dayNumber));
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  Future<void> _loadCurrencies() async {
    try {
      final currencies = await _currencyApi.fetchCurrencies();
      if (mounted) {
        setState(() {
          _allCurrencies = currencies;
          _isLoadingCurrencies = false;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Gagal memuat daftar mata uang: ${e.toString()}')));
      }
    }
  }

  void _onAmountChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _performConversion();
    });
  }

  Future<void> _performConversion() async {
    final amountText = _amountController.text;
    if (amountText.isEmpty) {
      setState(() { _convertedAmount = "0.00"; _isConverting = false; });
      return;
    }
    
    final String cleanedText = amountText.replaceAll('.', '').replaceAll(',', '');
    final amount = double.tryParse(cleanedText);
    
    if (amount == null || amount == 0) {
      setState(() { _convertedAmount = "0.00"; _isConverting = false; });
      return;
    }
    
    if (_fromCurrency == _toCurrency) {
       setState(() { _convertedAmount = NumberFormat.decimalPattern('id_ID').format(amount); _isConverting = false; });
       return;
    }

    setState(() { _isConverting = true; });

    try {
      final result = await _currencyApi.convertCurrency(
        from: _fromCurrency,
        to: _toCurrency,
        amount: amount,
      );
      
      if (mounted) {
        setState(() {
          _convertedAmount = NumberFormat("#,##0.00", "en_US").format(result);
          _isConverting = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _convertedAmount = "Error";
          _isConverting = false;
        });
      }
    }
  }

  void _showCurrencyPicker(bool isFromCurrency) async {
    if (_isLoadingCurrencies) return;
    final String? selectedCurrency = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return CurrencyPickerModal(currencies: _allCurrencies);
      },
    );
    if (selectedCurrency != null) {
      if (mounted) {
        setState(() {
          if (isFromCurrency) {
            _fromCurrency = selectedCurrency;
          } else {
            _toCurrency = selectedCurrency;
          }
        });
        _performConversion();
      }
    }
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
    _performConversion();
  }


  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.plan == null ? 'Buat Rencana Baru' : 'Edit Rencana'),
        actions: [
          if (widget.plan != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _deletePlan,
              tooltip: 'Hapus Rencana',
            )
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
          children: [
            _buildSectionHeader("Detail Utama Rencana", Icons.info_outline),
            const SizedBox(height: 16),
            TextFormField(controller: _titleController, decoration: _inputDecoration('Judul Perjalanan', Icons.title), validator: (v) => v!.isEmpty ? 'Judul tidak boleh kosong' : null),
            const SizedBox(height: 16),
            TextFormField(controller: _destinationController, decoration: _inputDecoration('Destinasi', Icons.location_on_outlined), validator: (v) => v!.isEmpty ? 'Destinasi tidak boleh kosong' : null),
            const SizedBox(height: 16),
            
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: _dateController,
                    decoration: _inputDecoration('Tanggal Mulai', Icons.calendar_today_outlined),
                    readOnly: true,
                    onTap: () async {
                      final DateTime today = DateTime.now();
                      final DateTime firstAllowableDate = DateTime(today.year, today.month, today.day + 1);
                      final picked = await showDatePicker(
                        context: context, 
                        initialDate: firstAllowableDate,
                        firstDate: firstAllowableDate,
                        lastDate: DateTime(2101)
                      );
                      if (picked != null) _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
                    },
                    validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _timeController,
                    decoration: _inputDecoration('Jam Mulai', Icons.access_time_outlined),
                    readOnly: true,
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: context, 
                        initialTime: TimeOfDay.now(),
                      );
                      if (picked != null) {
                        final String hour = picked.hour.toString().padLeft(2, '0');
                        final String minute = picked.minute.toString().padLeft(2, '0');
                        _timeController.text = '$hour:$minute';
                      }
                    },
                    validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            TextFormField(controller: _notesController, decoration: _inputDecoration('Catatan Umum', Icons.note_alt_outlined), maxLines: 5), // Perbanyak baris
            
            const Divider(height: 40, thickness: 1),
            _buildBudgetingSection(), 
            
            const Divider(height: 40, thickness: 1),
            _buildSectionHeader("Rencana Harian", Icons.list_alt),
            const SizedBox(height: 8),

             if (_activities.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Belum ada kegiatan.\nKlik "Tambah Kegiatan" untuk memulai.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
              ),
            
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _activities.length,
              itemBuilder: (context, index) {
                final activity = _activities[index];
                return Card(
                  elevation: 2, margin: const EdgeInsets.symmetric(vertical: 6), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: primaryColor.withOpacity(0.1), child: Text('${activity.dayNumber}', style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor))),
                    title: Text(activity.description, style: const TextStyle(fontWeight: FontWeight.w500)),
                    subtitle: Text(activity.time),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => setState(() => _activities.removeAt(index)),
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _addActivity,
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Tambah Kegiatan'),
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _savePlanAndActivities,
        icon: const Icon(Icons.save_alt_outlined),
        label: const Text('Simpan Rencana'),
        backgroundColor: primaryColor, foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildBudgetingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader("Perkiraan Budget", Icons.wallet_outlined),
        const SizedBox(height: 16),
        Text(
          "Masukkan jumlah. Anda bisa pakai . atau , sebagai pemisah ribuan.",
          style: TextStyle(fontSize: 12, color: Colors.grey[600])
        ),
        const SizedBox(height: 8),

        TextFormField(
          controller: _amountController,
          decoration: _inputDecoration(
            'Jumlah (Mis: 1000000)', 
            Icons.attach_money,
            prefixText: "$_fromCurrency ", 
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[\d\.,]+')),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: _buildCurrencySelectorBox(isFrom: true)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: IconButton(
                icon: Icon(Icons.swap_horiz, color: Theme.of(context).primaryColor, size: 30),
                onPressed: _swapCurrencies,
                tooltip: 'Tukar Mata Uang',
              ),
            ),
            Expanded(child: _buildCurrencySelectorBox(isFrom: false)),
          ],
        ),
        const SizedBox(height: 16),
        
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hasil Konversi (ke $_toCurrency)",
                style: TextStyle(color: Colors.grey[700], fontSize: 12),
              ),
              const SizedBox(height: 4),
              if (_isConverting)
                const Center(child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ))
              else
                Text(
                  _convertedAmount,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCurrencySelectorBox({required bool isFrom}) {
    final currencyCode = isFrom ? _fromCurrency : _toCurrency;
    
    return OutlinedButton(
      onPressed: () => _showCurrencyPicker(isFrom),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: Colors.grey[300]!)
      ),
      child: Column(
        children: [
          Text(
            isFrom ? "Dari" : "Ke",
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
          ),
          const SizedBox(height: 4),
          Text(
            currencyCode,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon, {String? prefixText}) {
     return InputDecoration(
      labelText: label,
      prefixText: prefixText,
      prefixIcon: Icon(icon, color: Theme.of(context).primaryColor),
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: Theme.of(context).primaryColor),
      ),
    );
  }
  
  Widget _buildSectionHeader(String title, IconData icon) {
     return Row(
      children: [
        Icon(icon, color: Colors.grey[700]),
        const SizedBox(width: 8),
        Text( title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
      ],
    );
  }
}