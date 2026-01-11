import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:hydroapp/nouveauSignalement.dart';
import 'package:hydroapp/detailssignalement.dart';


class Signalement extends StatefulWidget {
  const Signalement({Key? key}) : super(key: key);
  @override
  _SignalementState createState() => _SignalementState();
}

class _SignalementState extends State<Signalement> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ( Text("MES SIGNALEMENTS",
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold
          ),
        )
        ),
        backgroundColor: Colors.blueAccent,

      ),
      body:Container(
        width: MediaQuery.of(context).size.width,

        height:double.infinity,

      decoration: BoxDecoration(
            color:Colors.white,

          border: Border(
            top: BorderSide(
            width: 2,
              color: Colors.blue
        ),
            bottom: BorderSide(
                width: 2,color: Colors.blue
            ),
            right: BorderSide(
                width: 2,color: Colors.blue
            ),
            left: BorderSide(
                width: 2,color: Colors.blue
            ),

          ),
          borderRadius:BorderRadius.circular(10)
        ),
        margin:EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Container(
                    child: Center(
                      child: Text("BIENVENUE ,"
                      ,style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),),
                    ),
                  ),
                  Container(
                    child: Center(
                      child: Text(" NON",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),),
                    ),
                  )
                ],
              ),
            ),
            for(int i=0;i<5;i++)
            Container(
              //Container principal
                width: double.infinity,
                height: 90,
                decoration: BoxDecoration(
                    color:Colors.white,

                    border: Border(
                      top: BorderSide(
                          width: 3,
                          color: Colors.blue
                      ),
                      bottom: BorderSide(
                          width: 3,color: Colors.blue
                      ),
                      right: BorderSide(
                          width: 3,color: Colors.blue
                      ),
                      left: BorderSide(
                          width: 3,color: Colors.blue
                      ),

                    ),
                    borderRadius:BorderRadius.circular(10)
                ),
                margin:EdgeInsets.all(5),

                    child: Row(
                      children: [

                        Container(
                          //Container pour le lieu et la date
                          width: 210,
                          height: 80,
                          decoration: BoxDecoration(
                              color:Colors.white,

                              border: Border(
                                top: BorderSide(
                                    width: 2,
                                    color: Colors.blue
                                ),
                                bottom: BorderSide(
                                    width: 2,color: Colors.blue
                                ),
                                right: BorderSide(
                                    width: 2,color: Colors.blue
                                ),
                                left: BorderSide(
                                    width: 2,color: Colors.blue
                                ),

                              ),
                              borderRadius:BorderRadius.circular(10)
                          ),
                          margin:EdgeInsets.all(2),
                          child: Column(
                            children: [
                              Container(
                                //container lieu
                                child: Center(
                                  child: Text("Ngnith",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),),
                                ),

                              ),
                              Container(
                                //container date
                                child: Center(
                                  child: Text("18/11/2023",
                                  style: TextStyle(
                                    fontSize: 18,

                                  ),),
                                ),
                              ),
                            ],
                          ),
                        ),
                         Center(
                            child: ElevatedButton(
                              onPressed: () {
                          child:Navigator.push(context,MaterialPageRoute(builder: (context)=>detailsSignalement(latitude: "48.8566", longitude: "2.3522", )));
                        },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                          child: Text("STATUT",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18
                            ),
                          ),
                          ),
                        ),

                      ],
                    ),
            ),
            Container(
              height: 35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.greenAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

              ),
            child:ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => nouveauSignalement()),

                );

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
              ),
              child: Text("Créer un signalemment",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18
                ),
              ),


            ),
           ),
           ],


        ),


      ),


    );

  }
}
