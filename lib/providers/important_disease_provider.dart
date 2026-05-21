import 'package:flutter_riverpod/legacy.dart';
import 'package:instructions/data/local/models/disease.dart';

class ImportantDiseaseProvider extends StateNotifier<List<Disease>> {
  ImportantDiseaseProvider() : super([]);

  void toggleImportant(Disease disease) {
    if (state.any((d) => disease.id == d.id)) {
      state = state.where((test) => test.id != disease.id).toList();
    } else {
      state = [...state, disease];
    }
  }
}

final importantDiseaseProvider =
    StateNotifierProvider<ImportantDiseaseProvider, List<Disease>>(
      (ref) => ImportantDiseaseProvider(),
    );
