import 'package:flutter/material.dart';
import 'dart:math';
import 'app_drawer.dart';



class Zada3 extends StatefulWidget {
  const Zada3({Key? key}) : super(key: key);

  @override
  _Zada3State createState() => _Zada3State();
}

class _Zada3State extends State<Zada3> {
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

    double a=numbers[0];
    double b=numbers[1];
    double c=numbers[2];
    double f1=numbers[3];
    double f2=numbers[4];

    double aa=atan(b/a);
    double bb=atan(c/a);

    double k1=aa*(180/pi);
    double k2=bb*(180/pi);

    double Rb=(f1+f2*3)/4;
    double Ra=(f1+f2)-Rb;

    double S1=-Ra/sin(aa);

    double S2=-S1*cos(aa);

    double S6=S2;
    double S3=0;
    double S11;

    if(S1<0) { S11=-S1; } else { S11=S1;}

    double S5=-(S11*(cos(aa)/cos(bb))+(f1-S11*sin(aa))/sin(bb))/(cos(aa)/cos(bb)+sin(aa)/sin(bb));

    double S55;

    if(S5<0) { S55=-S5; } else { S55=S5;}

    double S4=(-S11*cos(aa)-S5*cos(aa))/cos(bb);

    double S44;

    if(S4<0) { S44=-S4; } else { S44=S4;}

    double S8=-S44;

    double S7=2*sin(bb)*S8;

    double S77;

    if(S7<0) { S77=-S7; } else { S77=S7;}

    double S88;
    double S66;

    if(S8<0) { S88=-S8; } else { S88=S8;}
    if(S6<0) { S66=-S6; } else { S66=S6;}

    double S9=S77/sin(aa)-S55;
    double S10=S66-S55*cos(aa)+S9*cos(aa);

    double S13=-S10;

    double S133;
    if(S13<0) { S133=-S13; } else { S133=S13;}

    double  S12=S133/cos(aa);

    double  Rby=S12*sin(aa);


   
    result="a=$a\n"
            "b=$b\n"
            "f1=$f1\n"
            "f2=$f2\n"
            "aa=$aa\n"
            "bb=$bb\n"
            "k1=$k1\n"
            "k2=$k2\n"
            "Rb=$Rb\n"
            "Ra=$Ra\n"
            "------------------------\n"
            "S1=$S1\n"
            "S2=$S2\n"
            "S6=$S6\n"
            "S3=$S3\n"
            "------------------------\n"
            "S5=$S5\n"
            "S4=$S4\n"
            "S8=$S8\n"
            "S7=$S7\n"
            "S9=$S9\n"
            "S10=$S10\n"
            "S13=$S13\n"
            "S12=$S12\n"
            "Rby=$Rby\n"


            ;


    setState(() {
      messageController.text = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zadatak 3'),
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
                "Resetkasti nosac"
                "razmak a i dvije sile \n "
                "Unesi 3,100,200",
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
                        hintText: "Unesi a,f1,f2",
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
