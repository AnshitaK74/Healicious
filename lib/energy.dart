// import 'package:flutter/material.dart';
//
// class EnergyDrink extends StatefulWidget {
//   const EnergyDrink({super.key});
//
//   @override
//   State<EnergyDrink> createState() => _EnergyDrinkState();
// }
//
// class _EnergyDrinkState extends State<EnergyDrink> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> negativeImpacts = [
//     "High Caffeine Content: ~80–150 mg per can may irritate the gut lining, increase acid production, and worsen gastritis or reflux.",
//     "Added Sugars: Large amounts (25–30g) promote harmful gut bacteria growth and cause bloating, gas, or diarrhea.",
//     "Carbonation: Can lead to increased gas and bloating, especially in people with IBS or sensitive digestion.",
//     "Artificial Additives: Preservatives and colorants may irritate the gut or trigger inflammatory responses in some individuals.",
//     "Taurine & Stimulants: May increase gut motility, causing discomfort or cramps in sensitive users.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Energy Drink (1 Can)",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Column(
//           children: [
//             SizedBox(height: 20),
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets5/images5/drink.jpeg', // Replace with your actual image asset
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
//                 padding: EdgeInsets.only(left: 20, top: 10),
//                 child: Text(
//                   'Nutrients per 1 Can',
//                   style: TextStyle(
//                     fontWeight: FontWeight.normal,
//                     fontSize: 20,
//                     color: Colors.green.shade800,
//                   ),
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
//                   DataColumn(label: Text('Amount per Can')),
//                 ],
//                 rows: const [
//                   DataRow(cells: [
//                     DataCell(Text('Calorie')),
//                     DataCell(Text("110–140 kcal")),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates')),
//                     DataCell(Text("27–35 g")),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sugar')),
//                     DataCell(Text('25–30 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat')),
//                     DataCell(Text('0 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Caffeine')),
//                     DataCell(Text('80–150 mg')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium')),
//                     DataCell(Text('150–200 mg')),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(top: 15, left: 20),
//                 child: Text(
//                   'Effects of Energy Drink',
//                   style: TextStyle(
//                     fontSize: 20,
//                     color: Colors.green.shade800,
//                     fontWeight: FontWeight.normal,
//                   ),
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               padding: EdgeInsets.all(10),
//               itemCount: negativeImpacts.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(negativeImpacts[index]),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EnergyDrink extends StatefulWidget {
  const EnergyDrink({super.key});

  @override
  State<EnergyDrink> createState() => _EnergyDrinkState();
}

class _EnergyDrinkState extends State<EnergyDrink> {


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
          "EnergyDrink",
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
            .collection('japangutdrink') .doc('iqJ5CHK8qwVJqG2kC2tc')// Make sure to specify the doc ID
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
                      'Effects of EnergyDrink',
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



