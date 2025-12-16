import 'package:flutter/material.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController controller = TextEditingController();
  String? errorText;
  double result = 0;

  void convert() {
    final text = controller.text.trim();

    if (text.isEmpty) {
      errorText = "Field is empty!!";
      result = 0;
    } else {
      final value = double.tryParse(text);
      if (value == null) {
        errorText = "Enter a valid number";
        result = 0;
      } else {
        errorText = null;
        result = value * 121.64; // example rate
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: const Text("Converter"),
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          height: 500,
          child: Card(
            color: Colors.blueGrey.shade800,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("USD ", style: TextStyle(fontSize: 20)),
                    Icon(Icons.swap_horiz),
                    Text(" BDT", style: TextStyle(fontSize: 20)),
                  ],
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: TextField(
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    controller: controller,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.monetization_on),
                      labelText: "Amount",
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                      ),
                      errorText: errorText,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: convert,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Convert"),
                ),
                const SizedBox(height: 20),
                Text(
                  "BDT $result",
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
