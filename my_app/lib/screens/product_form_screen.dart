import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';
import '../widgets/category_radio_group.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _serialController = TextEditingController();
  final _priceController = TextEditingController();
  String _selectedCategory = 'Electronics';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = ProductData.fromControllers(
        nameController: _nameController,
        serialController: _serialController,
        priceController: _priceController,
        category: _selectedCategory,
      );
      showDialog(
        context: context,
        builder: (context) => ResultDialog(
          title: "Product Registered Successfully!",
          data: product.toMap(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFE),
      appBar: AppBar(
        title: const Text("Product Registration"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(24),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: ListView(
                shrinkWrap: true,
                children: [
                  const Text(
                    "Enter Product Details",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange),
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormField(
                    controller: _nameController,
                    label: "Product Name",
                    validator: (v) =>
                    v!.isEmpty ? "Please enter product name" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: _serialController,
                    label: "Serial Number",
                    validator: (v) =>
                    v!.isEmpty ? "Please enter serial number" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: _priceController,
                    label: "Price",
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v!.isEmpty) return "Please enter price";
                      final price = double.tryParse(v);
                      if (price == null || price <= 0) {
                        return "Enter a valid price";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CategoryRadioGroup(
                    selectedCategory: _selectedCategory,
                    onChanged: (v) => setState(() => _selectedCategory = v!),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      "Submit",
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
