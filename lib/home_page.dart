import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  double? _sortTime;
  List<int>? _fullSortedList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Isolate Task")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter number count",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                elevation: 5,
              ),
              onPressed: () async {
                final String input = _controller.text;
                final int? count = int.tryParse(input);
                if (count != null && count > 0) {
                  final (time, fullSortedList) = await compute(
                    _generateAndSort,
                    count,
                  );
                  setState(() {
                    _sortTime = time;
                    _fullSortedList = fullSortedList;
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please enter a positive number")),
                  );
                }
              },
              child: Text("Sort", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            if (_sortTime != null)
              Text("Sorting time: ${_sortTime!.toStringAsFixed(2)} seconds"),
            if (_fullSortedList != null)
              Text(
                "First 10 numbers: ${_fullSortedList!.take(10).toList()}",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 20),
            Lottie.asset("assets/cash.json"),
          ],
        ),
      ),
    );
  }
}

(double, List<int>) _generateAndSort(int count) {
  final random = Random();
  final list = List.generate(count, (_) => random.nextInt(1000000));

  final stopwatch = Stopwatch()..start();
  list.sort();
  stopwatch.stop();

  final double timeInSeconds = stopwatch.elapsedMilliseconds / 1000.0;
  return (timeInSeconds, list);
}
