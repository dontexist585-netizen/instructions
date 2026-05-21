import 'package:flutter/cupertino.dart';
import 'package:instructions/data/local/models/disease.dart';
import 'package:instructions/data/local/stores/disease_store.dart';
import 'package:instructions/screens/widgets/disease_list_tile.dart';

class DiseaseList extends StatelessWidget {
  final List<Disease> diseases;
  const DiseaseList({super.key, required this.diseases});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: diseases.length,
      itemBuilder: (context, index) {
        final disease =diseases[index];
        return DiseaseListTile(disease: disease, key: ValueKey(disease.id));
      },
    );
  }
}
