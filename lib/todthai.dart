import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class todMunGoong extends StatefulWidget {
  const todMunGoong({super.key});

  @override
  State<todMunGoong> createState() => _todMunGoongState();
}

class _todMunGoongState extends State<todMunGoong> {

  Future<void> uploadtodData() async {
    await FirebaseFirestore.instance
        .collection('food62')
        .doc('tod mun goong')
        .set({
      'name': 'tod mun goong',
      'image': 'assets6/images6/hot.jpg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '90-120 kcal',
        'carbohydrates':'10-12 g' ,
        'protein': '6-8 g',
        'fibre': '0.5-1 g',
        'fat': '6-8 g',


      },

      'impacts': [
    "High in unhealthy fats: Deep-frying increases trans fats, which can worsen inflammation in PCOS.",
    "High in refined carbs: The batter is often made with refined flour, which can spike blood sugar levels.",
    "High in calories: Fried shrimp cakes are calorie-dense and can contribute to weight gain and worsen insulin resistance.",
    "Low in fiber: These shrimp cakes are low in fiber, which is important for blood sugar regulation.",
    "Increased insulin resistance: Consuming fried foods can worsen insulin sensitivity, a common issue in PCOS."
    ]
    });

  }
  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High in unhealthy fats: Deep-frying increases trans fats, which can worsen inflammation in PCOS.",
    "High in refined carbs: The batter is often made with refined flour, which can spike blood sugar levels.",
    "High in calories: Fried shrimp cakes are calorie-dense and can contribute to weight gain and worsen insulin resistance.",
    "Low in fiber: These shrimp cakes are low in fiber, which is important for blood sugar regulation.",
    "Increased insulin resistance: Consuming fried foods can worsen insulin sensitivity, a common issue in PCOS."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tod Mun Goong",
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
                  'assets6/images6/hot.jpg',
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
                'Nutrients per 1 Piece',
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
                      'Amount per 1 piece',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("90-120 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("10-12 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('6-8 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fiber', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('0.5-1 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('6-8 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.034),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Tod Mun Goong',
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
