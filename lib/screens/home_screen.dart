import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

// class HomeScreen extends StatelessWidget {
//   final int count;
//   const HomeScreen({super.key, required this.count});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Hi , abdo")),
//       body: Center(child: Text("hi flutter $count")),
//     );
//   }
// }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _count = 0;
  final _formKey = GlobalKey<FormBuilderState>();
  bool istrue = true;
  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    super.dispose();
  }

  List _list = ["abdo 1", "abdo 2", "abdo 3", "abdo 4", "abdo 5"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hi , abdo")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
              Container(
                width: 100,
                height: 100,
                margin: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 31, 7, 74),
                child: Text(""),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ListView(
//             scrollDirection: Axis.horizontal,
//             children: [
//               ..._list.map(
//                 (text) => Container(
//                   width: 100,
//                   height: 100,
//                   margin: EdgeInsets.all(10),
//                   color: const Color.fromARGB(255, 246, 245, 248),
//                   child: Text(text),
//                 ),
//               ),
//             ],
//           )

// Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   TextFormField(
//                     keyboardType: TextInputType.name,
//                     validator: (value) {},
//                     controller: _todocontroller,
//                     onChanged: (value) {},
//                     decoration: InputDecoration(
//                       icon: Icon(Icons.precision_manufacturing_rounded),
//                       helperText: "test help",
//                       hintText: "hint",
//                       suffixIcon: Icon(Icons.precision_manufacturing_rounded),
//                       label: Row(
//                         children: [
//                           Icon(Icons.add),
//                           SizedBox(width: 5),
//                           Text("todo"),
//                         ],
//                       ),
//                     ),
//                   ),

//                   ElevatedButton(
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         // Form is valid, process the data
//                         print('Name: ${_todocontroller.text}');
//                       }
//                     },
//                     child: Text("add"),
//                   ),
//                 ],
//               ),
//             ),
