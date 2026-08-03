// import 'package:flutter/material.dart';
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// class KachoriInfo555 extends StatefulWidget {
//   const KachoriInfo555({super.key});
//
//   @override
//   State<KachoriInfo555> createState() => _KachoriInfo555State();
// }
//
// class _KachoriInfo555State extends State<KachoriInfo555> {
//   Future<void> kachoriData() async {
//     await FirebaseFirestore.instance
//         .collection('indiakachori')
//         .doc('kachori')
//         .set({
//       'name': 'Kachori',
//       'image': 'assets20/images20/kachori.jpeg',
//       'serving': 'per 1 piece',
//
//       'nutrients': {
//         'calories': '250-400 kcal',
//         "carbohydrates":"30-40 g",
//         "protein":"5-6 g",
//         "sodium":"350-500 mg",
//         'Fat': '15-25 g'
//       },
//
//       'impacts': [
//         "High in refined flour: Kachoris are made with maida, which can spike blood sugar levels quickly.",
//         "Deep-fried: The cooking method increases unhealthy fat content, affecting heart and metabolic health.",
//         "Calorie-dense: One kachori can contribute a significant number of calories, promoting weight gain.",
//         "High sodium: Often contains salt and salty fillings, which can raise blood pressure.",
//         "Low fiber: Lacks dietary fiber, making it less suitable for blood sugar control in diabetics.",
//       ]
//     });
//   }
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in refined flour: Kachoris are made with maida, which can spike blood sugar levels quickly.",
//     "Deep-fried: The cooking method increases unhealthy fat content, affecting heart and metabolic health.",
//     "Calorie-dense: One kachori can contribute a significant number of calories, promoting weight gain.",
//     "High sodium: Often contains salt and salty fillings, which can raise blood pressure.",
//     "Low fiber: Lacks dietary fiber, making it less suitable for blood sugar control in diabetics.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Kachori',
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800,
//               fontSize: 28),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(children: [
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets20/images20/kachori.jpeg', // Update this path as needed
//                   height: 200,
//                   width: 150,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: 28),
//             Padding(
//               padding: EdgeInsets.only(left: 14),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text('Nutrients per 1 kachori (approx. 70–100g)',
//                     style: TextStyle(
//                         fontWeight: FontWeight.normal,
//                         fontSize: 20,
//                         color: Colors.green.shade800)),
//               ),
//             ),
//             SizedBox(height: 30),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(5),
//               ),
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Nutrients')),
//                   DataColumn(label: Text('Values')),
//                 ],
//                 rows: const [
//                   DataRow(cells: [
//                     DataCell(Text('Calories')),
//                     DataCell(Text('250–400 kcal')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates')),
//                     DataCell(Text('30–40 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein')),
//                     DataCell(Text('5–6 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium')),
//                     DataCell(Text('350–500 mg')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat')),
//                     DataCell(Text('15–25 g')),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: 30),
//             Padding(
//               padding: EdgeInsets.only(left: 14),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Effect of Kachori on Diabetes',
//                   style: TextStyle(
//                       fontWeight: FontWeight.normal,
//                       fontSize: 20,
//                       color: Colors.green.shade800),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: impacts.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: ListTile(
//                     title: Text(impacts[index]),
//                   ),
//                 );
//               },
//             )
//           ]),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class KachoriInfo555 extends StatefulWidget {
  const KachoriInfo555({super.key});

  @override
  State<KachoriInfo555> createState() => _KachoriInfo555State();
}

class _KachoriInfo555State extends State<KachoriInfo555> {


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kachori",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.075,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        // Change this to match your document path
        stream: FirebaseFirestore.instance
            .collection('kachori') .doc('Ijf1smDMrum68AiRH82H')// Make sure to specify the doc ID
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("No data found"));
          }

          final item = snapshot.data!.data() as Map<String, dynamic>;

          // Parsing your arrays from Firestore
          final List<Map<String, dynamic>> nutrients =
          List<Map<String, dynamic>>.from(item['nutrients'] ?? []);
          final List<String> impacts =
          List<String>.from(item['effects'] ?? []);

          return SingleChildScrollView(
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
                      item['image'], // Fetches from Firestore
                      height: height * 0.28,
                      width: width * 0.4,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: width * 0.05, top: height * 0.015),
                    child: Text(
                      'Nutrients per 1 plate',
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: width * 0.05,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),

                // Dynamic Table
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(width * 0.015),
                  ),
                  child: DataTable(
                    columnSpacing: width * 0.04,
                    columns: const [
                      DataColumn(label: Text('Nutrient')),
                      DataColumn(label: Text('Amount')),
                    ],
                    rows: nutrients.map((e) =>
                        DataRow(cells: [
                          DataCell(Text(e['name'] ?? '',
                              style: TextStyle(fontSize: width * 0.035))),
                          DataCell(Text(e['value'] ?? '',
                              style: TextStyle(fontSize: width * 0.035))),
                        ])).toList(),
                  ),
                ),

                SizedBox(height: height * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: height * 0.02, left: width * 0.05),
                    child: Text(
                      'Effects of Kachori',
                      style: TextStyle(
                        fontSize: width * 0.05,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),

                // Dynamic Impacts List
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.all(width * 0.03),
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
          );
        },
      ),
    );
  }
}








