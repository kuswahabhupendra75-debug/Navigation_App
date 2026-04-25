import 'package:flutter/material.dart';
import 'SecondRoute.dart';

void main() {
  runApp(const MyAppMain());
}

class MyAppMain extends StatelessWidget {
  const MyAppMain({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Navigation App",
      initialRoute: "Home",
      routes: {
        "Home": (context) => const HomePage(),
        "Second": (context) => const SecondRoute(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Route"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                "data:image/jpeg;base64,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",
                height: 400,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text("Go to Second Page"),
                onPressed: () {
                  Navigator.pushNamed(context, 'Second');
                },
              ),

              const SizedBox(height: 40),

              const Text(
                "DEVELOPED BY BHUPENDRA SINH",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
