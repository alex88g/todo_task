// lib/utils/calendar_slideshow.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarSlideshow extends StatelessWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;

  const CalendarSlideshow({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final ctrl = ScrollController(initialScrollOffset: 64 * 60);

    return Column(
      children: [
        const SizedBox(height: 10),
        Text(
          DateFormat.yMMMM().format(selectedDate),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 20),

        SizedBox(
          height: 90,
          child: ListView.builder(
            controller: ctrl,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: 120,
            itemBuilder: (c, i) {
              final date = DateTime.now().add(Duration(days: i - 60));
              final selected = DateUtils.isSameDay(date, selectedDate);

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 10),
                width: 70,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFFD4CFC7)
                      : const Color(0xFFF4F2EF),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: selected
                        ? Colors.black87
                        : const Color(0xFFD6D3CD),
                  ),
                  boxShadow: selected
                      ? [
                          const BoxShadow(
                            color: Colors.black26,
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          )
                        ]
                      : [],
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onDateSelected(date),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(DateFormat('E').format(date),
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black54)),
                      const SizedBox(height: 6),
                      Text(
                        "${date.day}",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: selected ? Colors.black87 : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
