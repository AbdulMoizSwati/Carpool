import 'package:flutter/material.dart';
import 'package:myapp/DataBase/mongo.dart'; // ✅ MongoDB import

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final contactController = TextEditingController();
  final idCardController = TextEditingController();
  final carTypeController = TextEditingController();
  final carNumberController = TextEditingController();
  final licenseController = TextEditingController();

  String gender = "Male";
  String role = "Passenger";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text(
          "Carpool Registration",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        elevation: 4,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(25),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      "Create Your Account",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Full Name
                  _buildTextField(
                    controller: nameController,
                    label: "Full Name",
                    icon: Icons.person,
                  ),
                  const SizedBox(height: 15),

                  // Age
                  _buildTextField(
                    controller: ageController,
                    label: "Age",
                    icon: Icons.calendar_today,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 15),

                  // Gender
                  const Text("Gender",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Row(
                    children: [
                      Radio<String>(
                        value: "Male",
                        groupValue: gender,
                        onChanged: (val) => setState(() => gender = val!),
                        activeColor: Colors.blueAccent,
                      ),
                      const Text("Male"),
                      Radio<String>(
                        value: "Female",
                        groupValue: gender,
                        onChanged: (val) => setState(() => gender = val!),
                        activeColor: Colors.blueAccent,
                      ),
                      const Text("Female"),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // Contact Number
                  _buildTextField(
                    controller: contactController,
                    label: "Contact Number",
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 15),

                  // ID Card Number
                  _buildTextField(
                    controller: idCardController,
                    label: "ID Card Number",
                    icon: Icons.credit_card,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),

                  // Role Selection
                  const Text("Select Role",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Row(
                    children: [
                      Radio<String>(
                        value: "Passenger",
                        groupValue: role,
                        onChanged: (val) => setState(() => role = val!),
                        activeColor: Colors.blueAccent,
                      ),
                      const Text("Passenger"),
                      Radio<String>(
                        value: "Driver",
                        groupValue: role,
                        onChanged: (val) => setState(() => role = val!),
                        activeColor: Colors.blueAccent,
                      ),
                      const Text("Driver"),
                    ],
                  ),

                  // Conditional Driver Section
                  if (role == "Driver") ...[
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller: carTypeController,
                      label: "Car Type",
                      icon: Icons.directions_car,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller: carNumberController,
                      label: "Car Number",
                      icon: Icons.confirmation_number,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller: licenseController,
                      label: "License Number",
                      icon: Icons.badge,
                    ),
                  ],

                  const SizedBox(height: 25),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      // Inside your ElevatedButton onPressed
onPressed: () async {
  if (_formKey.currentState!.validate()) {
    Map<String, dynamic> userData = {
      "name": nameController.text,
      "age": int.parse(ageController.text),
      "gender": gender,
      "contact": contactController.text,
      "idCard": idCardController.text,
      "role": role,
      "createdAt": DateTime.now().toUtc().toIso8601String(),
    };

    if (role == "Driver") {
      userData["carDetails"] = {
        "carType": carTypeController.text,
        "carNumber": carNumberController.text,
        "licenseNumber": licenseController.text,
      };
    }

    try {
      await MongoDatabase.userCollection.insertOne(userData);

      // ✅ Popup dialog instead of SnackBar
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Success"),
          content: Text("Registered as $role successfully!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );

      _formKey.currentState!.reset(); // Clear form
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error saving data: $e"),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
},

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  // 🔹 Reusable Input Field Widget
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: (value) => value!.isEmpty ? "Please enter $label" : null,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.black87),
        filled: true,
        fillColor: Colors.blue[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
              const BorderSide(color: Colors.blueAccent, width: 1.5),
        ),
      ),
    );
  }
}
