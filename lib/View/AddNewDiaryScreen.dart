import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../const/AppColors.dart';



class AddNewDiaryScreen extends StatefulWidget {
  const AddNewDiaryScreen({Key? key}) : super(key: key);

  @override
  State<AddNewDiaryScreen> createState() => _AddNewDiaryScreenState();
}

class _AddNewDiaryScreenState extends State<AddNewDiaryScreen> {
  String? expandedCategory;

  // Controllers for inputs
  final TextEditingController glucoseController = TextEditingController();
  final TextEditingController systolicController = TextEditingController();
  final TextEditingController diastolicController = TextEditingController();
  final TextEditingController pulseController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController bodyFatController = TextEditingController();
  final TextEditingController dietController = TextEditingController();
  final TextEditingController medicationController = TextEditingController();
  final TextEditingController stepsController = TextEditingController();
  final TextEditingController exerciseTimeController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  // Unit toggles
  bool isGlucoseMmol = true; // true = mmol/L, false = mg/dL
  bool isWeightKg = true; // true = kg, false = lb

  @override
  void dispose() {
    glucoseController.dispose();
    systolicController.dispose();
    diastolicController.dispose();
    pulseController.dispose();
    weightController.dispose();
    bodyFatController.dispose();
    dietController.dispose();
    medicationController.dispose();
    stepsController.dispose();
    exerciseTimeController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void _saveEntry() {
    if (expandedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    Map<String, dynamic> entry = {
      'category': expandedCategory,
      'timestamp': DateTime.now(),
    };

    switch (expandedCategory) {
      case 'Glucose':
        entry['value'] = glucoseController.text;
        entry['unit'] = isGlucoseMmol ? 'mmol/L' : 'mg/dL';
        break;
      case 'Blood Pressure':
        entry['systolic'] = systolicController.text;
        entry['diastolic'] = diastolicController.text;
        entry['pulse'] = pulseController.text;
        break;
      case 'Weight':
        entry['weight'] = weightController.text;
        entry['unit'] = isWeightKg ? 'kg' : 'lb';
        entry['bodyFat'] = bodyFatController.text;
        break;
      case 'Diet':
        entry['description'] = dietController.text;
        break;
      case 'Medication':
        entry['name'] = medicationController.text;
        break;
      case 'Exercise':
        entry['steps'] = stepsController.text;
        entry['time'] = exerciseTimeController.text;
        break;
      case 'Notes':
        entry['note'] = notesController.text;
        break;
    }

    print('Saving entry: $entry');

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Entry saved successfully!'),
        backgroundColor: AppColors.primaryNavy,
        duration: Duration(seconds: 2),
      ),
    );

    // Clear the form and collapse
    _clearCurrentCategoryFields();
    setState(() {
      expandedCategory = null;
    });
  }

  void _clearCurrentCategoryFields() {
    switch (expandedCategory) {
      case 'Glucose':
        glucoseController.clear();
        break;
      case 'Blood Pressure':
        systolicController.clear();
        diastolicController.clear();
        pulseController.clear();
        break;
      case 'Weight':
        weightController.clear();
        bodyFatController.clear();
        break;
      case 'Diet':
        dietController.clear();
        break;
      case 'Medication':
        medicationController.clear();
        break;
      case 'Exercise':
        stepsController.clear();
        exerciseTimeController.clear();
        break;
      case 'Notes':
        notesController.clear();
        break;
    }
  }

  void _cancelEntry() {
    if (expandedCategory != null) {
      _clearCurrentCategoryFields();
      setState(() {
        expandedCategory = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text(
          'Add New Diary',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.primaryNavy,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                ),
                _buildExpandableCategory(
                  'Glucose',
                  Icons.bloodtype,
                  AppColors.pastelPeach,
                ),
                _buildExpandableCategory(
                  'Blood Pressure',
                  Icons.favorite,
                  AppColors.pastelMint,
                ),
                _buildExpandableCategory(
                  'Weight',
                  Icons.monitor_weight,
                  AppColors.pastelLavender,
                ),
                _buildExpandableCategory(
                  'Diet',
                  Icons.restaurant,
                  AppColors.softSkyBlue,
                ),
                _buildExpandableCategory(
                  'Medication',
                  Icons.medication,
                  AppColors.pastelPeach,
                ),
                _buildExpandableCategory(
                  'Exercise',
                  Icons.directions_run,
                  AppColors.pastelMint,
                ),
                _buildExpandableCategory(
                  'Notes',
                  Icons.note_alt,
                  AppColors.pastelLavender,
                ),
              ],
            ),
          ),
          _buildBottomButtons(),
        ],
      ),
    );
  }

  Widget _buildExpandableCategory(String name, IconData icon, Color color) {
    final isExpanded = expandedCategory == name;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: isExpanded ? 4 : 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                expandedCategory = isExpanded ? null : name;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: AppColors.primaryNavy, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGrey,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.mediumGrey,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: _buildCategoryInputs(name),
            ),
        ],
      ),
    );
  }

  Widget _buildCategoryInputs(String category) {
    switch (category) {
      case 'Glucose':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('Glucose Level'),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: glucoseController,
                    hint: 'Enter value',
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 12),
                _buildUnitToggle(
                  value: isGlucoseMmol,
                  label1: 'mmol/L',
                  label2: 'mg/dL',
                  onToggle: (val) => setState(() => isGlucoseMmol = val),
                ),
              ],
            ),
          ],
        );

      case 'Blood Pressure':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('Systolic'),
            _buildTextField(
              controller: systolicController,
              hint: 'e.g., 120',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            _buildLabel('Diastolic'),
            _buildTextField(
              controller: diastolicController,
              hint: 'e.g., 80',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            _buildLabel('Pulse Rate'),
            _buildTextField(
              controller: pulseController,
              hint: 'e.g., 72',
              keyboardType: TextInputType.number,
            ),
          ],
        );

      case 'Weight':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('Weight'),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: weightController,
                    hint: 'Enter weight',
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 12),
                _buildUnitToggle(
                  value: isWeightKg,
                  label1: 'kg',
                  label2: 'lb',
                  onToggle: (val) => setState(() => isWeightKg = val),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildLabel('Body Fat Percentage (optional)'),
            _buildTextField(
              controller: bodyFatController,
              hint: 'e.g., 18.5',
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
          ],
        );

      case 'Diet':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('What did you eat?'),
            _buildTextField(
              controller: dietController,
              hint: 'Describe your meal...',
              maxLines: 5,
            ),
          ],
        );

      case 'Medication':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('Name of Medicine'),
            _buildTextField(
              controller: medicationController,
              hint: 'Enter medication name',
            ),
          ],
        );

      case 'Exercise':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('Steps Count'),
            _buildTextField(
              controller: stepsController,
              hint: 'e.g., 8000',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            _buildLabel('Exercise Time (minutes)'),
            _buildTextField(
              controller: exerciseTimeController,
              hint: 'e.g., 30',
              keyboardType: TextInputType.number,
            ),
          ],
        );

      case 'Notes':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            _buildLabel('Notes'),
            _buildTextField(
              controller: notesController,
              hint: 'Enter your notes...',
              maxLines: 6,
            ),
          ],
        );

      default:
        return const SizedBox();
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.darkGrey,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.mediumGrey),
        filled: true,
        fillColor: AppColors.lightGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primarySkyBlue, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildUnitToggle({
    required bool value,
    required String label1,
    required String label2,
    required Function(bool) onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleButton(label1, value, () => onToggle(true)),
          _buildToggleButton(label2, !value, () => onToggle(false)),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryNavy : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.darkGrey,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _cancelEntry,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: AppColors.mediumGrey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkGrey,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _saveEntry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryNavy,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}