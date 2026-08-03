import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class khaoNeowTod extends StatefulWidget {
  const khaoNeowTod({super.key});

  @override
  State<khaoNeowTod> createState() => _khaoNeowTodState();
}

class _khaoNeowTodState extends State<khaoNeowTod> {
  Future<void> uploadkhaoData() async {
    await FirebaseFirestore.instance
        .collection('food63')
        .doc('khao neow tod')
        .set({
      'name': 'khao neow tod',
      'image': 'assets20/images20/4.jpeg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '350-400 kcal',
        'carbohydrates': '60-70 g',
        'protein': '4-6 g',
        'fibre': '1-2 g',
        'fat': '15-18 g',


      },

      'impacts': [
        "High Calorie Load: Sticky rice is calorie-dense, and frying adds extra fats, increasing total energy intake.",
        "High Glycemic Index: Fried sticky rice leads to rapid blood sugar spikes followed by crashes, promoting fat storage.",
        "Oil Absorption: The sticky texture absorbs more oil during frying, making it greasier than plain rice.",
        "Low Nutritional Density: Lacks protein, fiber, or essential micronutrients, leading to overeating and low satiety.",
        "Promotes Fat Gain: Regular intake of fried carbs contributes to visceral fat accumulation and metabolic slowdown."
      ]
    });
  }

    final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High Calorie Load: Sticky rice is calorie-dense, and frying adds extra fats, increasing total energy intake.",
    "High Glycemic Index: Fried sticky rice leads to rapid blood sugar spikes followed by crashes, promoting fat storage.",
    "Oil Absorption: The sticky texture absorbs more oil during frying, making it greasier than plain rice.",
    "Low Nutritional Density: Lacks protein, fiber, or essential micronutrients, leading to overeating and low satiety.",
    "Promotes Fat Gain: Regular intake of fried carbs contributes to visceral fat accumulation and metabolic slowdown."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Khao Neow Tod",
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
                  'assets20/images20/4.jpeg',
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
                'Nutrients per 1 Bowl',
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
                      'Amount per 1 bowl',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("350-400 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("60-70 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('4-6 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fibre', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('15-18 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.034),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Khao Neow Tod',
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
