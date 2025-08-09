import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int teamA = 0;

  int teamB = 0;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 23, 23, 23),
        appBar: AppBar(backgroundColor: Colors.deepOrange, title: Text('points Counter ')),
        body: Column(
          children: [
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly, //  تعمل مسفات متساويه
              children: [
                Column(
                  // colom a
                  children: [
                    Text('Team A',
                     style: TextStyle(
                      fontSize: 45,
                     color: Colors.white )),
                    Text('$teamA', style: TextStyle(fontSize: 140,
                    color: Colors.white)),

                    //button الاول
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:Colors.deepOrange,
                        minimumSize: Size(130, 50),
                      ),
                      onPressed: () {
                        teamA++;
                        setState(() {});
                        
                      },
                      child: Text(
                        'add point 1',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 16),
                    //button التاني
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        minimumSize: Size(130, 50),
                      ),
                      onPressed: () {
                        teamA += 2;
                        setState(() {});
                        
                      },
                      child: Text(
                        'add point 2',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 16),
                    //button الثالت
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        minimumSize: Size(130, 50),
                      ),
                      onPressed: () {
                        teamA += 3;
                        setState(() {});
                        
                      },
                      child: Text(
                        'add point 3',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: 400,
                  child: VerticalDivider(
                    color: const Color.fromARGB(255, 63, 63, 62),
                  ),
                ),

                Column(
                  // colom B
                  children: [
                    Text('Team B', style: TextStyle(fontSize: 45,color: Colors.white)),
                    Text('$teamB', style: TextStyle(fontSize: 140,color: Colors.white)),

                    //button الاول
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        minimumSize: Size(130, 50),
                      ),
                      onPressed: () {
                        teamB++;
                        setState(() {});
                        print(teamB);
                      },
                      child: Text(
                        'add point 1',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 16),
                    //button التاني
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        minimumSize: Size(130, 50),
                      ),
                      onPressed: () {
                        teamB += 2;
                        setState(() {});
                      },
                      child: Text(
                        'add point 2',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 16),
                    //button الثالت
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        minimumSize: Size(130, 50),
                      ),
                      onPressed: () {
                        teamB += 3;
                        setState(() {});
                      },
                      child: Text(
                        'add point 3',
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                minimumSize: Size(150, 70),
              ),
              onPressed: () {
                teamA = 0;
                teamB = 0;
                setState(() {});
              },
              child: Text(
                'RESET',
                style: TextStyle(fontSize: 25, color: Colors.black),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
