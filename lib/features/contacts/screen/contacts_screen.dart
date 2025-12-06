import 'package:flutter/material.dart';
import 'package:flutter_chatter_hub/features/contacts/model/contacts_model.dart';
import 'package:flutter_chatter_hub/features/contacts/widget/contact_tile.dart';
import '../../calls/screen/call_screen.dart';

class ContactsScreen extends StatelessWidget {
  ContactsScreen({super.key});
  final contacts = [
    ContactModel(name: 'Ayesha'),
    ContactModel(name: 'Fatima'),
    ContactModel(name: 'Zara'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts'), backgroundColor: Colors.pink),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (ctx, i) {
          return ContactTile(
            contact: contacts[i],
            onTap: () {
              // Go to CallScreen with selected contact name
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CallScreen(personName: contacts[i].name)),
              );
            },
          );
        },
      ),
    );
  }
}
