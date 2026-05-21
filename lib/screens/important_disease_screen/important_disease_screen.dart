import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instructions/providers/important_disease_provider.dart';
import 'package:instructions/screens/widgets/disease_list.dart';

class ImportantDiseaseScreen extends ConsumerWidget {
  const ImportantDiseaseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build
    final diseases = ref.watch(importantDiseaseProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
        title: const Text(
          "Book Marked Diseases",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: .w600,
          ),
        ),
      ),
      body: DiseaseList(diseases: diseases),
    );
  }
}
