import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class khaopad extends StatefulWidget {
  const khaopad({super.key});

  @override
  State<khaopad> createState() => _khaopadState();
}

class _khaopadState extends State<khaopad> {
  Future<void> uploadpadthaiData() async {
    await FirebaseFirestore.instance
        .collection('foods53')
        .doc('khao pad')
        .set({
      'name': 'khao pad',
      'image': 'assets6/images6/khao.jpg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '450-550 kcal',
        'carbohydrates':'55-70 g' ,
        'protein': '8-15 g',
        'fibre': '2-4 g',
        'fat': '15-22 g',


      },

      'impacts': [
    "High glycemic index: White rice causes rapid spikes in blood sugar and insulin, worsening insulin resistance in PCOS.",
    "Low in fiber: Increases hunger and contributes to weight gain and hormonal imbalance.",
    "High in refined carbs: These can trigger fat storage and worsen symptoms like acne and irregular cycles.",
    "Fried in oil: Adds unhealthy fats that can increase inflammation common in PCOS.",
    "High in sodium: Soy/oyster sauces contribute to bloating and water retention.",
    "Lacks essential micronutrients: Missing nutrients like magnesium and zinc that help regulate hormones and insulin.",
    ]
    });

  }
  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High glycemic index: White rice causes rapid spikes in blood sugar and insulin, worsening insulin resistance in PCOS.",
    "Low in fiber: Increases hunger and contributes to weight gain and hormonal imbalance.",
    "High in refined carbs: These can trigger fat storage and worsen symptoms like acne and irregular cycles.",
    "Fried in oil: Adds unhealthy fats that can increase inflammation common in PCOS.",
    "High in sodium: Soy/oyster sauces contribute to bloating and water retention.",
    "Lacks essential micronutrients: Missing nutrients like magnesium and zinc that help regulate hormones and insulin.",
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Khao Pad",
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
                  'assets6/images6/khao.jpg',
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
                'Nutrients per 1 bowl (~250g)',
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
                      'Amount per bowl',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("450–550 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("55–70 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('8–15 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fibre', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('2–4 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('15–22 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.03),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Khao Pad in PCOS:',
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
