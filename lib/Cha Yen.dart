import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChaYen1 extends StatefulWidget {
  const ChaYen1({super.key});

  @override
  State<ChaYen1> createState() => _ChaYen1State();
}

class _ChaYen1State extends State<ChaYen1> {
  Future<void> uploadchagData() async {
    await FirebaseFirestore.instance
        .collection('food72')
        .doc('cha yen')
        .set({
      'name': 'cha yen',
      'image': 'assets20/images20/chayen.jpeg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '120-160 kcal',
        'carbohydrates': '25-35 g',
        'protein': '0-1 g',
        'fibre': '0-1 g',
        'fat': '3-5 g',



      },

      'impacts': [
    "High in sugar: Cha Yen is made with a lot of sugar and condensed milk, which causes insulin spikes, worsening PCOS symptoms.",
    "High in calories: Due to added sugar and condensed milk, it is calorie-dense, which can lead to weight gain.",
    "May disrupt hormone balance: Excessive sugar intake can disrupt the hormonal balance, a key concern in PCOS management.",
    "Increases insulin resistance: The sugar content in Cha Yen can worsen insulin resistance, a common issue in PCOS."
    ]
    });
  }


  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High in sugar: Cha Yen is made with a lot of sugar and condensed milk, which causes insulin spikes, worsening PCOS symptoms.",
    "High in calories: Due to added sugar and condensed milk, it is calorie-dense, which can lead to weight gain.",
    "May disrupt hormone balance: Excessive sugar intake can disrupt the hormonal balance, a key concern in PCOS management.",
    "Increases insulin resistance: The sugar content in Cha Yen can worsen insulin resistance, a common issue in PCOS."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cha Yen",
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
                  'assets20/images20/chayen.jpeg',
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
                'Nutrients per 1 Glass',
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
                      'Amount per 1 glass',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("120-160 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("25-35 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('0-1 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fiber', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('0-1 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('3-5 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.034),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Cha Yen',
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
