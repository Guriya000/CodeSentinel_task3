import 'package:flutter/material.dart';
import 'package:task_3/screens/outputscreen.dart';

class Inputscreen extends StatefulWidget {
  const Inputscreen({super.key});

  @override
  State<Inputscreen> createState() => _InputscreenState();
}

class _InputscreenState extends State<Inputscreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController departmentController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    departmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              height: 150,
              width: 250,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(100),
                ),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Student Information',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '(Input Screen)',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            right: 20,
            left: 20,
            top: 200,
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                label: const Text('Enter your name'),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.deepPurple, fontSize: 14),
                hintStyle: TextStyle(color: Colors.deepPurple),
              ),
            ),
          ),
          Positioned(
            right: 20,
            left: 20,
            top: 270,
            child: TextField(
              controller: ageController,
              decoration: InputDecoration(
                label: const Text('Enter your age'),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.deepPurple, fontSize: 14),
                hintStyle: TextStyle(color: Colors.deepPurple),
              ),
            ),
          ),
          Positioned(
            right: 20,
            left: 20,
            top: 340,
            child: TextField(
              controller: departmentController,
              decoration: InputDecoration(
                label: const Text('Enter your Department'),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.deepPurple, fontSize: 14),
                hintStyle: TextStyle(color: Colors.deepPurple),
              ),
            ),
          ),
          Positioned(
            right: 20,
            left: 20,
            top: 410,
            child: GestureDetector(
              child: Container(
                height: 45,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    colors: [Colors.deepOrange, Colors.deepPurple, Colors.pink],
                    transform: GradientRotation(0.5),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Submit",
                    style: TextStyle(
                      color: Colors.white,
                      letterSpacing: 1,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Outputscreen(
                      name: nameController.text,
                      age: int.parse(ageController.text),
                      department: departmentController.text,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
