import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../data/models/city.dart';
import '../../../data/models/listing.dart';
import '../../../features/common/widgets/gidash_form_fields.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _areaController = TextEditingController();
  final _priceController = TextEditingController();

  final Map<String, List<String>> _categoryMap = const {
    'إلكترونيات': ['هواتف', 'حاسوب', 'ملحقات'],
    'أثاث': ['مكاتب', 'أرائك', 'غرف نوم'],
    'سيارات': ['قطع غيار', 'إكسسوارات'],
    'رياضة': ['دراجات', 'أجهزة رياضية'],
  };

  String? _selectedCategory;
  String? _selectedSubcategory;
  City? _selectedCity;
  bool _negotiable = false;
  ListingCondition _condition = ListingCondition.used;
  SellerContactPreference _contactPreference = SellerContactPreference.whatsappOnly;

  final List<String> _mockImages = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _areaController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _addMockImage() {
    setState(() {
      _mockImages.add('mock_img_${_mockImages.length + 1}');
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final scope = GidashScope.of(context);
    final userId = scope.auth.currentUser?.id;
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى تسجيل الدخول أولاً')),
      );
      return;
    }

    scope.listings.createListing(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _selectedCategory!,
      subcategory: _selectedSubcategory!,
      city: _selectedCity!,
      area: _areaController.text.trim().isEmpty ? null : _areaController.text.trim(),
      sellerId: userId,
      price: double.parse(_priceController.text.trim()),
      negotiable: _negotiable,
      condition: _condition,
      contactPreference: _contactPreference,
      imagePlaceholders: _mockImages,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نشر الإعلان محلياً بنجاح')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final subcategories = _selectedCategory == null
        ? const <String>[]
        : _categoryMap[_selectedCategory] ?? const <String>[];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إنشاء إعلان')),
        appBar: AppBar(title: const Text('إنشاء إعلان جديد')),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('أضف إعلانك بطريقة بسيطة وواضحة', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 14),
              GidashTextFormField(
                label: 'العنوان',
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.trim().length < 4) {
                    return 'العنوان مطلوب (4 أحرف على الأقل)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              GidashTextFormField(
                label: 'الوصف',
                controller: _descriptionController,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().length < 10) {
                    return 'الوصف مطلوب (10 أحرف على الأقل)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              GidashDropdownField<String>(
                label: 'التصنيف',
                value: _selectedCategory,
                items: _categoryMap.keys.toList(),
                itemLabelBuilder: (value) => value,
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                    _selectedSubcategory = null;
                  });
                },
              ),
              const SizedBox(height: 12),
              GidashDropdownField<String>(
                label: 'التصنيف الفرعي',
                value: _selectedSubcategory,
                items: subcategories,
                itemLabelBuilder: (value) => value,
                onChanged: (value) => setState(() => _selectedSubcategory = value),
              ),
              const SizedBox(height: 12),
              GidashDropdownField<City>(
                label: 'المدينة',
                value: _selectedCity,
                items: City.values,
                itemLabelBuilder: (value) => value.arabicName,
                onChanged: (value) => setState(() => _selectedCity = value),
              ),
              const SizedBox(height: 12),
              GidashTextFormField(
                label: 'المنطقة / الحي (اختياري)',
                controller: _areaController,
              ),
              const SizedBox(height: 12),
              GidashTextFormField(
                label: 'السعر',
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  final parsed = double.tryParse(value?.trim() ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'يرجى إدخال سعر صحيح';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                value: _negotiable,
                title: const Text('السعر قابل للتفاوض'),
                onChanged: (value) => setState(() => _negotiable = value),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<ListingCondition>(
                value: _condition,
                decoration: const InputDecoration(labelText: 'الحالة'),
                items: ListingCondition.values
                    .map(
                      (condition) => DropdownMenuItem(
                        value: condition,
                        child: Text(condition.arabicName),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _condition = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<SellerContactPreference>(
                value: _contactPreference,
                decoration: const InputDecoration(labelText: 'تفضيل التواصل'),
                items: SellerContactPreference.values
                    .map(
                      (pref) => DropdownMenuItem(
                        value: pref,
                        child: Text(pref.arabicName),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _contactPreference = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              const Text('الصور (محاكاة محلية)', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('الصور (محاكاة محلية)', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._mockImages.map(
                    (image) => Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey.shade300,
                      width: 86,
                      height: 86,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(image, textAlign: TextAlign.center),
                    ),
                  ),
                  GestureDetector(
                    onTap: _addMockImage,
                    child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey.shade200,
                      width: 86,
                      height: 86,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.add_a_photo_outlined),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _submit,
                child: const Text('نشر الإعلان'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
