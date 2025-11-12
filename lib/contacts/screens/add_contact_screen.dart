import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../contact_controller.dart';
import '../contact_model.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  String? selectedImage;

  final List<String> assetImages = [
    'assets/images/black back.png',
    'assets/images/forgot pass_logo.png',
    'assets/images/leo.png',

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add New Contact")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                "Choose an Avatar",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: assetImages.map((path) {
                  final isSelected = selectedImage == path;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedImage = path;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected ? Colors.blueAccent : Colors.transparent,
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(path),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              AppTextField(controller: nameCtrl, hint: "Enter User Name"),
              const SizedBox(height: 12),
              AppTextField(controller: emailCtrl, hint: "Enter User Email", type: TextInputType.emailAddress),
              const SizedBox(height: 12),
              AppTextField(controller: phoneCtrl, hint: "Enter User Phone", type: TextInputType.phone),
              const SizedBox(height: 20),
              AppButton(
                text: "Save User",
                onPressed: () {
                  if (selectedImage == null ||
                      nameCtrl.text.isEmpty ||
                      emailCtrl.text.isEmpty ||
                      phoneCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields")),
                    );
                    return;
                  }
                  context.read<ContactController>().addContact(
                    ContactModel(
                      name: nameCtrl.text,
                      email: emailCtrl.text,
                      phone: phoneCtrl.text,
                      imagePath: selectedImage!,
                    ),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
