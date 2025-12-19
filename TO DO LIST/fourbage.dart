import 'package:flutter/material.dart';

class Fourbage extends StatelessWidget {
  const Fourbage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 147, 169, 218),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عنوان الشهر
                const Text(
                  'NOV, 2022',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                
                // جدول التقويم
                _buildCalendarTable(),
                const SizedBox(height: 30),
                
                // عنوان قائمة المهام
                const Text(
                  'Supermarket shopping list.',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                
                // قائمة المهام
                _buildTaskList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة لبناء جدول التقويم
  Widget _buildCalendarTable() {
    // أيام الأسبوع
    List<String> weekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    
    // بيانات التقويم لشهر نوفمبر 2022
    List<List<Map<String, dynamic>>> calendarData = [
      [
        {'day': '25', 'isCurrentMonth': false},
        {'day': '26', 'isCurrentMonth': false},
        {'day': '27', 'isCurrentMonth': false},
        {'day': '28', 'isCurrentMonth': false},
        {'day': '29', 'isCurrentMonth': false},
        {'day': '30', 'isCurrentMonth': false},
        {'day': '1', 'isCurrentMonth': true},
      ],
      [
        {'day': '2', 'isCurrentMonth': true},
        {'day': '3', 'isCurrentMonth': true},
        {'day': '4', 'isCurrentMonth': true},
        {'day': '5', 'isCurrentMonth': true},
        {'day': '6', 'isCurrentMonth': true},
        {'day': '7', 'isCurrentMonth': true},
        {'day': '8', 'isCurrentMonth': true},
      ],
      [
        {'day': '9', 'isCurrentMonth': true},
        {'day': '10', 'isCurrentMonth': true},
        {'day': '11', 'isCurrentMonth': true},
        {'day': '12', 'isCurrentMonth': true},
        {'day': '13', 'isCurrentMonth': true},
        {'day': '14', 'isCurrentMonth': true},
        {'day': '15', 'isCurrentMonth': true},
      ],
      [
        {'day': '16', 'isCurrentMonth': true},
        {'day': '17', 'isCurrentMonth': true},
        {'day': '18', 'isCurrentMonth': true},
        {'day': '19', 'isCurrentMonth': true},
        {'day': '20', 'isCurrentMonth': true},
        {'day': '21', 'isCurrentMonth': true},
        {'day': '22', 'isCurrentMonth': true},
      ],
      [
        {'day': '23', 'isCurrentMonth': true},
        {'day': '24', 'isCurrentMonth': true},
        {'day': '25', 'isCurrentMonth': true},
        {'day': '26', 'isCurrentMonth': true},
        {'day': '27', 'isCurrentMonth': true},
        {'day': '28', 'isCurrentMonth': true},
        {'day': '29', 'isCurrentMonth': true},
      ],
      [
        {'day': '30', 'isCurrentMonth': true},
        {'day': '31', 'isCurrentMonth': true},
        {'day': '1', 'isCurrentMonth': false},
        {'day': '2', 'isCurrentMonth': false},
        {'day': '3', 'isCurrentMonth': false},
        {'day': '4', 'isCurrentMonth': false},
        {'day': '5', 'isCurrentMonth': false},
      ],
    ];

    return Table(
      border: TableBorder.all(
        color: const Color.fromARGB(255, 119, 159, 205),
        width: 1.0,
      ),
      children: [
        TableRow(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 83, 148, 212),
          ),
          children: weekDays.map((day) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Text(
                day,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF555555),
                ),
              ),
            );
          }).toList(),
        ),
        
        ...calendarData.map((week) {
          return TableRow(
            children: week.map((dayData) {
              return Container(
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color.fromARGB(255, 45, 96, 179),
                    width: 0.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    dayData['day'],
                    style: TextStyle(
                      fontSize: 16,
                      color: dayData['isCurrentMonth'] 
                          ? Colors.black 
                          : const Color(0xFFAAAAAA),
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ],
    );
  }

  // دالة لبناء قائمة المهام
  Widget _buildTaskList() {
    return Column(
      children: [
        _buildTaskItem(
          time: '12:30',
          hasTime: true,
          text: 'Supermarket shopping list.',
        ),
        const SizedBox(height: 16),
        
        _buildTaskItem(
          time: '14:45',
          hasTime: true,
          text: 'Send Email to Tim.',
        ),
        const SizedBox(height: 16),
        
        _buildTaskItem(
          hasTime: false,
          text: 'Have a glass of water.',
        ),
      ],
    );
  }

  // دالة لبناء عنصر المهمة الواحدة
  Widget _buildTaskItem({
    required String text,
    String? time,
    required bool hasTime,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 89, 92, 192),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color.fromARGB(255, 102, 136, 220),
          width: 1.0,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color.fromARGB(255, 102, 142, 221),
                width: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
          
          if (hasTime) ...[
            const Icon(
              Icons.access_time,
              size: 16,
              color: Color(0xFF666666),
            ),
            const SizedBox(width: 6),
            Text(
              time!,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(width: 6),
          ],
          
          const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: Color(0xFF999999),
          ),
        ],
      ),
    );
  }
}