import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/common_widgets/custom_text_field.dart';

/// Add Property Screen
class AddPropertyScreen extends ConsumerStatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  ConsumerState<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends ConsumerState<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _areaController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  String? _selectedCategory;
  String? _selectedCity;
  String? _selectedBHK;
  bool _isFeatured = false;

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _areaController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Add New Property'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.add_business,
                      color: AppColors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Add Property',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                        Text(
                          'Fill in the details below',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.white.withValues(alpha: 0.9),
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Basic Info Section
            _buildSectionHeader('Basic Information'),
            const SizedBox(height: 16),
            
            CustomTextField(
              label: 'Property Title',
              hint: 'e.g., Modern 3 BHK Apartment',
              controller: _titleController,
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: AppConstants.propertyCategories.map((cat) {
                      return DropdownMenuItem(value: cat, child: Text(cat));
                    }).toList(),
                    onChanged: (value) {
                      setState(() => _selectedCategory = value);
                    },
                    validator: (value) => value == null ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedCity,
                    decoration: const InputDecoration(
                      labelText: 'City',
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    items: AppConstants.cities.map((city) {
                      return DropdownMenuItem(value: city, child: Text(city));
                    }).toList(),
                    onChanged: (value) {
                      setState(() => _selectedCity = value);
                    },
                    validator: (value) => value == null ? 'Required' : null,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            CustomTextField(
              label: 'Location/Area',
              hint: 'e.g., Andheri West',
              controller: _locationController,
              prefixIcon: const Icon(Icons.location_on),
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Required' : null,
            ),
            
            const SizedBox(height: 24),
            
            // Property Details Section
            _buildSectionHeader('Property Details'),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    label: 'Price (₹)',
                    hint: '68,00,000',
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.currency_rupee),
                    validator: (value) =>
                        value?.isEmpty ?? true ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomTextField(
                    label: 'Area (sq.ft)',
                    hint: '1650',
                    controller: _areaController,
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.square_foot),
                    validator: (value) =>
                        value?.isEmpty ?? true ? 'Required' : null,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            DropdownButtonFormField<String>(
              value: _selectedBHK,
              decoration: const InputDecoration(
                labelText: 'BHK',
                prefixIcon: Icon(Icons.bed),
              ),
              items: AppConstants.bhkOptions.map((bhk) {
                return DropdownMenuItem(value: bhk, child: Text(bhk));
              }).toList(),
              onChanged: (value) {
                setState(() => _selectedBHK = value);
              },
            ),
            
            const SizedBox(height: 24),
            
            // Description Section
            _buildSectionHeader('Description'),
            const SizedBox(height: 16),
            
            CustomTextField(
              label: 'Property Description',
              hint: 'Describe the property features, amenities, etc.',
              controller: _descriptionController,
              maxLines: 5,
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Required' : null,
            ),
            
            const SizedBox(height: 24),
            
            // Featured Toggle
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.grey300),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.star,
                    color: _isFeatured ? AppColors.accent : AppColors.grey600,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mark as Featured',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        Text(
                          'Property will appear in featured section',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.textTertiary,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isFeatured,
                    onChanged: (value) {
                      setState(() => _isFeatured = value);
                    },
                    activeColor: AppColors.accent,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Property added successfully!'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                    // Clear form
                    _formKey.currentState!.reset();
                    _titleController.clear();
                    _priceController.clear();
                    _areaController.clear();
                    _locationController.clear();
                    _descriptionController.clear();
                    setState(() {
                      _selectedCategory = null;
                      _selectedCity = null;
                      _selectedBHK = null;
                      _isFeatured = false;
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: Text(
                  'Add Property',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}
