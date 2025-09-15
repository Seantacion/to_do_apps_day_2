import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool isChecked = false;

  final List<Map<String, String>> items = [
    {
      "title": "Fitness",
      "subtitle": "Exercise and gym",
      "time": "06:00 - 07:30",
    },
    {
      "title": "Breakfast",
      "subtitle": "Healthy meal time",
      "time": "07:30 - 08:00",
    },
    {
      "title": "Work",
      "subtitle": "Focus time for coding",
      "time": "09:00 - 12:00",
    },
    {
      "title": "Lunch",
      "subtitle": "Break and recharge",
      "time": "12:00 - 13:00",
    },
    {
      "title": "Evening Run",
      "subtitle": "Jogging 5 km",
      "time": "17:30 - 18:30",
    },
    {
      "title": "Reading",
      "subtitle": "Relax before bed",
      "time": "21:00 - 22:00",
    },
  ];

  late List<bool> isCheckedList;

  @override
  void initState() {
    super.initState();
    isCheckedList = List.generate(items.length, (_) => false);
  }

  bool isWithinTimeRange(String timeRange) {
    final parts = timeRange.split('-');
    final startStr = parts[0].trim();
    final endStr = parts[1].trim();

    final now = DateTime.now();
    final today = DateFormat("yyyy-MM-dd").format(now);

    final startTime = DateFormat("yyyy-MM-dd HH:mm").parse("$today $startStr");
    final endTime = DateFormat("yyyy-MM-dd HH:mm").parse("$today $endStr");

    return now.isAfter(startTime) && now.isBefore(endTime);
  }

  final List<DateTime> days = List.generate(
    6,
    (index) => DateTime.now().add(Duration(days: index)),
  );

  static const List<String> weekdayShort = [
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat",
    "Sun",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        title: const Text(
          '13 Sept',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: const Icon(Icons.menu, color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.timer_outlined, color: Colors.white),
            onPressed: () {
              // Action for search button
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              height: 150,
              width: MediaQuery.of(context).size.width,
              color: Colors.deepPurpleAccent,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 14.0,
                  left: 20.0,
                  right: 20.0,
                  bottom: 30.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Today',
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                        Text(
                          '6 Tasks',
                          style: TextStyle(fontSize: 14, color: Colors.white),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/add');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: TextStyle(color: Colors.deepPurpleAccent),
                      ),
                      child: Text("Add New"),
                    ),
                  ],
                ),
              ),
            ),
            // Body
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(50)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Card
                    SizedBox(
                      height:
                          MediaQuery.of(context).size.height *
                          0.08, // tinggi tetap supaya tidak overflow
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: days.length,
                        padding: const EdgeInsets.only(left: 4),
                        itemBuilder: (context, index) {
                          final day = days[index];
                          final dateNumber = day.day.toString(); // contoh: 13
                          final dayName =
                              weekdayShort[day.weekday - 1]; // contoh: Sat

                          final isToday =
                              DateTime.now().day == day.day &&
                              DateTime.now().month == day.month &&
                              DateTime.now().year == day.year;

                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isToday
                                    ? Colors
                                          .deepPurpleAccent // warna solid untuk hari ini
                                    : Colors.deepPurpleAccent.shade100
                                          .withOpacity(0.5),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    spreadRadius: 1,
                                    blurRadius: 3,
                                    offset: const Offset(1, 1),
                                  ),
                                ],
                              ),
                              width: MediaQuery.of(context).size.width * 0.2,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    dateNumber,
                                    style: TextStyle(
                                      color: isToday
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    dayName,
                                    style: TextStyle(
                                      color: isToday
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w300,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 20),
                    // Tasks
                    Text(
                      "My Tasks",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 20),
                    // Tasks Card
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final inRange = isWithinTimeRange(item["time"]!);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: inRange
                                ? Colors
                                      .deepPurpleAccent // warna solid jika sesuai jam
                                : Colors.deepPurpleAccent.shade100.withOpacity(
                                    0.5,
                                  ), // warna shade jika di luar jam
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                          child: CheckboxListTile(
                            value: isCheckedList[index],
                            activeColor: inRange
                                ? Colors.white
                                : Colors.deepPurpleAccent,
                            checkColor: inRange
                                ? Colors.deepPurpleAccent
                                : Colors.white,
                            side: BorderSide(
                              color: inRange
                                  ? Colors.white
                                  : Colors.deepPurpleAccent,
                              width: 2,
                            ),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["title"]!,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: inRange
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                                Text(
                                  item["subtitle"]!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: inRange
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            secondary: Text(
                              item["time"]!,
                              style: TextStyle(
                                color: inRange ? Colors.white : Colors.black,
                              ),
                            ),
                            onChanged: (val) {
                              setState(() => isCheckedList[index] = val!);
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
