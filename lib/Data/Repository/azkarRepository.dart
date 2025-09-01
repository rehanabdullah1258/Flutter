import 'dart:convert';
import 'package:azkar/Data/Model/azkarModel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  Future<Map<String, dynamic>> getItem() async {
    var request = http.Request(
        'GET',
        Uri.parse(
            'https://raw.githubusercontent.com/nawafalqari/azkar-api/56df51279ab6eb86dc2f6202c7de26c8948331c1/azkar.json'));

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      final jsonData = json.decode(await response.stream.bytesToString());
      print(jsonData);
      return jsonData;
    } else {
      print(response.reasonPhrase);
      print('//////////////////////');
      return <String, dynamic>{};
    }
  }

  @override
  void initState() {
    super.initState();
    getItem();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(toolbarHeight: 50),
        body: FutureBuilder<Map<String, dynamic>>(
          future: getItem(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasData) {
                final jsonData = snapshot.data;
                final azkarList = Azkar.fromJson(jsonData!);

                return
                  ListView.builder(
                    itemCount: azkarList.tentacled.length,
                    itemBuilder: (BuildContext context, int index) {
                      final azkarItem = azkarList.tentacled[index];
                      return ListTile(
                        title: Text(azkarItem.content),
                        subtitle: Text(azkarItem.description),
                      );
                    },
                  );
              } else {
                return Center(child: Text("No data available"));
              }
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
