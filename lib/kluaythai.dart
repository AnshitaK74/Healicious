import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class kluayThai extends StatefulWidget {
  const kluayThai({super.key});

  @override
  State<kluayThai> createState() => _kluayThaiState();
}

class _kluayThaiState extends State<kluayThai> {

  Future<void> uploadkluayData() async {
    await FirebaseFirestore.instance
        .collection('food61')
        .doc('kluay tod')
        .set({
      'name': 'kluay tod',
      'image': 'assets6/images6/old.jpeg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '90-120 kcal',
        'carbohydrates':'20-25 g' ,
        'protein': '1-2 g',
        'fibre': '1-2 g',
        'fat': '4-6 g',


      },

      'impacts': [
      "High in unhealthy fats: Deep frying increases trans fats, which can promote inflammation and worsen PCOS symptoms.",
      "High in sugar: Bananas are naturally high in sugar, and when fried, the sugar content increases, leading to blood sugar spikes.",
      "High in calories: Fried bananas are calorie-dense and can lead to weight gain, which can worsen insulin resistance in women with PCOS.",
      "Lack of fiber: Despite the natural fiber in bananas, frying reduces the fiber content, making it less beneficial for blood sugar control.",
      "Increased insulin resistance: Regular consumption of fried foods like Kluay Tod can exacerbate insulin resistance, a key issue in PCOS."
      ]
    });

  }
  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High in unhealthy fats: Deep frying increases trans fats, which can promote inflammation and worsen PCOS symptoms.",
    "High in sugar: Bananas are naturally high in sugar, and when fried, the sugar content increases, leading to blood sugar spikes.",
    "High in calories: Fried bananas are calorie-dense and can lead to weight gain, which can worsen insulin resistance in women with PCOS.",
    "Lack of fiber: Despite the natural fiber in bananas, frying reduces the fiber content, making it less beneficial for blood sugar control.",
    "Increased insulin resistance: Regular consumption of fried foods like Kluay Tod can exacerbate insulin resistance, a key issue in PCOS."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kluay Tod",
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
                  'assets6/images6/old.jpeg',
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
                    DataCell(Text("20-25 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fiber', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('4-6 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.034),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Kluay Tod',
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

            SizedBox(height: height * 0.015),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Text(
                "✅ Healthier swap: Baked or steamed banana slices with a sprinkle of cinnamon instead of deep frying.",
                style: TextStyle(
                  color: Colors.green.shade700,
                  fontSize: width * 0.04,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


