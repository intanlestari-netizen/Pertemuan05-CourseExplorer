import 'package:flutter/material.dart';
import '../core/identity.dart';

class Tahap1Page extends StatefulWidget {
  const Tahap1Page({super.key});

  @override
  State<Tahap1Page> createState() => _Tahap1PageState();
}

class _Tahap1PageState extends State<Tahap1Page> {
  bool pakaiResponsif = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 1 - Layout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              title: const Text('Gunakan double.infinity'),
              value: pakaiResponsif,
              onChanged: (val) => setState(() => pakaiResponsif = val),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                width: pakaiResponsif ? null : 500,
                padding: const EdgeInsets.all(16),
                color: Colors.amber.shade200,
                child: const Text('$studentId - $studentName'),
              ),
            ),
            if (pakaiResponsif) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      color: Colors.blue.shade100,
                      child: const Text('Expanded Kiri'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      color: Colors.green.shade100,
                      child: const Text('Expanded Kanan'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}