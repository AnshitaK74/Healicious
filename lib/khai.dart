import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class khaiJiao extends StatefulWidget {
  const khaiJiao({super.key});

  @override
  State<khaiJiao> createState() => _khaiJiaoState();
}

class _khaiJiaoState extends State<khaiJiao> {
  Future<void> uploadkhaiData() async {
    await FirebaseFirestore.instance
        .collection('food64')
        .doc('khai jiao')
        .set({
      'name': 'khai jiao',
      'image': 'assets20/images20/4.jpeg',
      'serving': 'per 1 piece',

      'nutrients': {
        'calories': '250-300 kcal',
        'carbohydrates': '5-8 g',
        'protein': '12-15 g',
        'fibre': '1-2 g',
        'fat': '18-22 g',
        "sodium":"600-800 mg"


      },

      'impacts': [
    "High in Fats: Khai Jiao is often deep-fried in oil, adding unhealthy fats and extra calories.",
    "High Sodium: Fish sauce and soy sauce used for seasoning can contribute to excessive sodium, raising blood pressure.",
    "Lack of Fiber: The omelette lacks fiber, which is essential for satiety and digestion, leading to potential overeating.",
    "Inflammation: Excessive oil and fried food can promote inflammation, especially in those with obesity.",
    "Low Nutritional Balance: Although eggs are a good protein source, the absence of vegetables means it's not very nutrient-dense."
    ]
    });
  }
  final ScrollController _scrollController = ScrollController();

  final List<String> impacts = [
    "High in Fats: Khai Jiao is often deep-fried in oil, adding unhealthy fats and extra calories.",
    "High Sodium: Fish sauce and soy sauce used for seasoning can contribute to excessive sodium, raising blood pressure.",
    "Lack of Fiber: The omelette lacks fiber, which is essential for satiety and digestion, leading to potential overeating.",
    "Inflammation: Excessive oil and fried food can promote inflammation, especially in those with obesity.",
    "Low Nutritional Balance: Although eggs are a good protein source, the absence of vegetables means it's not very nutrient-dense."
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Khai Jiao",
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
                  'assets6/images6/clon.jpeg',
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
                    DataCell(Text("250-300 kcal", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text("5-8 g", style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('12-15 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fibre', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('18-22 g', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('Sodium', style: TextStyle(fontSize: width * 0.035))),
                    DataCell(Text('600-800 mg', style: TextStyle(fontSize: width * 0.035))),
                  ]),
                ],
              ),
            ),
            SizedBox(height: height * 0.034),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Effects of Khai Jiao',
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
                "✅ Healthier swap: A steamed egg with vegetables or grilled eggplant with herbs.",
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
