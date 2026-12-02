import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MenuPage(),
    );
  }
}
// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
const MenuPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('เมนู')),
body: Column(
  children: [
    ElevatedButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: ((context) => const Calculate1Page())));
    }, child: const Text("คำนวนพื้นที่สี่เหลี่ยม"))
  ],
)
);
}
}
// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}
class _Calculate1PageState extends State<Calculate1Page> {
  var _w = 0.0;
  var _l = 0.0;
  double _area = 0.0;
  final _widthController = TextEditingController();
  final _lengthController = TextEditingController();
  void Calculate(){
          _w = double.tryParse(_widthController.text) ?? 0;
          _l = double.tryParse(_lengthController.text) ?? 0;
    setState(() {
      _area = _w * _l;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("คำนวนพื้นที่สี่เหลี่ยม")),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("กว้าง: $_w ยาว: $_l \nพื้นที่สี่เหลี่ยมเท่ากับ: $_area ตารางเมตร"),
            ],
          ),
          TextField(
            controller: _widthController,
            decoration: InputDecoration(
              label: const Text("กว้าง"),
              icon: Icon(Icons.looks_one),
              iconColor: Colors.green
            ),
          ),
          TextField(
            controller: _lengthController,
            decoration: InputDecoration(
            label: const Text("ยาว"),
            icon: Icon(Icons.looks_two),
            iconColor: Colors.green
          ),),
          ElevatedButton(onPressed: (){
            setState(() {
              Calculate();
            });
          }, child: const Text("คำนวน"))
        ],
      ),
    );
  }//พื้นที่ผิวทรงกลม
}