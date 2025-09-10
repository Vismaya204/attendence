import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

Future<void> addStudent({
  required String name,
  required String email,
  required String phoneno,
  required bool isPresent,
  required BuildContext context,
}) async {
  try {
    DocumentReference docRef = await FirebaseFirestore.instance.collection("datas").add({
      "Name": name,
      "Email": email,
      "Phoneno": phoneno,
      "IsPresent": isPresent,
    });

    await docRef.update({"id": docRef.id}); 

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Student added successfully")),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: ${e.toString()}")),
    );
  }
}

Stream<QuerySnapshot> getStudents() {
  return FirebaseFirestore.instance.collection("datas").snapshots();
}

Future<void> updateAttendance(String docId, bool isPresent) async {
  await FirebaseFirestore.instance
      .collection("datas")
      .doc(docId)
      .update({"IsPresent": isPresent});
}