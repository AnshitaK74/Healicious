// import 'package:flutter/material.dart';
//
// class khaopad2 extends StatefulWidget {
//   const khaopad2({super.key});
//
//   @override
//   State<khaopad2> createState() => _khaopad2State();
// }
//
// class _khaopad2State extends State<khaopad2> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in refined carbs: Made with white rice, which can spike blood sugar and lead to fat storage.",
//     "Calorie-dense: Fried in oil with eggs, meats, or sauces—1 serving can easily exceed 500–700 kcal.",
//     "High fat content: Stir-frying in oil adds significant fat, especially if animal fats or oils are used excessively.",
//     "Low in fiber: Lacks vegetables or whole grains, leading to poor satiety and higher hunger post-meal.",
//     "Encourages overeating: Large portions and umami flavors make it easy to eat beyond fullness.",
//   ];
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Khao Pad",
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 32,
//               color: Colors.green.shade800),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Column(
//           children: [
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets6/images6/khao.jpg', // Replace with your image path
//                   height: 200,
//                   width: 150,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(left: 20),
//                 child: Text(
//                   'Nutrients per 1 bowl (~250g)',
//                   style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.normal,
//                       color: Colors.green.shade800),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(5),
//               ),
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Nutrient')),
//                   DataColumn(label: Text('Amount per bowl')),
//                 ],
//                 rows: const [
//                   DataRow(cells: [
//                     DataCell(Text('Calories')),
//                     DataCell(Text("450-550 kcal")),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates')),
//                     DataCell(Text("55-70 g")),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein')),
//                     DataCell(Text('8-15 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fibre')),
//                     DataCell(Text('2-4 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fats')),
//                     DataCell(Text('15-22 g')),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(left: 20),
//                 child: Text(
//                   'Effects of Khao Pad :',
//                   style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.normal,
//                       color: Colors.green.shade800),
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               padding: EdgeInsets.all(10),
//               itemCount: impacts.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(impacts[index]),
//                 );
//               },
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class khaopad2 extends StatefulWidget {
  const khaopad2({super.key});

  @override
  State<khaopad2> createState() => _khaopad2State();
}

class _khaopad2State extends State<khaopad2> {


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
          "Khao Pad",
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
            .collection('khaopad') .doc('yJyaGy8r0fbcRsNEM4Ds')// Make sure to specify the doc ID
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
                      'Effects of Khao Pad',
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

















