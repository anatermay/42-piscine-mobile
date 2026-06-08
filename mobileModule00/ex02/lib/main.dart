import 'package:flutter/material.dart';

Color myFirstMainColor = const Color.fromARGB(255, 75, 0, 32);
Color myFirstSecondaryColor = const Color.fromARGB(255, 255, 252, 235);
Color mySecondMainColor = const Color(0xff000000);
Color mySecondSecondaryColor = const Color(0xFFC0C0C0);
void main() => runApp(const Calculator());

//	* * * MY FIRST CALCULATOR APP * * *

class Calculator extends StatelessWidget {
	const Calculator({super.key});

	@override
	Widget build(BuildContext context) {
		return const AppBarApp();
	}
}

//	* * * MY APP BAR * * *

class AppBarApp extends StatelessWidget {
  const AppBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AppBarExample());
  }
}

class AppBarExample extends StatelessWidget {
  const AppBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
				backgroundColor: Colors.green,
      ),
			body: const Center(
				child: Text('This is the body of the app.'),
			),
			bottomNavigationBar: BottomAppBar(
				color: Colors.green,
				child: Container(height: 50.0),
			),
		);
  }
}

//	* * * MY BUTTONS * * *

class MyButtons extends StatelessWidget {
	const MyButtons({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			home: Scaffold(
				body: const MyFirstButton(),
				backgroundColor: const Color(0xFFC0C0C0),
			),
		);
	}
}

class MyFirstButton extends StatefulWidget {
	const MyFirstButton({super.key});

	@override
	State<MyFirstButton> createState() => _MyFirstButtonState();
}

class _MyFirstButtonState extends State<MyFirstButton> {
	@override
	Widget build(BuildContext context) {
		final ButtonStyle style = ElevatedButton.styleFrom(
			textStyle: const TextStyle(fontSize: 20),
			minimumSize: const Size.fromHeight(50),
			backgroundColor: Colors.black,
			foregroundColor: const Color(0xFFC0C0C0),
		);

		return Center(
			child: Column(
				mainAxisSize: .min,
				children: <Widget>[
						const SizedBox(height: 30),
						const Text(
								'Hello, 42 Flutter!',
								style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
						),
					const SizedBox(height: 30),
					ElevatedButton(
						style: style,
						onPressed: () {
							debugPrint('Button pressed');
							// Perform some action
						},
						child: const Text('Click Here'),
					),
				],
			),
		);
	}
}

//	* * * END OF CODE * * *
