import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../contact_controller.dart';
import '../widgets/contact_card.dart';
import '../widgets/empty_staste.dart';
import 'add_contact_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contactCtrl = context.watch<ContactController>();

    return Scaffold(
      backgroundColor: Color(0xFF29384D),
      appBar: AppBar(
        backgroundColor:Color(0xFF29384D) ,
        title: const Text("Route ",
          style: TextStyle(color: Colors.white),),
      ),
      body: contactCtrl.contacts.isEmpty
          ? const EmptyState()
          : Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.75),
          itemCount: contactCtrl.contacts.length,
          itemBuilder: (context, index) {
            return ContactCard(contact: contactCtrl.contacts[index]);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AddContactScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
