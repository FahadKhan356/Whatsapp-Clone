import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class BottommessageBar extends StatelessWidget {
  const BottommessageBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: MediaQuery.of(context).size.height * 0.074,
        width: double.infinity,
        decoration: BoxDecoration(
          color: dividerColor,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              const Icon(
                Icons.emoji_emotions_outlined,
                color: Colors.grey,
              ),
              const Icon(
                Icons.attach_file,
                color: Colors.grey,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: searchBarColor,
                      hintText: "Type a message",
                      hintStyle: const TextStyle(color: Colors.white),
                      border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(20)),
                      contentPadding: const EdgeInsets.only(top: 10, left: 10),
                    ),
                  ),
                ),
              ),
              const Icon(
                Icons.mic,
                color: Colors.grey,
              ),
            ],
          ),
        ));
  }
}
