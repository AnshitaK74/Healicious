import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class thaistickyrice extends StatefulWidget {
  const thaistickyrice({super.key});

  @override
  State<thaistickyrice> createState() => _thaistickyriceState();
}

class _thaistickyriceState extends State<thaistickyrice> {

  Future<void> uploadpadthaiData() async {
    await FirebaseFirestore.instance
        .collection('foods54')
        .doc('thai sticky rice')
        .set({
      'name': 'thai sticky rice',
      'image': 'assets6/images6/thai.jpg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '350-450 kcal',
        'carbohydrates':'65-80 g' ,
        'protein': '4-6 g',
        'fibre': '2-3 g',
        'fat': '8-12 g',


      },

      'impacts': [
    "Very high in sugar: Sweetened sticky rice and ripe mango spike insulin levels, worsening insulin resistance in PCOS.",
    "Low fiber: Both sticky rice and mango have minimal fiber, leading to rapid glucose absorption.",
    "High glycemic index: Sticky rice causes quick blood sugar surges.",
    "High in calories: A single serving is calorie-dense and may contribute to weight gain if consumed often.",
    "Lacks protein: Imbalanced macronutrient ratio can increase cravings and reduce satiety.",
    "Contains coconut milk: Adds saturated fat which may increase inflammation, a concern for PCOS."

      ]
    });

  }
  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "Very high in sugar: Sweetened sticky rice and ripe mango spike insulin levels, worsening insulin resistance in PCOS.",
    "Low fiber: Both sticky rice and mango have minimal fiber, leading to rapid glucose absorption.",
    "High glycemic index: Sticky rice causes quick blood sugar surges.",
    "High in calories: A single serving is calorie-dense and may contribute to weight gain if consumed often.",
    "Lacks protein: Imbalanced macronutrient ratio can increase cravings and reduce satiety.",
    "Contains coconut milk: Adds saturated fat which may increase inflammation, a concern for PCOS."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sticky Rice with Mango",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.075,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.all(width * 0.04),
        child: Column(
          children: [
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(width * 0.025),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(width * 0.025),
                child: Image.asset(
                  'assets6/images6/thai.jpg',
                  height: height * 0.31,
                  width: width * 0.53,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: height * 0.03),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Nutrients per 1 serving (~250g)',
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w500,
                  color: Colors.green.shade800,
                ),
              ),
            ),
            SizedBox(height: height * 0.025),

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
                      'Amount per serving',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("350–450 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("65–80 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('4–6 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fibre', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('2–3 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('8–12 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.03),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Sticky Rice in PCOS:',
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w500,
                  color: Colors.green.shade800,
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
            )
          ],
        ),
      ),
    );
  }
}
