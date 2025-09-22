import 'package:flutter/material.dart';
import 'dart:math';
import 'app_drawer.dart';



class Zada1 extends StatefulWidget {
  const Zada1({Key? key}) : super(key: key);

  @override
  _Zada1State createState() => _Zada1State();
}

class _Zada1State extends State<Zada1> {
  final TextEditingController xController = TextEditingController();
  final TextEditingController yController = TextEditingController();
  final TextEditingController messageController = TextEditingController();


  String result ="";

  void calculate() {
    final double n1 = double.tryParse(xController.text) ?? 0.0;
    final double n2 = double.tryParse(yController.text) ?? 0.0;
   

    double e=1.6e-19;
    double m=9.11e-31;
    double h=6.626e-34;
    double e0=8.85e-12;
    double c=3e8;

    double k=1/(4*pi*e0);

    double r1=pow(n1,2)*pow(h,2)*e0/(pow(e,2)*m*pi);
    double r2=pow(n2,2)*pow(h,2)*e0/(pow(e,2)*m*pi);

    double E1=(-1)*(pow(e,4)*m)/(8*pow(e0,2)*pow(h,2)*pow(n1,2));
    double E2=(-1)*(pow(e,4)*m)/(8*pow(e0,2)*pow(h,2)*pow(n2,2));

    double Ev1=(-1)*E1/e;
    double Ev2=(-1)*E2/e;

    double dE1=-(E1-E2);
    double dEv1=dE1/e;

    double f1=dE1/h;

    double l1=c/f1;



result =
    "n1=${n1} n2=${n2}\n"
    "pi=${pi}\n"
    "k=${k}\n"
    "r1=${r1}\n"
    "r2=${r2}\n"
    "E1=${E1}\n"
    "E2=${E2}\n"
    "Ev1=${Ev1}ev\n"
    "Ev2=${Ev2}ev\n"
    "dE1=${dE1}\n"
    "dEv1=${dEv1}\n"
    "f1=${f1}\n"
    "l1=${l1}\n";


  setState(() {
    messageController.text = result;
  });
 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zadatak 1'),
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
                "Bohrov model i stanja "
                " frekvencija i valna duljina fotona",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white,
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
                        hintText: "Unesi stazu 1 ili 3",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                        ),
                        ),
                    ),
                    ),

          
              const SizedBox(height: 10),

            SizedBox(
                height: 50,
              child:TextField(
                controller: yController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Unesi stazu 2 ili 3",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

              const SizedBox(height:10),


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
              const SizedBox(height: 10),

            Container(
                height: 150, // Adjust height for 5 rows (approx 30px each)
                child: SingleChildScrollView(
                    child: TextField(
                    controller: messageController,
                    minLines: 5,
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
