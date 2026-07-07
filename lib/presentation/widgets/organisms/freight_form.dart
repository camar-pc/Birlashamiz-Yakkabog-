import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/regions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/image_helper.dart';
import '../../../domain/entities/freight_entity.dart';
import '../atoms/ag_button.dart';
import '../atoms/ag_text_field.dart';
import '../molecules/region_dropdown.dart';

/// Yuk tashish formasi — Yuk bor va Mashina bor rejimlari uchun
class FreightForm extends StatefulWidget {
  final FreightMode mode;
  final void Function(FreightEntity freight, FreightMode mode) onSubmit;
  final bool isLoading;

  const FreightForm({
    super.key,
    required this.mode,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  State<FreightForm> createState() => _FreightFormState();
}

class _FreightFormState extends State<FreightForm> {
  final _formKey = GlobalKey<FormState>();
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  final _descController = TextEditingController();
  final _phoneController = TextEditingController();
  final _priceController = TextEditingController();

  YakkabogRegion _fromRegion = YakkabogRegion.markaz;
  YakkabogRegion _toRegion = YakkabogRegion.markaz;
  VehicleType _selectedVehicle = VehicleType.porter;
  TonnageCategory _selectedTonnage = TonnageCategory.ixcham;
  bool _isPriceNegotiable = true;
  List<File> _selectedImages = [];

  final List<VehicleType> _vehicleTypes = [
    VehicleType.labo,
    VehicleType.porter,
    VehicleType.kamaz,
    VehicleType.yengilMoshina,
    VehicleType.bortli,
  ];

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _descController.dispose();
    _phoneController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    final images = await ImageHelper.pickMultipleFromGallery();
    if (images.isNotEmpty) {
      setState(() => _selectedImages = images);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final entity = FreightEntity(
      id: '',
      mode: widget.mode,
      title: widget.mode == FreightMode.yukBor
          ? 'Yuk: ${_fromController.text} → ${_toController.text}'
          : 'Mashina: ${_fromController.text} → ${_toController.text}',
      description: _descController.text,
      fromLocation: _fromController.text,
      toLocation: _toController.text,
      fromRegion: _fromRegion,
      toRegion: _toRegion,
      vehicleType: _selectedVehicle,
      tonnageCategory: _selectedTonnage,
      isPriceNegotiable: _isPriceNegotiable,
      price: _isPriceNegotiable
          ? null
          : double.tryParse(_priceController.text),
      contactPhone: _phoneController.text,
      createdAt: DateTime.now(),
    );
    widget.onSubmit(entity, widget.mode);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Qayerdan → Qayerga
            AgTextField(
              label: AppStrings.qayerdan,
              hint: 'Masalan: Yakkabog\' markaz',
              controller: _fromController,
              prefixIcon: Icons.radio_button_checked,
              validator: (v) =>
                  v?.isEmpty == true ? AppStrings.maydonToldir : null,
            ).animate().fadeIn(duration: 300.ms, delay: 0.ms),
            const SizedBox(height: 12),

            _sectionLabel(context, 'Qayerdan hududi'),
            const SizedBox(height: 6),
            RegionDropdown(
              selectedRegion: _fromRegion,
              onChanged: (r) => setState(() => _fromRegion = r),
              showAll: false,
            ),
            const SizedBox(height: 16),

            AgTextField(
              label: AppStrings.qayerga,
              hint: 'Masalan: Samarqand',
              controller: _toController,
              prefixIcon: Icons.location_on_rounded,
              validator: (v) =>
                  v?.isEmpty == true ? AppStrings.maydonToldir : null,
            ).animate().fadeIn(duration: 300.ms, delay: 60.ms),
            const SizedBox(height: 16),

            // Mashina turi tanlash
            _sectionLabel(context, AppStrings.mashinaTuri),
            const SizedBox(height: 8),
            _buildVehicleTypeSelector(primary, border, textColor),
            const SizedBox(height: 16),

            // Tonnaj tanlash
            _sectionLabel(context, AppStrings.tonnaj),
            const SizedBox(height: 8),
            _buildTonnageSelector(primary, border, textColor),
            const SizedBox(height: 16),

            // Tavsif
            AgTextField(
              label: 'Qo\'shimcha ma\'lumot',
              hint: 'Yuk haqida batafsil...',
              controller: _descController,
              maxLines: 3,
              textInputAction: TextInputAction.newline,
            ).animate().fadeIn(duration: 300.ms, delay: 120.ms),
            const SizedBox(height: 16),

            // Telefon
            AgTextField(
              label: AppStrings.telefon,
              hint: '+998 90 123 45 67',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              prefixIcon: Icons.phone_outlined,
              validator: (v) {
                if (v?.isEmpty == true) return AppStrings.maydonToldir;
                if (v!.length < 9) return AppStrings.telefonXato;
                return null;
              },
            ).animate().fadeIn(duration: 300.ms, delay: 150.ms),
            const SizedBox(height: 16),

            // Narx bo'limi
            Row(
              children: [
                _sectionLabel(context, 'Narx'),
                const Spacer(),
                Row(
                  children: [
                    Text(
                      AppStrings.narxKelishamiz,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Switch(
                      value: _isPriceNegotiable,
                      activeColor: primary,
                      onChanged: (v) =>
                          setState(() => _isPriceNegotiable = v),
                    ),
                  ],
                ),
              ],
            ),
            if (!_isPriceNegotiable) ...[
              const SizedBox(height: 8),
              AgTextField(
                label: 'Narx (so\'mda)',
                hint: '50 000',
                controller: _priceController,
                keyboardType: TextInputType.number,
                prefixIcon: Icons.payments_outlined,
                validator: (v) =>
                    v?.isEmpty == true ? AppStrings.maydonToldir : null,
              ),
            ],
            const SizedBox(height: 24),

            // Yuborish tugmasi
            AgButton(
              label: widget.mode == FreightMode.yukBor
                  ? AppStrings.yukElonBerish
                  : AppStrings.mashinaElonBerish,
              onPressed: _submit,
              isLoading: widget.isLoading,
              icon: widget.mode == FreightMode.yukBor
                  ? Icons.inventory_2_rounded
                  : Icons.local_shipping_rounded,
              width: double.infinity,
            ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(BuildContext context, String label) {
    return Text(
      label,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkTextSecondary
            : AppColors.lightTextSecondary,
      ),
    );
  }

  Widget _buildVehicleTypeSelector(
    Color primary,
    Color border,
    Color textColor,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _vehicleTypes.map((type) {
        final isSelected = type == _selectedVehicle;
        return GestureDetector(
          onTap: () => setState(() => _selectedVehicle = type),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? primary.withOpacity(0.12) : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? primary : border,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Text(
              type.displayName,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? primary : textColor,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTonnageSelector(
    Color primary,
    Color border,
    Color textColor,
  ) {
    return Column(
      children: TonnageCategory.values.map((category) {
        final isSelected = category == _selectedTonnage;
        return GestureDetector(
          onTap: () => setState(() => _selectedTonnage = category),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color:
                  isSelected ? primary.withOpacity(0.08) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? primary : border,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: isSelected ? primary : border,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  category.displayName,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? primary : textColor,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
