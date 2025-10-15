import 'package:flutter/material.dart';

class CustomTextFormFeild extends StatelessWidget {
  const CustomTextFormFeild({
    super.key,
    required this.hintText,
    this.onPressed,
    this.onChanged,
    this.controller,
    this.onSaved,
    required this.icon,
  });

  final String hintText;
  final TextEditingController? controller;
  final IconData icon;
  final void Function()? onPressed;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: TextFormField(
            onSaved: onSaved,

            controller: controller,
            onChanged: onChanged,
            style: const TextStyle(fontSize: 12, color: Colors.black),

            decoration: InputDecoration(
              prefixIcon: IconButton(
                onPressed: onPressed,
                icon: Icon(icon, color: Colors.black),
              ),
              hintText: hintText,
              hintStyle: const TextStyle(color: Colors.black),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: Colors.white),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: Colors.white),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
