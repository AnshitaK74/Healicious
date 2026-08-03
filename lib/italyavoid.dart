 import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/Inflammatory%20Oils.dart';
import 'package:recepie_app/fridayitalianpcos.dart';
import 'package:recepie_app/italianfast.dart';
import 'package:recepie_app/italiansugar.dart';
import 'package:recepie_app/italycarbs.dart';
import 'package:recepie_app/mondayitalypcos.dart';
import 'package:recepie_app/pad1.dart';
import 'package:recepie_app/saturdayitalianpcos.dart';
import 'package:recepie_app/thursdayitalianpcos.dart';
import 'package:recepie_app/tuesdayitalianpcos.dart';
import 'package:recepie_app/wednesdayitalianpcos.dart';

class italyavoid extends StatefulWidget {
  const italyavoid({super.key});

  @override
  State<italyavoid> createState() => _italyavoidState();
}

class _italyavoidState extends State<italyavoid> {


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;

    // EXACT values from chinavaoid
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final cardRadius = screenWidth * 0.025;
    final horizontalPadding = screenWidth * 0.06;
    final verticalPadding = screenHeight * 0.015;
    final titleFontSize = screenWidth * 0.07;
    final subtitleFontSize = screenWidth * 0.05;
    final textFontSize = screenWidth * 0.045;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'PCOS',
            style: TextStyle(
              fontSize: titleFontSize,
              color: Colors.green.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body:  SingleChildScrollView(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔥 FIRST SECTION (Avoid Foods)
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('italypcos').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No data found"));
            }

            final data = snapshot.data!.docs;

            return GridView.builder(
              shrinkWrap: true, // 🔥 IMPORTANT
              physics: NeverScrollableScrollPhysics(), // 🔥 IMPORTANT
              padding: EdgeInsets.all(verticalPadding),
              itemCount: data.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final item = data[index];

                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        final route = item['route'];
                        if (route == 'pcos') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => highcarbitalian()));
                        } else if (route == 'obesity') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => oils()));
                        } else if (route == 'diabetes') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => italiansugar()));
                        } else if (route == 'gut') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => italianfast()));
                        }
                      },
                      child: Card(
                        child: Image.asset(
                          item['image'],
                          height: imageHeight,
                          width: imageWidth,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(item['name'],
                        style: TextStyle(
                            fontSize: textFontSize,
                            color: Colors.green.shade800)),
                  ],
                );
              },
            );
          },
        ),

        // 🔥 DIET PLAN TITLE
        Padding(
          padding: EdgeInsets.only(left: horizontalPadding, top: verticalPadding),
          child: Text(
            'DIET PLAN',
            style: TextStyle(
              fontSize: titleFontSize,
              color: Colors.green.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // 🔥 SECOND SECTION (Diet Plan)
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('italypcos').snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return SizedBox();

            final data = snapshot.data!.docs;

            return GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(verticalPadding),
              itemCount: data.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final item = data[index];

                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        final route = item['route'];

                        if (route == 'Monday') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => MondayPCOSItalianDishes()));
                        } else if (route == 'Tuesday') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => TuesdayPCOSItalianDishes()));
                        } else if (route == 'Wednesday') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => WednesdayPCOSItalianDishes()));
                        } else if (route == 'Thursday') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => ThursdayPCOSItalianDishes()));
                        } else if (route == 'Friday') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => FridayPCOSItalianDishes()));
                        } else if (route == 'Saturday') {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => SaturdayPCOSItalianDishes()));
                        }
                      },
                      child: Card(
                        child: Image.asset(
                          item['image'],
                          height: imageHeight,
                          width: imageWidth,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(item['name'],
                        style: TextStyle(
                            fontSize: textFontSize,
                            color: Colors.green.shade800)),
                  ],
                );
              },
            );
          },
        ),
      ],
    ),
    ),
    );
  }
}