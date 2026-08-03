// import 'package:flutter/material.dart';
//
// class CrispyDuck extends StatefulWidget {
//   const CrispyDuck({super.key});
//
//   @override
//   State<CrispyDuck> createState() => _CrispyDuckState();
// }
//
// class _CrispyDuckState extends State<CrispyDuck> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in Fat: The duck is deep-fried and skin-on, contributing a significant amount of unhealthy saturated fats, leading to weight gain and increased cholesterol levels.",
//     "High in Sodium: The soy-based sauce served with crispy duck adds high levels of sodium, which can contribute to hypertension and water retention.",
//     "Potential Heart Health Risks: The combination of fat and sodium can negatively affect heart health, raising the risk of cardiovascular diseases."
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Crispy Duck',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//             fontSize: width * 0.075, // responsive font size
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: EdgeInsets.all(width * 0.04),
//           child: Column(
//             children: [
//               Card(
//                 elevation: 6,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(width * 0.025),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(width * 0.025),
//                   child: Image.asset(
//                     'assets16/images16/31.jpeg',
//                     height: height * 0.3,
//                     width: width * 0.55,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.035),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Nutrients per 1 piece',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     fontSize: width * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.03),
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade400),
//                   borderRadius: BorderRadius.circular(width * 0.015),
//                 ),
//                 child: DataTable(
//                   columnSpacing: width * 0.04,
//                   columns: [
//                     DataColumn(
//                       label: Text(
//                         'Nutrient',
//                         style: TextStyle(fontSize: width * 0.04),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         'Amount',
//                         style: TextStyle(fontSize: width * 0.04),
//                       ),
//                     ),
//                   ],
//                   rows: [
//                     DataRow(cells: [
//                       DataCell(Text('Calories',
//                           style: TextStyle(fontSize: width * 0.035))),
//                       DataCell(Text('500–700 kcal',
//                           style: TextStyle(fontSize: width * 0.035))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Carbohydrates',
//                           style: TextStyle(fontSize: width * 0.035))),
//                       DataCell(Text('20–30 g',
//                           style: TextStyle(fontSize: width * 0.035))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Protein',
//                           style: TextStyle(fontSize: width * 0.035))),
//                       DataCell(Text('30–40 g',
//                           style: TextStyle(fontSize: width * 0.035))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Fat',
//                           style: TextStyle(fontSize: width * 0.035))),
//                       DataCell(Text('40–50 g',
//                           style: TextStyle(fontSize: width * 0.035))),
//                     ]),
//                     DataRow(cells: [
//                       DataCell(Text('Sodium',
//                           style: TextStyle(fontSize: width * 0.035))),
//                       DataCell(Text('700–900 mg',
//                           style: TextStyle(fontSize: width * 0.035))),
//                     ]),
//                   ],
//                 ),
//               ),
//               SizedBox(height: height * 0.035),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Effects of Crispy Duck',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     fontSize: width * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.02),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: impacts.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: height * 0.015),
//                     child: ListTile(
//                       title: Text(
//                         impacts[index],
//                         style: TextStyle(fontSize: width * 0.04),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CrispyDuck extends StatefulWidget {
  const CrispyDuck({super.key});

  @override
  State<CrispyDuck> createState() => _CrispyDuckState();
}

class _CrispyDuckState extends State<CrispyDuck> {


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
          "Crispy Duck",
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
            .collection('crispyduck') .doc('5CtTg34FN013xMulhBKN')// Make sure to specify the doc ID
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
                      'Effects of Crispy Duck',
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

