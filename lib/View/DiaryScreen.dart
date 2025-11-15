import 'package:flutter/material.dart';
import '../const/AppColors.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({Key? key}) : super(key: key);

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  // Filter state
  String _selectedFilter = 'All';
  Set<String> _selectedDataTypes = {};

  // Sample diary data with detailed information
  final List<DiaryEntry> _allDiaryEntries = [
    DiaryEntry(
      id: '1',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      glucoseData: GlucoseData(value: 5.8, unit: 'mmol/L'),
      bpData: BPData(systolic: 120, diastolic: 80, pulse: 72),
      dietData: DietData(description: 'Breakfast: Oatmeal with fruits and nuts'),
      medicationData: MedicationData(name: 'Metformin 500mg'),
      notes: 'Feeling energetic today',
    ),
    DiaryEntry(
      id: '2',
      date: DateTime.now().subtract(const Duration(days: 1)),
      glucoseData: GlucoseData(value: 110, unit: 'mg/dL'),
      weightData: WeightData(weight: 75.5, unit: 'kg', bodyFat: 18.5),
      dietData: DietData(description: 'Lunch: Grilled chicken salad'),
      medicationData: MedicationData(name: 'Vitamin D3'),
      exerciseData: ExerciseData(steps: 8500, time: 45),
    ),
    DiaryEntry(
      id: '3',
      date: DateTime.now().subtract(const Duration(days: 2)),
      glucoseData: GlucoseData(value: 6.2, unit: 'mmol/L'),
      bpData: BPData(systolic: 118, diastolic: 78, pulse: 68),
      dietData: DietData(description: 'Dinner: Salmon with vegetables'),
      exerciseData: ExerciseData(steps: 12000, time: 60),
      notes: 'Great workout session!',
    ),
    DiaryEntry(
      id: '4',
      date: DateTime.now().subtract(const Duration(days: 3)),
      glucoseData: GlucoseData(value: 5.5, unit: 'mmol/L'),
      bpData: BPData(systolic: 122, diastolic: 82, pulse: 75),
      weightData: WeightData(weight: 76.0, unit: 'kg'),
      medicationData: MedicationData(name: 'Aspirin 81mg'),
    ),
    DiaryEntry(
      id: '5',
      date: DateTime.now().subtract(const Duration(days: 5)),
      bpData: BPData(systolic: 115, diastolic: 75, pulse: 70),
      weightData: WeightData(weight: 165, unit: 'lb', bodyFat: 19.2),
      dietData: DietData(description: 'Healthy snacks throughout the day'),
      medicationData: MedicationData(name: 'Omega-3 Fish Oil'),
      exerciseData: ExerciseData(steps: 10000, time: 30),
      notes: 'Maintained healthy eating habits',
    ),
  ];

  List<DiaryEntry> get _filteredDiaryEntries {
    List<DiaryEntry> filtered = List.from(_allDiaryEntries);

    // Apply time filter
    final now = DateTime.now();
    switch (_selectedFilter) {
      case 'Today':
        filtered = filtered.where((entry) {
          final today = DateTime(now.year, now.month, now.day);
          final entryDate = DateTime(entry.date.year, entry.date.month, entry.date.day);
          return entryDate == today;
        }).toList();
        break;
      case 'This Week':
        final weekAgo = now.subtract(const Duration(days: 7));
        filtered = filtered.where((entry) => entry.date.isAfter(weekAgo)).toList();
        break;
      case 'This Month':
        filtered = filtered.where((entry) {
          return entry.date.year == now.year && entry.date.month == now.month;
        }).toList();
        break;
    }

    // Apply data type filter
    if (_selectedDataTypes.isNotEmpty) {
      filtered = filtered.where((entry) {
        if (_selectedDataTypes.contains('Glucose') && entry.glucoseData != null) return true;
        if (_selectedDataTypes.contains('BP') && entry.bpData != null) return true;
        if (_selectedDataTypes.contains('Weight') && entry.weightData != null) return true;
        if (_selectedDataTypes.contains('Diet') && entry.dietData != null) return true;
        if (_selectedDataTypes.contains('Medication') && entry.medicationData != null) return true;
        if (_selectedDataTypes.contains('Exercise') && entry.exerciseData != null) return true;
        if (_selectedDataTypes.contains('Notes') && entry.notes != null) return true;
        return false;
      }).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryNavy,
        title: const Text(
          'Health Diary',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded, color: AppColors.white),
            onPressed: _showFilterBottomSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          // Active Filters Display
          if (_selectedFilter != 'All' || _selectedDataTypes.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Active Filters:',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.mediumGrey,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _selectedFilter = 'All';
                            _selectedDataTypes.clear();
                          });
                        },
                        child: const Text(
                          'Clear All',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.primaryNavy,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (_selectedFilter != 'All')
                        _buildActiveFilterChip(_selectedFilter, () {
                          setState(() => _selectedFilter = 'All');
                        }),
                      ..._selectedDataTypes.map((type) => _buildActiveFilterChip(type, () {
                        setState(() => _selectedDataTypes.remove(type));
                      })),
                    ],
                  ),
                ],
              ),
            ),

          // Diary List
          Expanded(
            child: _filteredDiaryEntries.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _filteredDiaryEntries.length,
              itemBuilder: (context, index) {
                return _buildDiaryCard(_filteredDiaryEntries[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveFilterChip(String label, VoidCallback onRemove) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryNavy.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(
              Icons.close,
              size: 16,
              color: AppColors.primaryNavy,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle bar
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.mediumGrey.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Title
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Icon(Icons.filter_list_rounded, color: AppColors.primaryNavy),
                        SizedBox(width: 12),
                        Text(
                          'Filter Diary Entries',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Time Period Filter
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Time Period',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkGrey,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: ['All', 'Today', 'This Week', 'This Month'].map((filter) {
                            final isSelected = _selectedFilter == filter;
                            return GestureDetector(
                              onTap: () {
                                setModalState(() => _selectedFilter = filter);
                                setState(() => _selectedFilter = filter);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primaryNavy : AppColors.lightGrey,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  filter,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? AppColors.white : AppColors.darkGrey,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Data Type Filter
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Data Types',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkGrey,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildDataTypeChip('Glucose', Icons.water_drop_rounded, AppColors.success, setModalState),
                            _buildDataTypeChip('BP', Icons.favorite_rounded, AppColors.error, setModalState),
                            _buildDataTypeChip('Weight', Icons.scale_rounded, const Color(0xFF06B6D4), setModalState),
                            _buildDataTypeChip('Diet', Icons.restaurant_rounded, AppColors.warning, setModalState),
                            _buildDataTypeChip('Medication', Icons.medication_rounded, const Color(0xFF8B5CF6), setModalState),
                            _buildDataTypeChip('Exercise', Icons.fitness_center_rounded, AppColors.primarySkyBlue, setModalState),
                            _buildDataTypeChip('Notes', Icons.notes_rounded, AppColors.darkGrey, setModalState),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Apply Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryNavy,
                          foregroundColor: AppColors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Apply Filters',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDataTypeChip(String label, IconData icon, Color color, StateSetter setModalState) {
    final isSelected = _selectedDataTypes.contains(label);

    return GestureDetector(
      onTap: () {
        setModalState(() {
          if (isSelected) {
            _selectedDataTypes.remove(label);
          } else {
            _selectedDataTypes.add(label);
          }
        });
        setState(() {
          if (isSelected) {
            _selectedDataTypes.remove(label);
          } else {
            _selectedDataTypes.add(label);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? color : AppColors.mediumGrey, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? color : AppColors.darkGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.book_outlined,
              size: 64,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'No Diary Entries',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.darkGrey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Start logging your health data',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.mediumGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiaryCard(DiaryEntry entry) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkGrey.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _navigateToDiaryDetails(entry),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date & Time Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryNavy.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.calendar_today_rounded,
                        color: AppColors.primaryNavy,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _formatDate(entry.date),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.darkGrey,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _formatTime(entry.date),
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.mediumGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.mediumGrey,
                      size: 24,
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                const Divider(height: 1, color: AppColors.lightGrey),
                const SizedBox(height: 16),

                // Data Details
                _buildEntryDetails(entry),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEntryDetails(DiaryEntry entry) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Glucose
        if (entry.glucoseData != null) ...[
          _buildDetailRow(
            'Glucose',
            '${entry.glucoseData!.value} ${entry.glucoseData!.unit}',
            Icons.water_drop_rounded,
            AppColors.success,
          ),
          const SizedBox(height: 12),
        ],

        // Blood Pressure
        if (entry.bpData != null) ...[
          _buildDetailRow(
            'Blood Pressure',
            '${entry.bpData!.systolic}/${entry.bpData!.diastolic} mmHg | Pulse: ${entry.bpData!.pulse} bpm',
            Icons.favorite_rounded,
            AppColors.error,
          ),
          const SizedBox(height: 12),
        ],

        // Weight
        if (entry.weightData != null) ...[
          _buildDetailRow(
            'Weight',
            '${entry.weightData!.weight} ${entry.weightData!.unit}${entry.weightData!.bodyFat != null ? " | Body Fat: ${entry.weightData!.bodyFat}%" : ""}',
            Icons.scale_rounded,
            const Color(0xFF06B6D4),
          ),
          const SizedBox(height: 12),
        ],

        // Diet
        if (entry.dietData != null) ...[
          _buildDetailRow(
            'Diet',
            entry.dietData!.description,
            Icons.restaurant_rounded,
            AppColors.warning,
            isMultiline: true,
          ),
          const SizedBox(height: 12),
        ],

        // Medication
        if (entry.medicationData != null) ...[
          _buildDetailRow(
            'Medication',
            entry.medicationData!.name,
            Icons.medication_rounded,
            const Color(0xFF8B5CF6),
          ),
          const SizedBox(height: 12),
        ],

        // Exercise
        if (entry.exerciseData != null) ...[
          _buildDetailRow(
            'Exercise',
            '${entry.exerciseData!.steps} steps | ${entry.exerciseData!.time} min',
            Icons.fitness_center_rounded,
            AppColors.primarySkyBlue,
          ),
          const SizedBox(height: 12),
        ],

        // Notes
        if (entry.notes != null) ...[
          _buildDetailRow(
            'Notes',
            entry.notes!,
            Icons.notes_rounded,
            AppColors.darkGrey,
            isMultiline: true,
          ),
        ],
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon, Color color, {bool isMultiline = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: isMultiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: color,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final entryDate = DateTime(date.year, date.month, date.day);

    if (entryDate == today) {
      return 'Today';
    } else if (entryDate == yesterday) {
      return 'Yesterday';
    } else {
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    }
  }

  String _formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  void _navigateToDiaryDetails(DiaryEntry entry) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening diary entry from ${_formatDate(entry.date)}'),
        backgroundColor: AppColors.primaryNavy,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

// Data Models
class DiaryEntry {
  final String id;
  final DateTime date;
  final GlucoseData? glucoseData;
  final BPData? bpData;
  final WeightData? weightData;
  final DietData? dietData;
  final MedicationData? medicationData;
  final ExerciseData? exerciseData;
  final String? notes;

  DiaryEntry({
    required this.id,
    required this.date,
    this.glucoseData,
    this.bpData,
    this.weightData,
    this.dietData,
    this.medicationData,
    this.exerciseData,
    this.notes,
  });
}

class GlucoseData {
  final double value;
  final String unit;

  GlucoseData({required this.value, required this.unit});
}

class BPData {
  final int systolic;
  final int diastolic;
  final int pulse;

  BPData({required this.systolic, required this.diastolic, required this.pulse});
}

class WeightData {
  final double weight;
  final String unit;
  final double? bodyFat;

  WeightData({required this.weight, required this.unit, this.bodyFat});
}

class DietData {
  final String description;

  DietData({required this.description});
}

class MedicationData {
  final String name;

  MedicationData({required this.name});
}

class ExerciseData {
  final int steps;
  final int time;

  ExerciseData({required this.steps, required this.time});
}