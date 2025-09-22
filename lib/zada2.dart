import 'package:flutter/material.dart';
import 'dart:math';
import 'app_drawer.dart';



class Zada2 extends StatefulWidget {
  const Zada2({Key? key}) : super(key: key);

  @override
  _Zada2State createState() => _Zada2State();
}

class _Zada2State extends State<Zada2> {
  final TextEditingController xController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  String result ="";

  void calculate() {
    final inputText = xController.text.trim();
    final parts = inputText.split(',');
    final numbers = parts
        .map((e) => double.tryParse(e))
        .take(6)
        .where((e) => e != null)
        .cast<double>()
        .toList();

    String result = '';

    double kut1=numbers[0];
    double masa1=numbers[1];
    double ko1=numbers[2];
    double kut2=numbers[3];
    double masa2=numbers[4];
    double ko2=numbers[5];

    double kut1x=(pi/180)*kut1;
    double kut2x=(pi/180)*kut2;

    double g=9.81;

    double K1=masa1*g*sin(kut1x);
    double K2=masa1*g*ko1*cos(kut1x);
    double V1=masa2*g*sin(kut2x);
    double V2=masa2*g*ko2*cos(kut2x);

    double a1=masa1*g*(sin(kut1x)-ko1*cos(kut1x));
    double a2=masa2*g*(sin(kut2x)-ko1*cos(kut2x));

    double a11=K1+K2;
    double a22=V1+V2;

    double ax=0.0;
    double ay=0.0;


    double TT1=(K1-K2-V1-V2);
    double TT2=(V1-V2-K1-K2);
  
      // ax=(K1-K2-V1-V2);
      // ay=(V1-V2-K1-K2);

    double a=0.0;
    double T=0.0;

    if(TT1<0.0 && TT2<0.0) {
      a=0.0;
    } else if (TT1>=TT2) {
      a=TT1/(masa1+masa2);
      T=K1-K2-masa1*a;
    } else {
      a=TT2/(masa1+masa2);
      T=V1-V2-masa2*a;
    }


    result="kut1=$kut1\n"
            "kut1x=$kut1x\n"
            "masa1=$masa1\n"
            "ko1=$ko1\n"
            "kut2=$kut2\n"
            "kut2x=$kut2x\n"
            "masa2=$masa2\n"
            "ko2=$ko2\n"
            "a1=$a1 a2=$a2\n"
            "a11=$a11 a22=$a22\n"
            "-------------------"
            "K1=$K1\n" 
            "K2=$K2\n"
            "V1=$V1\n" 
            "V2=$V2\n"
            "-------------------"
            "TT1=$TT1\n"
            "TT2=$TT2\n"
            "a=$a\n"
            "T=$T\n";



    setState(() {
      messageController.text = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zadatak 2'),
        backgroundColor: Color.fromRGBO(127,127,127,.5), // RGB for Material Blue
        ),
      drawer: AppDrawer(),
      body: Align(
        alignment:Alignment.topCenter,
        child: Padding(
    padding: const EdgeInsets.only(top: 10),
        
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color:Color.fromRGBO(0,255,255,1),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Kosina s kutem a1 masa m1 i trenjem suprotno"
                " isto kutem a2,m2,ko2 \n "
                "Unesi 30,2,.1,45,2,.1",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              Container(
                
                    height: 50, // Set your desired height here
                    child: TextField(
                        controller: xController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                        hintText: "Unesi 30 2 .1 45 .1 45",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                        ),
                        ),
                    ),
                    ),

          
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                   // onPressed: calculateSinCos,
                  onPressed: () {
                      FocusScope.of(context).unfocus(); // Dismiss keyboard
                       calculate(); // Perform calculation
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Izracunaj",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height:20),

            Container(
                height: 250, // Adjust height for 5 rows (approx 30px each)
                child: SingleChildScrollView(
                    child: TextField(
                    controller: messageController,
                    minLines: 9,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Output',
                    ),
                    ),
                ),
                ),

            ],
          ),
        ),
      ),),
    );
  }  
}
