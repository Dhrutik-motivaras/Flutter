import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    Text tittle = Text("Text field Demo");
    AppBar appBar = AppBar(title: tittle, backgroundColor: Colors.lightBlueAccent,);


    TextStyle style = TextStyle(fontSize: 14,color: Colors.indigo,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic);

    OutlineInputBorder border = OutlineInputBorder();
    
    InputDecoration decoration = InputDecoration(border: border,icon:Icon(Icons.smartphone_outlined),labelText: "Mobile No .",hintText: "Enter 10-digit mobile number");

    TextEditingController textEditingController = TextEditingController();

    TextField textField = TextField(keyboardType: TextInputType.phone, controller: textEditingController,style: style,decoration: decoration,);

    Text buttonLabel = Text("Show mobile number");
    ElevatedButton elevatedButton = ElevatedButton(onPressed: (){
      debugPrint(textEditingController.text);
    }, child: buttonLabel);

    Column column = Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [textField,elevatedButton],);

    Container container = Container(alignment: Alignment.center,child: column,);

    Scaffold scaffold = Scaffold(appBar: appBar,body: container,);

    MaterialApp materialApp = MaterialApp(home: scaffold,debugShowCheckedModeBanner: false,);


    return materialApp;
  }
}
