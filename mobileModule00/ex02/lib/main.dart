import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

//	* * * MY COLORS	* * *

Color specialCases = Colors.red;
Color myFirstMainColor = const Color.fromARGB(255, 40, 0, 17);
Color myFirstSecondaryColor = const Color.fromARGB(255, 255, 252, 235);
Color mySecondMainColor = const Color(0xff000000);
Color mySecondSecondaryColor = const Color(0xFFC0C0C0);

//	* * * MY FIRST CALCULATOR APP * * *

class Calculator extends StatefulWidget {
	const Calculator({super.key});

	@override
	State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
	String	expression = "0";
	String	result = "0";

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			home : Scaffold(
				appBar:  AppBar(
					title: Text('Calculator',
					style : GoogleFonts.vt323(fontSize: 42, fontWeight: FontWeight.bold, color: myFirstMainColor, wordSpacing: 1)),
					backgroundColor: myFirstSecondaryColor,
					centerTitle: true,
				),
				body: Column(
					children: <Widget>[
						Container(
							alignment: Alignment.topRight,
							height: MediaQuery.of(context).size.height * 0.24,
							padding: EdgeInsets.all(16.0),
							color: mySecondSecondaryColor,
							child: Column(
								children: [
									Text(expression, style: GoogleFonts.pixelifySans(color: mySecondMainColor, fontSize: 42)),
									SizedBox(height: 42),
									Text(result, style: GoogleFonts.pixelifySans(color: mySecondMainColor, fontSize: 42, fontWeight: FontWeight.bold)),
								]
							),
						),
					]
				)
			),
		);
	}
}

//	* * *	MY BUTTONS	* * *

//	Button Parser

//	Button Builder

//	* * *	MAIN		* * *

void main() => runApp(const Calculator());

//	* * * * * * * * * *	* * *
//	* * *	END OF CODE	* * *
