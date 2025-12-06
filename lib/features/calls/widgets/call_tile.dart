import 'package:flutter/material.dart';
import 'package:flutter_chatter_hub/features/calls/model/call_model.dart';

class CallTile extends StatelessWidget {
  final CallModel call;

  const CallTile({super.key, required this.call});

  @override
  Widget build(BuildContext context) {
    final statusColor = call.isMissed
        ? const Color(0xFFBB345F)   // dark pink for missed
        : const Color(0xFF8E2F5C);  // soft pink for normal

    final arrowIcon = call.isIncoming ? Icons.call_received : Icons.call_made;

    return ListTile(
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: const Color(0xFFF48BB8),
        backgroundImage:
            call.profilePic.isNotEmpty ? NetworkImage(call.profilePic) : null,
        child: call.profilePic.isEmpty
            ? Text(
                call.name[0].toUpperCase(),
                style: const TextStyle(
                  color: Color(0xFFBB345F),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              )
            : null,
      ),

      title: Text(
        "${call.name}${call.count > 1 ? " (${call.count})" : ""}",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: call.isMissed
              ? const Color(0xFFBB345F)
              : const Color(0xFF8E2F5C),
        ),
      ),

      subtitle: Row(
        children: [
          Icon(arrowIcon, size: 16, color: statusColor),
          const SizedBox(width: 6),
          Text(
            call.time,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 13,
            ),
          ),
        ],
      ),

      trailing: const Icon(
        Icons.call,
        color: Color(0xFFBB345F),
        size: 26,
      ),
    );
  }
}
