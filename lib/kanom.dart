import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class KanomChan extends StatefulWidget {
  const KanomChan({super.key});

  @override
  State<KanomChan> createState() => _KanomChanState();
}

class _KanomChanState extends State<KanomChan> {
  Future<void> uploadchanData() async {
    await FirebaseFirestore.instance
        .collection('food74')
        .doc('kanom chan')
        .set({
      'name': 'kanom chan',
      'image': 'assets5/images5/nik.jpeg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '150-200 kcal',
        'carbohydrates': '30-35 g',
        'protein': '2-4 g',
        'fibre': '1-2 g',
        'fat': '5-7 g',



      },

      'impacts': [
    "High in sugar: Kanom Chan is typically made with sugar and coconut milk, which can cause insulin spikes and worsen PCOS symptoms.",
    "Contains refined ingredients: The use of sugar and refined starches can exacerbate insulin resistance and hormonal imbalances in women with PCOS.",
    "Calorie-dense: Due to the sugar and coconut milk content, Kanom Chan is high in calories and can contribute to weight gain, which is a concern for women with PCOS.",
    "Increases risk of hormonal imbalance: High sugar intake can disrupt the hormonal balance, especially for those already dealing with PCOS."
    ]

    });
  }

  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High in sugar: Kanom Chan is typically made with sugar and coconut milk, which can cause insulin spikes and worsen PCOS symptoms.",
    "Contains refined ingredients: The use of sugar and refined starches can exacerbate insulin resistance and hormonal imbalances in women with PCOS.",
    "Calorie-dense: Due to the sugar and coconut milk content, Kanom Chan is high in calories and can contribute to weight gain, which is a concern for women with PCOS.",
    "Increases risk of hormonal imbalance: High sugar intake can disrupt the hormonal balance, especially for those already dealing with PCOS."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kanom Chan",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.075,
            color: Colors.green.shade700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.all(width * 0.04),
        child: Column(
          children: [
            SizedBox(height: height * 0.025),
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(width * 0.025),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(width * 0.025),
                child: Image.asset(
                  'assets5/images5/nik.jpeg', // Replace with your image path
                  height: height * 0.31,
                  width: width * 0.53,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: height * 0.034),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Nutrients per 1 Serving',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: width * 0.05,
                  color: Colors.green.shade700,
                ),
              ),
            ),
            SizedBox(height: height * 0.037),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(width * 0.015),
              ),
              child: DataTable(
                columnSpacing: width * 0.04,
                columns: [
                  DataColumn(
                    label: Text(
                      'Nutrient',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Amount per 1 serving',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("150-200 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("30-35 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('2-4 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fiber', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('5-7 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.034),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Kanom Chan',
                style: TextStyle(
                  fontSize: width * 0.05,
                  color: Colors.green.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: height * 0.015),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: impacts.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: height * 0.015),
                  child: ListTile(
                    title: Text(
                      impacts[index],
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
