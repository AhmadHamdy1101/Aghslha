import 'package:a8slha/core/utils/colors.dart';
import 'package:a8slha/core/utils/fonts.dart';
import 'package:a8slha/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class AddVehiclePage extends StatefulWidget {
  const AddVehiclePage({Key? key}) : super(key: key);

  @override
  State<AddVehiclePage> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehiclePage> {
  int _selectedVehicleType = 0;
  String _selectedBrand = 'Toyota';
  final TextEditingController _modelController = TextEditingController(text: 'Corolla');
  final TextEditingController _yearController = TextEditingController(text: '2023');
  final TextEditingController _colorController = TextEditingController(text: 'Silver Metallic');
  final TextEditingController _plateController = TextEditingController(text: 'س ط م 482');

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.lightBlueBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.darkText),
                    onPressed: () => Navigator.pop(context),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                  Text(
                    'Add a New Vehicle',
                    style: AppFonts.titleLarge.copyWith(fontSize: 18),
                  ),
                  const SizedBox(width: 24),
                ],
              ),
            ),

            // Form Body
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(size.width * 0.06),
                children: [
                  // Vehicle Type Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.grayBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Vehicle Type',
                          style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _vehicleTypeOption(0, 'Sedan', Icons.directions_car),
                            const SizedBox(width: 8),
                            _vehicleTypeOption(1, 'SUV / 4×4', Icons.airport_shuttle),
                            const SizedBox(width: 8),
                            _vehicleTypeOption(2, 'Hatchback', Icons.car_repair),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Details Container
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.grayBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Brand PopupMenuButton
                        Text(
                          'Brand',
                          style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        PopupMenuButton<String>(
                          initialValue: _selectedBrand,
                          onSelected: (String val) {
                            setState(() {
                              _selectedBrand = val;
                            });
                          },
                          itemBuilder: (BuildContext context) {
                            return <String>['Toyota', 'Kia', 'Hyundai', 'BMW', 'Mercedes', 'Chevrolet']
                                .map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value, style: AppFonts.bodyMedium),
                              );
                            }).toList();
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceWhite,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.grayBorder),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(_selectedBrand, style: AppFonts.bodyMedium),
                                const Icon(Icons.keyboard_arrow_down, color: AppColors.darkText),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Model & Year Row
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Model',
                                    style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  TextField(
                                    controller: _modelController,
                                    style: AppFonts.bodyMedium,
                                    decoration: _inputDecoration(),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Year',
                                    style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  TextField(
                                    controller: _yearController,
                                    style: AppFonts.bodyMedium,
                                    decoration: _inputDecoration(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Color
                        Text(
                          'Color',
                          style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _colorController,
                          style: AppFonts.bodyMedium,
                          decoration: _inputDecoration(),
                        ),
                        const SizedBox(height: 16),

                        // License Plate
                        Text(
                          'License Plate (Optional)',
                          style: AppFonts.captionSemiBold.copyWith(color: AppColors.darkText, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _plateController,
                          style: AppFonts.bodyMedium,
                          decoration: _inputDecoration(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Save Button
            Padding(
              padding: EdgeInsets.all(size.width * 0.06),
              child: PrimaryButton(
                text: 'Save Vehicle',
                width: double.infinity,
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _vehicleTypeOption(int index, String label, IconData icon) {
    final isSelected = _selectedVehicleType == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedVehicleType = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primaryBlue : AppColors.grayBorder,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? AppColors.primaryBlue : AppColors.darkText, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                style: AppFonts.captionSemiBold.copyWith(
                  color: isSelected ? AppColors.primaryBlue : AppColors.darkText,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 11,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.surfaceWhite,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.grayBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
      ),
    );
  }
}
