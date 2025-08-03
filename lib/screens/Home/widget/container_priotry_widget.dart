import 'package:flutter/material.dart';


class containerPriotryWidget extends StatelessWidget {
  const containerPriotryWidget({
    super.key,
    this.isSelected = false,
    required this.index,
    this.onTap,
  });

  final bool isSelected;
  final int index;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xff5F33E1) : Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: isSelected
              ? null
              : Border.all(color: Color(0xff6E6A7C), width: 1.3),
        ),
        child: Column(
          children: [
            Icon(
              Icons.flag,
              size: 25,
              color: isSelected ? Color(0xff5F33E1) : Colors.white,
            ),

            Text(
              "$index",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: isSelected ? Color(0xffFFFFFF) : Color(0xff24252C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
