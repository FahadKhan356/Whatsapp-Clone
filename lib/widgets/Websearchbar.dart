import 'package:flutter/material.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class Websearchbar extends StatelessWidget {
  const Websearchbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      height: MediaQuery.of(context).size.height * 0.07,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: dividerColor))),
      child: TextFormField(
        cursorColor: Colors.grey,
        textAlignVertical: TextAlignVertical.bottom,
        style: const TextStyle(color: Colors.grey),
        decoration: InputDecoration(
          filled: true,
          fillColor: searchBarColor,
          prefixIcon: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(
              Icons.search,
              color: Colors.grey,
            ),
          ),
          hintText: 'search or start new chat',
          hintStyle: const TextStyle(fontSize: 18, color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.all(10),
        ),
      ),
    );
  }
}
