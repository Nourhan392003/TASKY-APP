// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:tasky_app/widgets/material_button.dart';

import 'container_priotry_widget.dart';

class AlertDialogWidget extends StatefulWidget {
  const AlertDialogWidget({
    super.key,
    required this.onSelected,
  });
final void Function(int) onSelected;
  @override
  State<AlertDialogWidget> createState() => _AlertDialogWidgetState();
}

class _AlertDialogWidgetState extends State<AlertDialogWidget> {
  List<int> indexDataNumber = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Task Priority",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xff24252C),
            ),
          ),
          Divider(color: Color(0xff979797)),

          SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: indexDataNumber
                .map((index) => containerPriotryWidget(
                  
                  index: index,
                  isSelected: selectedIndex == index,
                  onTap: () {
                    log(index.toString());
                    selectedIndex = index;
                    setState(() {});
                  },
                  ))
                .toList(),
          ),
        ],
      ),
      actions: [
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: materialButtonWidget(
                onPressed: () {
                  widget.onSelected(selectedIndex);
                  Navigator.pop(context);
                },
                title: 'Save',
              ),
            ),
            Expanded(
              child: materialButtonWidget(
                onPressed: () {
                  Navigator.pop(context);
                },
                title: 'Cancel',
                colorBg: Colors.transparent,
                textColor: Color(0xff5F33E1),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
