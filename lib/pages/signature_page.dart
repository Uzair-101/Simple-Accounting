import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:signature/signature.dart';
import 'package:simple_accounting/providers/user_profile_page_providers.dart';
import 'package:simple_accounting/utils/helpers.dart';
import 'package:simple_accounting/widgets/app_bar.dart';

class SignaturePage extends ConsumerStatefulWidget {
  const SignaturePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignaturePageState();
}

class _SignaturePageState extends ConsumerState<SignaturePage> {
  final signatureController = SignatureController(
    penColor: Colors.black,
    penStrokeWidth: 3,
    exportBackgroundColor: Colors.white,
  );

  @override
  void initState() {
    super.initState();

    // Lock to landscape
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  Future<void> _restoreOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // block default pop until we restore orientation
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          // Change orientation before leaving
          await _restoreOrientation();
          if (!context.mounted) return;
          Navigator.of(context).pop(result);
        }
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Color(0xff363643),
          appBar: CustomAppBar(title: 'Add Signature', showBackButton: true),
          body: Padding(
            padding: EdgeInsets.only(left: 10, right: 10, top: 10),
            child: Column(
              children: [
                Expanded(
                  child: Signature(
                    controller: signatureController,
                    backgroundColor: Colors.white,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () async {
                        await _restoreOrientation();
                        if (!context.mounted) return;
                        Navigator.pop(context);
                      },
                      child: Text(
                        'CANCEL',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        signatureController.clear();
                      },
                      child: Text(
                        'CLEAR',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        if (signatureController.isNotEmpty) {
                          //Captuer Signature Bytes
                          final signature = await signatureController
                              .toPngBytes();

                          //Update State of Signature Provider
                          ref.read(signatureProvider.notifier).state =
                              signature;
                          await _restoreOrientation();
                          if (!context.mounted) return;
                          Navigator.pop(context);
                        } else {
                          showtoast('Please Draw Signature');
                        }
                      },
                      child: Text(
                        'SAVE',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
