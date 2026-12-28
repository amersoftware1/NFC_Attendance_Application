import 'package:flutter/material.dart';

class StudentsCounter extends StatefulWidget {
  const new({super.key});

  @override
  State<StudentsCounter> createState() => _StudentsCounterState();
}

class _StudentsCounterState extends State<StudentsCounter> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      children: [
        CustomContainer(),
        Spacer(),
        CustomContainer(),
        Spacer(),
        CustomContainer(),
      ],
    );
  }
}

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: 111,
      decoration: BoxDecoration(
        borderRadius: .circular(18),
        border: Border.all(color: const Color.fromARGB(96, 43, 42, 42)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Center(
          child: Column(
            mainAxisSize: .min,
            children: [Text("X"), Text("Word")],
          ),
        ),
      ),
    );
  }
}
