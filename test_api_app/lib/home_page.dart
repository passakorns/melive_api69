import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_api_app/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> attractions =
      []; //ตัวแปรรับข้อมูลจาก api ที่แปลง (decode) เรียบร้อย

  @override
  void initState() {
    super.initState();
    fecthData();
  }

  Future<void> fecthData() async {
    var uri = Uri.parse("https://www.melivecode.com/api/attractions");

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      setState(() {
        attractions = jsonDecode(response.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rest API')),
      body: ListView.builder(
        itemCount: attractions.length,
        itemBuilder: (context, index) {
          var attraction = attractions[index];
          return ListTile(
            leading: SizedBox(
              width: MediaQuery.of(context).size.width * 0.2,
              child: Image.network('${attraction["coverimage"]}'),
            ),
            title: Row(children: [Text(attraction['name'])]),
            subtitle: Text(
              attraction['detail'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(id:attraction['id']),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
