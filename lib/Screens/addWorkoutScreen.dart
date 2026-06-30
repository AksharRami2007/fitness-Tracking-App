import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:my_fitness/Model/fitness_Model.dart';
import 'package:sizer/sizer.dart';

class Addworkoutscreen extends StatefulWidget {
  const Addworkoutscreen({super.key});

  @override
  State<Addworkoutscreen> createState() => _AddworkoutscreenState();
}

class _AddworkoutscreenState extends State<Addworkoutscreen> {
  TextEditingController stepsController = TextEditingController();
  TextEditingController exerciseController = TextEditingController();
  TextEditingController durationController = TextEditingController();
  TextEditingController caloriesController = TextEditingController();

  Box<FitnessModel> workoutBox = Hive.box<FitnessModel>("fitnessBox");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text('Add Workout Details'),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              SizedBox(height: 3.h),
              TextField(
                controller: stepsController,
                decoration: InputDecoration(
                  hintText: 'Steps',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: exerciseController,
                decoration: InputDecoration(
                  hintText: 'Exercise',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: durationController,
                decoration: InputDecoration(
                  hintText: 'Duration',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              TextField(
                controller: caloriesController,
                decoration: InputDecoration(
                  hintText: 'Calories',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 3.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    onPressed: () {
                      FitnessModel workout = FitnessModel(
                        exersice: int.parse(exerciseController.text),
                        duration: int.parse(durationController.text),
                        step: int.parse(stepsController.text),
                        calories: int.parse(caloriesController.text),
                        date: DateTime.now(),
                      );
                      workoutBox.add(workout);
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Save',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
