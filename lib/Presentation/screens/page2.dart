import 'package:azkar/Constant/string.dart';
import 'package:flutter/material.dart';


class Page2 extends StatefulWidget {
  Page2({Key? key}) : super(key: key);

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  int _counter = 0;
  int _sum =0 ;


  void _incrementCounter() {
    setState(() {
      _counter++;
      _sum++;
    });
  }

  void _repeatCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // appBar: AppBar(
      //   title: Text("المسبحه",
      //     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      //
      //   ),
      //   backgroundColor: Colors.blue[300],
      //   centerTitle: true,
      // ),
     // backgroundColor: Colors.orange[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              ' مجموع التسبيحات $_sum',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            IconButton(
              iconSize: 20,
              color: Colors.brown,
              tooltip: 'repeat the counter',
              icon: Icon(
                Icons.repeat_outlined,
              ),
              onPressed: _repeatCounter,
            ),
            FloatingActionButton(
              onPressed: _incrementCounter,
              child: Icon(
                Icons.mosque_outlined,
              ),
              backgroundColor:  blue,

            ),
          ],
        ),
      ),
      //  floatingActionButton: SizedBox.fromSize(
      //   size: Size.square(100),
      //   child:
      // ),

    );
  }
}