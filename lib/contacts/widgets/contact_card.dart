import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../contact_controller.dart';
import '../contact_model.dart';

class ContactCard extends StatelessWidget {
  final ContactModel contact;
  const ContactCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    final isAsset = contact.imagePath.startsWith('assets/');
    final imageWidget = isAsset
        ? Image.asset(contact.imagePath, height: 150, width: double.infinity, fit: BoxFit.cover)
        : Image.file(File(contact.imagePath), height: 150, width: double.infinity, fit: BoxFit.cover);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: imageWidget,
          ),
          ListTile(
            title: Text(contact.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(contact.email),
                Text(contact.phone),
              ],
            ),
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete, color: Colors.white),
            label: const Text("Delete"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              context.read<ContactController>().deleteContact(contact);
            },
          ),
        ],
      ),
    );
  }
}
