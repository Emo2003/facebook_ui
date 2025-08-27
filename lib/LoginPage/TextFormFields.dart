import 'package:flutter/material.dart';

class TextFormFields extends StatefulWidget {
  final String hintText;
  final Icon? icon;
  final bool isPassword;
  final EdgeInsets padding;
  const TextFormFields({super.key , required this.hintText , this.icon , this.isPassword =false , required this.padding});

  @override
  State<TextFormFields> createState() => _TextFormFieldsState();
}

class _TextFormFieldsState extends State<TextFormFields> {
  bool text = true;
  final RegExp emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
  final RegExp passwordRegex =
  RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$');

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: widget.padding,
      child: TextFormField(
        obscureText: widget.isPassword? text: false,
        decoration: InputDecoration(
          fillColor: Color(0xffdcd8d8),
          filled: true,
          hintText: widget.hintText ,
          hintStyle: const TextStyle(
              color: Color(0xff898F9C),
              fontSize: 16,
              fontWeight: FontWeight.w400),
          suffixIcon:widget.isPassword? IconButton(
            onPressed: () {
              setState(() {
                text = !text;
              });
            },
            icon: Icon(
                text ? Icons.visibility_off : Icons.visibility),
          ):null ,
          enabledBorder:const  OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff898F9C), width: 1),
              borderRadius: BorderRadius.all(Radius.circular(16))),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff898F9C), width: 1),
              borderRadius: BorderRadius.all(Radius.circular(16))),
        ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return widget.isPassword ? "Invalid Password" : "Invalid Email";
            }

            if (widget.isPassword) {
              if (!passwordRegex.hasMatch(value)) {
                return "Password should contain special character";
              }
            }

            else {
              if (!emailRegex.hasMatch(value)) {
                return "Invalid Email";
              }
            }

            return null;
          },

      ),
    );
  }
}
