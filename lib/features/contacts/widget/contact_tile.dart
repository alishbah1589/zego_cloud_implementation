import 'package:flutter/material.dart';
import 'package:flutter_chatter_hub/features/contacts/model/contacts_model.dart';


class ContactTile extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback onTap;
  const ContactTile({super.key, required this.contact, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage: contact.profilePic.isNotEmpty ? NetworkImage(contact.profilePic) : null,
        child: contact.profilePic.isEmpty ? Text(contact.name[0].toUpperCase()) : null,
      ),
      title: Text(contact.name),
    );
  }
}
