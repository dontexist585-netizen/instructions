import 'package:flutter/cupertino.dart';
import 'package:instructions/data/local/stores/disease_store.dart';
import 'package:instructions/screens/home_screen/widgets/disease_list_tile.dart';

class DiseaseList extends StatelessWidget {
  const DiseaseList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: DiseaseStore.diseases.length,
      itemBuilder: (context, index) {
        final disease = DiseaseStore.diseases[index];
        return DiseaseListTile(disease: disease, key: ValueKey(disease.id));
      },
    );
  }
}
