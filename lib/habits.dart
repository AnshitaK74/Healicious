import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_core/firebase_core.dart';
import'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/japnease.dart';
import 'package:recepie_app/japnease4.dart';
import 'package:recepie_app/japnease5.dart';
import 'package:recepie_app/japnease6.dart';
import 'package:recepie_app/japnese2.dart';
import 'package:recepie_app/japnese3.dart';

class habits extends StatefulWidget {
  const habits({super.key});

  @override
  State<habits> createState() => _habitsState();
}

class _habitsState extends State<habits> {

  TextEditingController prompt=TextEditingController();

  Future<void>_post() async {
    const url = '';


    final response = await http.post(Uri.parse(url),

        headers: {"Content-Type": "appliaction/json"
        },
        body: jsonEncode({
          "name": "Anshita"
        })


    );


    if (response.statusCode == 200 || response.statusCode == 201) {
      print('success:{response.body}');
    }
    else {
      print('Error: ${response.statusCode}');
    }
  }







  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        title: Text('AI Assistant'),
      ),

      body: TextFormField(
        decoration:InputDecoration(
          labelText: 'Ask Anything',
      border:OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.black,
            width: 2
          )
        ),
      ),

      )

    );
  }
}
