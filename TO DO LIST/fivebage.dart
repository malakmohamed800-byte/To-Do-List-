import 'package:flutter/material.dart';

class Fivebage extends StatelessWidget {
  const Fivebage({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> menuItems = const [
    {'title': 'New User Sale', 'icon': Icons.local_offer, 'color': Colors.orange},
    {'title': 'Starred Tasks', 'icon': Icons.star, 'color': Colors.amber},
    {'title': 'Category', 'icon': Icons.category, 'color': Colors.green},
    {'title': 'Theme', 'icon': Icons.color_lens, 'color': Colors.purple},
    {'title': 'Widget', 'icon': Icons.widgets, 'color': Colors.blue},
    {'title': 'Donate', 'icon': Icons.volunteer_activism, 'color': Colors.red},
    {'title': 'Family Apps (AD)', 'icon': Icons.apps, 'color': Colors.blueGrey},
    {'title': 'Feedback', 'icon': Icons.feedback, 'color': Colors.teal},
    {'title': 'Follow Us', 'icon': Icons.thumb_up, 'color': Colors.pink},
    {'title': 'FAQ', 'icon': Icons.help, 'color': Colors.indigo},
    {'title': 'Settings', 'icon': Icons.settings, 'color': Colors.grey},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'To-Do List',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: menuItems.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          thickness: 1,
          indent: 72,
          endIndent: 16,
        ),
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: item['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                item['icon'],
                color: item['color'],
                size: 24,
              ),
            ),
            title: Text(
              item['title'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
            ),
            onTap: () {
              // إضافة الإجراءات هنا لكل عنصر
              print('${item['title']} tapped');
              
              // مثال: عرض رسالة عند النقر
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم النقر على: ${item['title']}'),
                  duration: const Duration(milliseconds: 800),
                ),
              );
            },
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          );
        },
      ),
    );
  }
}