
// Add the following two dependencies to pubspec.yaml:
// firebase_core
// cloud_firestore

import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async
{
  // Initialize the Firebase app
  await Firebase.initializeApp(options:DefaultFirebaseOptions.web);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget
{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context)
  {
    //Create a Stream
    Stream<QuerySnapshot> stream = FirebaseFirestore.instance.collection("books").snapshots();

    //Create a StreamBuilder
    StreamBuilder streamBuilder = StreamBuilder<QuerySnapshot>(stream: stream,
        builder:(context,snapshot)
        {

           // Get no. of documents i.e. no. of records in the snapshot
           var count=0;
            if(snapshot.data!=null)
              {
                count = snapshot.data!.docs.length;
              }

            //Creating a ListView to display the data on the screen.
            ListView listView = ListView.builder(itemCount:count, itemBuilder:(context,index)
            {
              // Create a DocumentSnapshot i.e. get data one record at a time.
              DocumentSnapshot document = snapshot.data!.docs[index];

              String title="";
              double price=0.0;

              // Get data from the document
              title = document["title"];
              price = document["price"];

              //Show title, author and price using ListTile
              ListTile listTile = ListTile(title:Text("$title"),subtitle:Text("@ $price"),trailing:IconButton(onPressed:()
              async {

                //Get id of the document
                var documentId = document.id;

                // Delete the document from database using delete()
                await FirebaseFirestore.instance.collection("books").doc(documentId).delete();

              } ,icon:Icon(Icons.delete_forever)));

              return listTile;

            });

            return listView;

    });

    AppBar appBar = AppBar(title:Text("Database Connectivity-Retrieving data..."),backgroundColor:Colors.amber);
    Center center = Center(child:streamBuilder);
    Scaffold scaffold = Scaffold(body:center,appBar: appBar,);
    MaterialApp materialApp = MaterialApp(home: scaffold,debugShowCheckedModeBanner: false);
    return materialApp;
  }
}
