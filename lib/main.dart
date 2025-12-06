import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

import 'package:flutter_chatter_hub/screens/agree_continue_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chatter Hub',
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.pink,
      ),
      home: const AgreeContinueWrapper(),
    );
  }
}

class AgreeContinueWrapper extends StatefulWidget {
  const AgreeContinueWrapper({super.key});

  @override
  State<AgreeContinueWrapper> createState() => _AgreeContinueWrapperState();
}

class _AgreeContinueWrapperState extends State<AgreeContinueWrapper> {
  bool initialized = false;

  @override
  void initState() {
    super.initState();
    _initZegoCallInvitation();
  }

  Future<void> _initZegoCallInvitation() async {
    const String currentUserId = "user123";
    const String currentUserName = "ChatterUser";

    await ZegoUIKitPrebuiltCallInvitationService().init(
      appID: 657066025,
      appSign: "36bcd473ea7cde6b22fd232e79031714380edde4c0aca2ebad14ca574e0526d5",   // ← MUST MATCH EXACTLY
      userID: currentUserId,
      userName: currentUserName,
      plugins: [ZegoUIKitSignalingPlugin()],
    );

    setState(() => initialized = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!initialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return const AgreeContinueView();
  }
}
