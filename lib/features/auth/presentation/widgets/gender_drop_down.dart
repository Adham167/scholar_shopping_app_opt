import 'package:flutter/material.dart';

class GenderDropDown extends StatefulWidget {
  const GenderDropDown({super.key});

  @override
  State<GenderDropDown> createState() => _GenderDropDownState();
}

class _GenderDropDownState extends State<GenderDropDown> {
  String? gender;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: gender,
      decoration: const InputDecoration(
        labelText: "Gender",
        border: OutlineInputBorder(),
      ),
      hint: const Text("Select Gender"),
      icon: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Transform.rotate(
          angle: -1.5708,
          child: Icon(Icons.arrow_back_ios),
        ),
      ),
      items: const [
        DropdownMenuItem(value: "Male", child: Text("Male")),
        DropdownMenuItem(value: "Female", child: Text("Female")),
      ],
      onChanged: (value) {
        setState(() {
          gender = value;
        });
      },
      validator: (value) {
        if (value == null) {
          return "Please select your gender";
        }
        return null;
      },
    );
  }
}
