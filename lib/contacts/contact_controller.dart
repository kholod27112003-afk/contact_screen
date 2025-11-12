import 'dart:io';
import 'package:flutter/material.dart';
import 'contact_model.dart' show ContactModel;

class ContactController extends ChangeNotifier {
  final List<ContactModel> _contacts = [];
  List<ContactModel> get contacts => _contacts;

  void addContact(ContactModel contact) {
    _contacts.add(contact);
    notifyListeners();
  }

  void deleteContact(ContactModel contact) {
    _contacts.remove(contact);
    notifyListeners();
  }
}
