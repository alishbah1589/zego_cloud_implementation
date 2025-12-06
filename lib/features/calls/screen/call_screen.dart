import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class CallScreen extends StatelessWidget {
  final String personName;

  const CallScreen({super.key, required this.personName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          "Call $personName",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // PERSON NAME TEXT
            Text(
              personName,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 40),

            // AUDIO & VIDEO BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // AUDIO CALL BUTTON
                _callButton(
                  icon: Icons.call,
                  label: "Audio Call",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ZegoUIKitPrebuiltCall(
                          appID: 657066025,
                          appSign:
                              "36bcd473ea7cde6b22fd232e79031714380edde4c0aca2ebad14ca574e0526d5",
                          userID: "test_user_1",
                          userName: "Tester 1",
                          callID: personName,
                          config:
                              ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall(),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(width: 20),

                // VIDEO CALL BUTTON
                _callButton(
                  icon: Icons.videocam,
                  label: "Video Call",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ZegoUIKitPrebuiltCall(
                          appID: 657066025,
                          appSign:
                              "36bcd473ea7cde6b22fd232e79031714380edde4c0aca2ebad14ca574e0526d5",
                          userID: "test_user_1",
                          userName: "Tester 1",
                          callID: personName,
                          config:
                              ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// REUSABLE CALL BUTTON WIDGET
  Widget _callButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // CIRCLE BUTTON
          Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(
              color: Colors.pink,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 32,
            ),
          ),

          const SizedBox(height: 8),

          // LABEL
          Text(
            label,
            style: const TextStyle(
              color: Colors.pink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
