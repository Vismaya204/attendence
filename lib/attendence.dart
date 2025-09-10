import 'package:attendence/service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Attendence extends StatefulWidget {
  const Attendence({super.key});

  @override
  State<Attendence> createState() => _AttendenceState();
}

class _AttendenceState extends State<Attendence> {
  @override
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phoneno = TextEditingController();
  final formkey = GlobalKey<FormState>();
  bool isPresent = true;


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Attendence",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                content: Column(mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 10),

                    TextFormField(
                      controller: name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "name is rquired";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: email,

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "email is required";
                        }
                        if (value!.contains("@")) {
                          return "invalid";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: phoneno,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "phone number is required";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Phone no",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: () {
                        addStudent(
                          name: name.text,
                          email: email.text,
                          phoneno: phoneno.text,
                          isPresent: isPresent,
                          context: context,
                        );
                      },
                      child: Text("Add student"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: CircleAvatar(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: Icon(Icons.add),
        ),
      ),
     body: StreamBuilder(
  stream: getStudents(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) {
      return Center(child: CircularProgressIndicator());
    }

    final studentdata = snapshot.data!.docs;

    return ListView.builder(
      itemCount: studentdata.length,
      itemBuilder: (context, index) {
        final data = studentdata[index].data() as Map<String, dynamic>;
        final status = data["IsPresent"] as bool? ?? false;
        final docId = studentdata[index].id;

        return ListTile(
          title: Text(data["Name"] ?? ""),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data["Email"] ?? ""),
              Text(data["Phoneno"] ?? ""),
              Text(
                status ? "Present" : "Absent",
                style: TextStyle(
                  color: status ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [              
              Switch(
                value: status,
                onChanged: (value) {
                  updateAttendance(docId, value);
                },
                activeColor: Colors.green,
                inactiveThumbColor: Colors.red,
              ),
            ],
          ),
        );
      },
    );
  },
),
    );
  }
}
