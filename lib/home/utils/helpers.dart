import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Helpers {
  static List<Color> getStatusColors(String status) {
    switch (status) {
      case 'PROCESSING':
        return [
          const Color.fromRGBO(85, 33, 181, 1),
          const Color.fromRGBO(237, 235, 254, 1)
        ];
      case 'CANCELLED':
        return [
          const Color.fromRGBO(155, 28, 28, 1),
          const Color.fromRGBO(253, 232, 232, 1)
        ];
      default:
        return [
          const Color.fromRGBO(3, 84, 63, 1),
          const Color.fromRGBO(222, 247, 236, 1)
        ];
    }
  }

  static String formatDateTime(String isoString) {
    DateTime dateTime = DateTime.parse(isoString);
    DateFormat formatter = DateFormat('MMM dd, yyyy, hh:mm a');
    return formatter.format(dateTime.toLocal());
  }

  static GestureDetector filePicker(
      {required String title, void Function()? onTap, isSelected = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(55, 65, 81, 1),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
            ),
          ],
        ),
      ),
    );
  }
}
