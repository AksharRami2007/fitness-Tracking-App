import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:my_fitness/Model/fitness_Model.dart';
import 'package:my_fitness/Screens/addWorkoutScreen.dart';
import 'package:my_fitness/Widget/dashBoard_Card.dart';
import 'package:my_fitness/Widget/periodTab.dart';
import 'package:sizer/sizer.dart';

class Dashboardscreen extends StatefulWidget {
  const Dashboardscreen({super.key});

  @override
  State<Dashboardscreen> createState() => _DashboardscreenState();
}

class _DashboardscreenState extends State<Dashboardscreen> {
  bool isdaily = true;
  Box<FitnessModel> workoutBox = Hive.box<FitnessModel>("fitnessBox");

  double stepsGoal = 10000;
  double exerciseGoal = 5;
  double durationGoal = 60;
  double caloriesGoal = 500;

  List<FitnessModel> getFilteredWorkout() {
    DateTime now = DateTime.now();
    if (isdaily) {
      return workoutBox.values.where((workout) {
        return workout.date.day == now.day &&
            workout.date.month == now.month &&
            workout.date.year == now.year;
      }).toList();
    } else {
      return workoutBox.values.where((workout) {
        return now.difference(workout.date).inDays <= 7;
      }).toList();
    }
  }

  int getTotalSteps(List<FitnessModel> data) {
    int total = 0;
    for (var workout in data) {
      total += workout.step;
    }
    return total;
  }

  int getTotalCalories(List<FitnessModel> data) {
    int total = 0;
    for (var workout in data) {
      total += workout.calories;
    }
    return total;
  }

  int getTotalDuration(List<FitnessModel> data) {
    int total = 0;
    for (var workout in data) {
      total += workout.duration;
    }
    return total;
  }

  int getTotalExercise(List<FitnessModel> data) {
    return data.length;
  }

  @override
  Widget build(BuildContext context) {
    List<FitnessModel> filteredWorkout = getFilteredWorkout();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 7.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Periodtab(
                  title: "Today",
                  isSelected: isdaily,
                  onTap: () {
                    setState(() {
                      isdaily = true;
                    });
                  },
                ),
                SizedBox(width: 3.w),
                Periodtab(
                  title: "Weekly",
                  isSelected: !isdaily,
                  onTap: () {
                    setState(() {
                      isdaily = false;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 5.h),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  DashboardCard(
                    icon: Icons.directions_walk,
                    title: "Steps",
                    progress: getTotalSteps(filteredWorkout) / stepsGoal,
                    value: getTotalSteps(filteredWorkout).toString(),
                  ),
                  DashboardCard(
                    icon: Icons.fitness_center,
                    title: "exercise",
                    progress: getTotalExercise(filteredWorkout) / exerciseGoal,
                    value: getTotalExercise(filteredWorkout).toString(),
                  ),
                  DashboardCard(
                    icon: Icons.timer,
                    title: "Duration",
                    progress: getTotalDuration(filteredWorkout) / durationGoal,
                    value: "${getTotalDuration(filteredWorkout)} min",
                  ),
                  DashboardCard(
                    icon: Icons.local_fire_department,
                    title: "Calories",
                    progress: getTotalCalories(filteredWorkout) / caloriesGoal,
                    value: getTotalCalories(filteredWorkout).toString(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Addworkoutscreen()),
          );
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
