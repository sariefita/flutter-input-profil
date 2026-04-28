import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String) onSave;
  const BerandaPage({super.key, required this.onSave});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final _summaryCtrl = TextEditingController();
  final _expCtrl = TextEditingController();

  void _dialog({
    required String t,
    required String c,
    required Color clr,
    required String img,
    required VoidCallback ok,
  }) {
    SimpleAlertDialog.show(
      context,
      title: AlertTitleText(t),
      content: AlertContentText(c),
      assetImagepath: img,
      buttonsColor: clr,
      onConfirmButtonPressed: (ctx) {
        ok();
        Navigator.pop(ctx);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Input Data",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
        child: Column(
          children: [
            TextField(
              controller: _summaryCtrl,
              decoration: const InputDecoration(
                labelText: "Summary",
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue)),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey)),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _expCtrl,
              decoration: const InputDecoration(
                labelText: "Experience",
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue)),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey)),
              ),
            ),
            const SizedBox(height: 40),
            _actionButton("Submit", Colors.green, () {
              _dialog(
                  t: "Simpan?",
                  c: "Data akan dikirim ke profil",
                  clr: Colors.green,
                  img: AnimatedImage.confirm,
                  ok: () {
                    widget.onSave(
                        _summaryCtrl.text, _expCtrl.text);
                    CherryToast.success(
                            title: const Text("Berhasil!"))
                        .show(context);
                  });
            }),

            const SizedBox(height: 15),
            _actionButton("Delete", Colors.red, () {
              _dialog(
                  t: "Hapus?",
                  c: "Form akan dikosongkan",
                  clr: Colors.red,
                  img: AnimatedImage.warning,
                  ok: () {
                    _summaryCtrl.clear();
                    _expCtrl.clear();
                  });
            }),

            const SizedBox(height: 15),
            _actionButton("Show Dialog", Colors.grey, () {
              _dialog(
                  t: "Halo!",
                  c: "Ini tombol Show Dialog",
                  clr: Colors.grey,
                  img: AnimatedImage.confirm,
                  ok: () {});
            }),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(String text, Color color, VoidCallback onPress) {
    return InkWell(
      onTap: onPress,
      child: Container(
        width: 120,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text,
            style:
                const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
    );
  }
}