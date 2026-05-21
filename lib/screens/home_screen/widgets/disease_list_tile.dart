import 'package:flutter/material.dart';
import 'package:instructions/data/local/models/disease.dart';
import 'package:instructions/screens/treatment_screen/treatment_screen.dart';

import '../../widgets/build_point.dart';

class DiseaseListTile extends StatelessWidget {
  final Disease disease;

  const DiseaseListTile({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(16),
      shape: const ContinuousRectangleBorder(
        borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const ContinuousRectangleBorder(
            borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
          ),
          collapsedShape: const ContinuousRectangleBorder(
            borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
          ),
          title: Text(
            disease.name,
            style: TextStyle(fontSize: 18, fontWeight: .w800),
          ),
          childrenPadding: const EdgeInsets.all(16),

          children: [
            Row(
              children: [
                Text(
                  "Symptoms",
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade900),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...disease.symptoms.map((step) => BuildPoint(point: step,)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => TreatmentScreen(disease: disease),
                  ),

                );
              },
              style: ElevatedButton.styleFrom(
                elevation: 2,
                shape: const ContinuousRectangleBorder(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
                ),
              ),
              child: const Text(
                "See Treatment",
                style: TextStyle(color: Color(0xff8f6a6a), fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }


}
