import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instructions/data/local/models/disease.dart';
import 'package:instructions/providers/important_disease_provider.dart';
import 'package:instructions/screens/widgets/build_point.dart';

class TreatmentScreen extends ConsumerWidget {
  final Disease disease;

  const TreatmentScreen({super.key, required this.disease});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diseases = ref.watch(importantDiseaseProvider);
    final isImportant = diseases.any((test) => test.id == disease.id);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: Text(
          disease.name,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: .w600,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),

        actions: [
          IconButton(
            onPressed: () {
              ref
                  .read(importantDiseaseProvider.notifier)
                  .toggleImportant(disease);
            },
            icon: isImportant
                ? Icon(Icons.bookmark_added, color: Colors.blue)
                : Icon(Icons.bookmark_add_outlined, color: Colors.grey),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .center,
            spacing: 15,
            children: [
              const Text(
                "Treatment Methods",
                style: TextStyle(fontWeight: .w800, fontSize: 24),
              ),
              const Divider(thickness: 4),
              ...disease.treatments.map((step) => BuildPoint(point: step)),
              const Divider(thickness: 4),
              const Text(
                "Symptoms",
                style: TextStyle(fontWeight: .w800, fontSize: 24),
              ),
              const Divider(thickness: 4),
              ...disease.symptoms.map((step) => BuildPoint(point: step)),
            ],
          ),
        ),
      ),
    );
  }
}
