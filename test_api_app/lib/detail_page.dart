import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DetailPage extends StatefulWidget {
  final id;
  
  const DetailPage({super.key, required this.id});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Map<String,dynamic> attractionDetail = {};

  Future<void> fetchDetailData() async {
    var uri = Uri.parse('https://www.melivecode.com/api/attractions/${widget.id}');

    final response = await http.get(uri);
    setState(() {
      attractionDetail = jsonDecode(response.body);
    });
    
  }

  @override
  void initState() {
    super.initState();
    fetchDetailData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail'),),
      body: Padding(
        padding: EdgeInsets.all(16), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network('${attractionDetail['attraction']['coverimage']}'),
            Text("${attractionDetail['attraction']['name']}", 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text("${attractionDetail['attraction']['detail']}", 
              style: TextStyle(fontSize: 20, ),
            ),
          ],
        ),
        )
    );
  }
}