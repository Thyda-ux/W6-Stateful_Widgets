import 'package:flutter/material.dart';

class SelectionWidget extends StatefulWidget {
  const SelectionWidget({super.key});

  @override
  State<SelectionWidget> createState() => _SelectionState();
}

class _SelectionState extends State<SelectionWidget> {
  bool _isSelected = false;

  String get text => _isSelected ? "Selected" : "Not Selected";
  Color get textColor => _isSelected ? Colors.white : Colors.black;
  Color get backgroundColor => _isSelected ? Colors.blue[500]! : Colors.blue[50]!;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
      ),
      onPressed: () {
        setState(() {
          _isSelected = !_isSelected;
        });
      },
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: 20,
          ),
        ),
      ),
    ),
    );
  }
}