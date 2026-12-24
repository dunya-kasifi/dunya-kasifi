import 'dart:math';

import 'package:flutter/material.dart';

/// Küçük çocukların çözemeyeceği, yetişkinlerin kolayca çözeceği soru.
class ParentalQuestion {
  final int a;
  final int b;

  const ParentalQuestion(this.a, this.b);

  factory ParentalQuestion.random(Random random) =>
      ParentalQuestion(12 + random.nextInt(8), 6 + random.nextInt(4));

  String get text => '$a × $b = ?';

  bool accepts(String answer) => int.tryParse(answer.trim()) == a * b;
}

/// Ebeveyn kapısını gösterir; yalnızca doğru cevapta true döner.
Future<bool> askParent(BuildContext context, {Random? random}) async =>
    await showDialog<bool>(
      context: context,
      builder: (_) => _ParentalGateDialog(random: random ?? Random()),
    ) ??
    false;

class _ParentalGateDialog extends StatefulWidget {
  final Random random;

  const _ParentalGateDialog({required this.random});

  @override
  State<_ParentalGateDialog> createState() => _ParentalGateDialogState();
}

class _ParentalGateDialogState extends State<_ParentalGateDialog> {
  static const _maxAttempts = 3;

  final _answer = TextEditingController();
  late var _question = ParentalQuestion.random(widget.random);
  int _failures = 0;

  @override
  void dispose() {
    _answer.dispose();
    super.dispose();
  }

  void _submit() {
    if (_question.accepts(_answer.text)) {
      Navigator.of(context).pop(true);
      return;
    }
    _failures++;
    if (_failures >= _maxAttempts) {
      Navigator.of(context).pop(false);
      return;
    }
    // Deneme yanılmayla geçilmesin diye her yanlışta soru değişir.
    setState(() {
      _question = ParentalQuestion.random(widget.random);
      _answer.clear();
    });
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        scrollable: true,
        title: const Text('Bir yetişkine sor'),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Bu bölüm ebeveynler içindir. Devam etmek için işlemin '
              'sonucunu yazın:',
              style: TextStyle(fontSize: 16, height: 1.35),
            ),
            const SizedBox(height: 14),
            Text(
              _question.text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 14),
            TextField(
              key: const ValueKey('parental-answer'),
              controller: _answer,
              autofocus: true,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              maxLength: 4,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: 'Sonuç',
                counterText: '',
                errorText:
                    _failures > 0 ? 'Olmadı, yeni soruyu deneyin.' : null,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(onPressed: _submit, child: const Text('Devam')),
        ],
      );
}
