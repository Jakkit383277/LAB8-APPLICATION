import 'package:flutter/material.dart';
import '../basic_dismissible_example.dart';
import '../basic_reorderable_example.dart';
import '../two_way_dismissible.dart';
import '../dismissible_with_confirm.dart';
import '../reorderable_builder_example.dart';
import '../reorderable_dismissible.dart' show ReorderableDismissibleList;
import '../custom_drag_handle.dart';
import '../screens/key_demo_screen.dart';
import '../screens/dismissible_task_list.dart';
import '../screens/music_list_screen.dart';
import 'task_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = [
      {
        'title': 'Task Manager',
        'description': 'แอปหลัก - จัดการงานหลัก',
        'icon': Icons.task_alt,
        'screen': const TaskListScreen(),
      },
      {
        'title': 'Basic Dismissible',
        'description': 'ปาดเพื่อลบรายการพื้นฐาน',
        'icon': Icons.touch_app,
        'screen': const BasicDismissibleExample(),
      },
      {
        'title': 'Two Way Dismissible',
        'description': 'ปาดซ้ายขวา (Archive/Delete)',
        'icon': Icons.swipe,
        'screen': const TwoWayDismissible(),
      },
      {
        'title': 'Dismissible with Confirm',
        'description': 'ปาดพร้อมยืนยันก่อนลบ',
        'icon': Icons.check_circle,
        'screen': const DismissibleWithConfirm(),
      },
      {
        'title': 'Basic Reorderable',
        'description': 'ลากเรียงลำดับรายการ',
        'icon': Icons.sort,
        'screen': const BasicReorderableExample(),
      },
      {
        'title': 'Reorderable Builder',
        'description': 'ลากเรียงลำดับด้วย Builder',
        'icon': Icons.list,
        'screen': const ReorderableBuilderExample(),
      },
      {
        'title': 'Reorderable + Dismissible',
        'description': 'ลากและปาดพร้อมกัน',
        'icon': Icons.format_list_bulleted,
        'screen': const ReorderableDismissibleList(),
      },
      {
        'title': 'Custom Drag Handle',
        'description': 'จับเพื่อลากด้วย Custom Handle',
        'icon': Icons.drag_handle,
        'screen': const CustomDragHandleExample(),
      },
      {
        'title': 'Key Demo',
        'description': 'ตัวอย่างการใช้ Key ที่ถูกต้อง',
        'icon': Icons.vpn_key,
        'screen': const KeyDemoScreen(),
      },
      {
        'title': 'Dismissible Task List',
        'description': 'รายการงานที่สามารถปาดได้',
        'icon': Icons.checklist,
        'screen': const DismissibleTaskList(),
      },
      {
        'title': 'Music Album List',
        'description': 'จัดการรายชื่อเพลง - Spotify Style',
        'icon': Icons.music_note,
        'screen': const MusicListScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Examples'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: examples.length,
        itemBuilder: (context, index) {
          final example = examples[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Card(
              elevation: 2,
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    example['icon'] as IconData,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                title: Text(
                  example['title'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(example['description'] as String),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => example['screen'] as Widget,
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}