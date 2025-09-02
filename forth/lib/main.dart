import 'package:flutter/material.dart';

void main() {
  runApp(const ForthProject());
}

ValueNotifier<int> teamAPoint = ValueNotifier(0);
ValueNotifier<int> teamBPoint = ValueNotifier(0);
double fontSize = 250;
double sizeA() => teamAPoint.value < 10 ? 250 : 150;
double sizeB() => teamBPoint.value < 10 ? 250 : 150;

class ForthProject extends StatelessWidget {
  const ForthProject({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFFF9800),
          title: const Text(
            'Points Counter',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: NumberWidget(
                    counter: sizeA,
                    number: teamAPoint,
                    text: 'Team A',
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 50),
                  child: SizedBox(
                    height: 500,
                    child: VerticalDivider(
                      color: Colors.grey,
                      thickness: 2,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: NumberWidget(
                    counter: sizeB,
                    number: teamBPoint,
                    text: 'Team B',
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: ElevatedButton(
                onPressed: () {
                  fontSize = 250;
                  teamAPoint.value = 0;
                  teamBPoint.value = 0;
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9800),
                  minimumSize: const Size(200, 45),
                ),
                child: const Text(
                  'Reset',
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NumberWidget extends StatelessWidget {
  const NumberWidget({
    super.key,
    required this.text,
    required this.number,
    required this.counter,
  });
  final String text;
  final ValueNotifier<int> number;
  final double Function() counter;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 40,
            fontFamily: 'Ubuntu',
          ),
        ),
        SizedBox(
          height: 330,
          width: 185,
          child: Center(
            child: ValueListenableBuilder(
              valueListenable: number,
              builder: (context, value, child) => Text(
                value.toString(),
                style: TextStyle(
                  fontSize: fontSize,
                ),
              ),
            ),
          ),
        ),
        CustumButton(
          onPressed: () {
            number.value++;
            fontSize = counter();
          },
          text: 'Add 1 Point',
        ),
        CustumButton(
          onPressed: () {
            number.value += 2;
            fontSize = counter();
          },
          text: 'Add 2 Point',
        ),
        CustumButton(
          onPressed: () {
            number.value += 3;
            fontSize = counter();
          },
          text: 'Add 3 Point',
        ),
      ],
    );
  }
}

class CustumButton extends StatelessWidget {
  const CustumButton({
    super.key,
    required this.text,
    required this.onPressed,
  });
  final String text;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: const ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Color(0xFFFF9800)),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black),
      ),
    );
  }
}
