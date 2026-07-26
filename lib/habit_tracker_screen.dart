import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HabitTrackerScreen extends StatefulWidget {
  final String username;

  const HabitTrackerScreen({
    super.key,
    required this.username,
  });

  @override
  State<HabitTrackerScreen> createState() =>
      _HabitTrackerScreenState();
}

class _HabitTrackerScreenState
    extends State<HabitTrackerScreen> {
  Map<String, String> selectedHabitsMap = {};

  Map<String, String> completedHabitsMap = {};

  String name = '';

  @override
  void initState() {
    super.initState();

    name = widget.username;

    selectedHabitsMap = {
      'Workout': '#42A5F5',
      'Meditate': '#66BB6A',
      'Read Book': '#FFA726',
      'Drink Water': '#EF5350',
    };
  }

  Future<void> _saveHabits() async {}

  Color _getColorFromHex(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');

    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }

    return Color(int.parse('0x$hexColor'));
  }

  Color _getHabitColor(
    String habit,
    Map<String, String> habitsMap,
  ) {
    String? colorHex = habitsMap[habit];

    if (colorHex != null) {
      return _getColorFromHex(colorHex);
    }

    return Colors.blue;
  }

  void _openDetailScreen(String habit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          item: {
            'title': habit,
            'description':
                'This habit helps improve your productivity, consistency and wellbeing. Complete it daily to build a stronger routine.',
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        title: Text(
          name,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'To Do 📝',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount:
                  selectedHabitsMap.length,
              itemBuilder: (context, index) {
                String habit =
                    selectedHabitsMap.keys
                        .elementAt(index);

                Color habitColor =
                    _getHabitColor(
                  habit,
                  selectedHabitsMap,
                );

                return Dismissible(
                  key: Key(habit),
                  direction:
                      DismissDirection
                          .endToStart,
                  onDismissed: (direction) {
                    setState(() {
                      String color =
                          selectedHabitsMap
                              .remove(habit)!;

                      completedHabitsMap[
                          habit] = color;

                      _saveHabits();
                    });
                  },
                  background: Container(
                    color: Colors.green,
                    alignment:
                        Alignment.centerRight,
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 20,
                    ),
                    child: const Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .end,
                      children: [
                        Text(
                          'Complete',
                          style: TextStyle(
                            color:
                                Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.check,
                          color:
                              Colors.white,
                        ),
                      ],
                    ),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      _openDetailScreen(
                        habit,
                      );
                    },
                    child: _buildHabitCard(
                      habit,
                      habitColor,
                    ),
                  ),
                );
              },
            ),
          ),

          const Divider(),

          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Done ✅🎉',
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),

          completedHabitsMap.isEmpty
              ? const Padding(
                  padding:
                      EdgeInsets.all(16),
                  child: Text(
                    'Swipe on a habit to mark it complete.',
                  ),
                )
              : Expanded(
                  child:
                      ListView.builder(
                    itemCount:
                        completedHabitsMap
                            .length,
                    itemBuilder:
                        (context, index) {
                      String habit =
                          completedHabitsMap
                              .keys
                              .elementAt(
                                  index);

                      return ListTile(
                        leading:
                            const Icon(
                          Icons
                              .check_circle,
                          color:
                              Colors.green,
                        ),
                        title:
                            Text(habit),
                      );
                    },
                  ),
                ),
        ],
      ),
      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            Colors.blue.shade700,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildHabitCard(
    String title,
    Color color,
  ) {
    return Card(
      color: color,
      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
          15,
        ),
      ),
      child: SizedBox(
        height: 60,
        child: ListTile(
          title: Text(
            title,
            style:
                const TextStyle(
              color: Colors.white,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}