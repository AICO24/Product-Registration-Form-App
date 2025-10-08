import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();

  String _selectedGender = 'Male';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final user = UserData.fromControllers(
        firstNameController: _firstNameController,
        lastNameController: _lastNameController,
        emailController: _emailController,
        gender: _selectedGender,
      );

      showDialog(
        context: context,
        builder: (context) => ResultDialog(
          title: "User Registered Successfully!",
          data: user.toMap(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FA),
      appBar: AppBar(
        title: const Text("User Registration"),
        backgroundColor: Colors.indigo,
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
                    "Enter User Information",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo),
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormField(
                    controller: _firstNameController,
                    label: "First Name",
                    validator: (v) =>
                    v!.isEmpty ? "Please enter first name" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: _lastNameController,
                    label: "Last Name",
                    validator: (v) =>
                    v!.isEmpty ? "Please enter last name" : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFormField(
                    controller: _emailController,
                    label: "Email Address",
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v!.isEmpty) return "Please enter email";
                      if (!v.contains('@')) return "Invalid email format";
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text("Gender",
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  RadioListTile<String>(
                    title: const Text("Male"),
                    value: "Male",
                    groupValue: _selectedGender,
                    onChanged: (val) => setState(() => _selectedGender = val!),
                  ),
                  RadioListTile<String>(
                    title: const Text("Female"),
                    value: "Female",
                    groupValue: _selectedGender,
                    onChanged: (val) => setState(() => _selectedGender = val!),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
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
