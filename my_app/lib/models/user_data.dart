import 'package:flutter/material.dart';

class UserData {
  final String firstName;
  final String lastName;
  final String email;
  final String gender;

  UserData({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'First Name': firstName,
      'Last Name': lastName,
      'Email': email,
      'Gender': gender,
    };
  }

  factory UserData.fromControllers({
    required TextEditingController firstNameController,
    required TextEditingController lastNameController,
    required TextEditingController emailController,
    required String gender,
  }) {
    return UserData(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      email: emailController.text,
      gender: gender,
    );
  }
}
