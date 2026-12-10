// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';

void main() {
  runApp(
    const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(brightness: Brightness.dark),
      home: MyHomePage(title: 'Calculator_App'),
    ),
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String resultstring = "";
  String Operator = "";

  // iPhone calculator colors
  static const Color darkGrey = Color(0xFF333333);
  static const Color lightGrey = Color(0xFFA5A5A5);
  static const Color orange = Color(0xFFFF9F0A);

  // Number Button
  void handleNumberpressed(String numberAsString) {
    setState(() {
      resultstring += numberAsString;
    });
  }

  // Decimal point
  void handleDecimalpressed() {
    setState(() {
      final current = Operator.isEmpty
          ? resultstring
          : resultstring.substring(resultstring.indexOf(Operator) + 1);

      if (current.contains('.')) return;

      resultstring += current.isEmpty ? '0.' : '.';
    });
  }

  // Operator Button
  void handleOperatorbuttonpressed(String OperatorAsString) {
    setState(() {
      if (resultstring.isNotEmpty && Operator.isEmpty) {
        resultstring += OperatorAsString;
        Operator = OperatorAsString;
      }
    });
  }

  // Clear Button
  void handleclearButtonpressed() {
    setState(() {
      resultstring = '';
      Operator = '';
    });
  }

  // Delete Button
  void handleDeleteButtonpressed() {
    setState(() {
      if (resultstring.isNotEmpty) {
        if (resultstring.endsWith(Operator) && Operator.isNotEmpty) {
          Operator = '';
        }

        resultstring = resultstring.substring(0, resultstring.length - 1);
      }
    });
  }

  // Equal Button
  void handelEqualButtonpressed() {
    setState(() {
      if (Operator.isEmpty) return;

      try {
        int operatorIndex = resultstring.indexOf(Operator);

        if (operatorIndex <= 0 || operatorIndex == resultstring.length - 1) {
          return;
        }

        double left = double.parse(resultstring.substring(0, operatorIndex));
        double right = double.parse(resultstring.substring(operatorIndex + 1));

        double answer = 0;

        switch (Operator) {
          case "+":
            answer = left + right;
            break;

          case "-":
            answer = left - right;
            break;

          case "X":
            answer = left * right;
            break;

          case "/":
            if (right == 0) {
              resultstring = "Error";
              Operator = "";
              return;
            }
            answer = left / right;
            break;
        }

        // Avoid floating point noise like 0.30000000000000004
        answer = double.parse(answer.toStringAsFixed(8));

        resultstring = answer == answer.truncateToDouble()
            ? answer.toInt().toString()
            : answer.toString();

        Operator = '';
      } catch (e) {
        resultstring = "Error";
        Operator = '';
      }
    });
  }

  String get displayText {
    if (resultstring.isEmpty) return "0";
    return resultstring.replaceAll("X", "×").replaceAll("/", "÷");
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.black,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              const double gap = 12;
              final double size = (constraints.maxWidth - gap * 3) / 4;

              return Column(
                children: [
                  // Display
                  Expanded(
                    child: Container(
                      alignment: Alignment.bottomRight,
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          displayText,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 88,
                            fontWeight: FontWeight.w300,
                            color: CupertinoColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Row 1
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      circleButton("C", handleclearButtonpressed,
                          size: size, gap: gap, wide: true,
                          bg: lightGrey, fg: CupertinoColors.black),
                      circleButton(null, handleDeleteButtonpressed,
                          size: size, gap: gap,
                          bg: lightGrey, fg: CupertinoColors.black,
                          icon: CupertinoIcons.delete_left),
                      operatorButton("/", "÷", size, gap),
                    ],
                  ),
                  const SizedBox(height: gap),

                  // Row 2
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      numberButton("7", size, gap),
                      numberButton("8", size, gap),
                      numberButton("9", size, gap),
                      operatorButton("X", "×", size, gap),
                    ],
                  ),
                  const SizedBox(height: gap),

                  // Row 3
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      numberButton("4", size, gap),
                      numberButton("5", size, gap),
                      numberButton("6", size, gap),
                      operatorButton("-", "−", size, gap),
                    ],
                  ),
                  const SizedBox(height: gap),

                  // Row 4
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      numberButton("1", size, gap),
                      numberButton("2", size, gap),
                      numberButton("3", size, gap),
                      operatorButton("+", "+", size, gap),
                    ],
                  ),
                  const SizedBox(height: gap),

                  // Row 5
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      circleButton("0", () => handleNumberpressed("0"),
                          size: size, gap: gap, wide: true,
                          bg: darkGrey, fg: CupertinoColors.white,
                          alignLeft: true),
                      circleButton(".", handleDecimalpressed,
                          size: size, gap: gap,
                          bg: darkGrey, fg: CupertinoColors.white),
                      circleButton("=", handelEqualButtonpressed,
                          size: size, gap: gap,
                          bg: orange, fg: CupertinoColors.white),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget numberButton(String n, double size, double gap) {
    return circleButton(n, () => handleNumberpressed(n),
        size: size, gap: gap, bg: darkGrey, fg: CupertinoColors.white);
  }

  // Orange operator; turns white with orange text while selected (like iPhone)
  Widget operatorButton(String op, String label, double size, double gap) {
    final bool active = Operator == op;
    return circleButton(label, () => handleOperatorbuttonpressed(op),
        size: size, gap: gap,
        bg: active ? CupertinoColors.white : orange,
        fg: active ? orange : CupertinoColors.white);
  }

  // Reusable round button
  Widget circleButton(
    String? text,
    VoidCallback onPressed, {
    required double size,
    required double gap,
    required Color bg,
    required Color fg,
    bool wide = false,
    bool alignLeft = false,
    IconData? icon,
  }) {
    final double width = wide ? size * 2 + gap : size;

    return SizedBox(
      width: width,
      height: size,
      child: CupertinoButton(
        padding: alignLeft
            ? EdgeInsets.only(left: size * 0.38)
            : EdgeInsets.zero,
        alignment: alignLeft ? Alignment.centerLeft : Alignment.center,
        color: bg,
        pressedOpacity: 0.7,
        borderRadius: BorderRadius.circular(size / 2),
        onPressed: onPressed,
        child: icon != null
            ? Icon(icon, color: fg, size: size * 0.4)
            : Text(
                text ?? "",
                style: TextStyle(
                  fontSize: size * 0.45,
                  color: fg,
                  fontWeight: FontWeight.w400,
                ),
              ),
      ),
    );
  }
}