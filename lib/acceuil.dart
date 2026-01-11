import 'package:flutter/material.dart';
import 'login_page.dart';
import 'compte.dart';
import 'package:marquee/marquee.dart';


class acceuil extends StatefulWidget{
const acceuil({Key?key}):super(key: key);
@override
  _acceuilState createState()=>_acceuilState();
}
class _acceuilState extends State<acceuil>{
  @override
  Widget build(BuildContext context ){
    return Scaffold(
       appBar: AppBar(
       title: Text("B I E N V E N U E",
       style: TextStyle(
         color: Colors.white,
         fontSize: 24,
         fontWeight: FontWeight.bold
       ),
       ),
         flexibleSpace: Container(
           decoration: BoxDecoration(
             gradient:LinearGradient (
               begin: Alignment.topLeft,

               end: Alignment.bottomCenter,
               colors:[

                 Colors.blue,
                 Colors.deepPurple,
               ]

             )
           ),
         ),
       ),
       body:Container(

         width: double.infinity,
         height:double.infinity,
         color: Colors.white,


         child:Column(
           children: [
             Container(
               width: double.infinity,
               height:MediaQuery.of(context).size.height*0.05,
               margin: EdgeInsets.only(
                   left: 15,
                 top: 2
               ),
               child: Text("H Y D R O",
               style: TextStyle(
                 fontSize: 40,
                 fontWeight: FontWeight.bold,
                 color: Colors.deepPurple,

                 shadows: [
                   Shadow(
                     offset:  Offset(5, 2),
                     blurRadius: 10,
                     color: Colors.black,
                   ),
                 ],


               ),
               ),
             ),
             Container(
                 width: double.infinity,
                 height:MediaQuery.of(context).size.height*0.7,
                 margin:EdgeInsets.all(5),
                 decoration: BoxDecoration(
                 color: Colors.white,
                 image: DecorationImage(
                   image: AssetImage('assets/acceuil.jpeg'),
                   fit: BoxFit.cover,
                 ),
                 borderRadius: BorderRadius.only(
                   topLeft: Radius.circular(300),
                   bottomRight: Radius.circular(300),
                 ),
               ),

               child: Center(
                 child:
                     Column(

                       children: [
                       Container(
                         width: 300,
                         height: 100,margin: EdgeInsets.all(90),
                         alignment: Alignment.center, // centre le texte verticalement
                         child: Marquee(
                           text: 'AVEC HYDRO APP, vous pouvez exprimer vos problèmes                 ',
                           style: TextStyle(
                             fontSize: 20,
                             fontWeight: FontWeight.bold,
                             color: Colors.white,
                             shadows: [
                               Shadow(
                                 offset: Offset(2, 2), // décalage de l'ombre
                                 blurRadius: 3.0, // flou de l'ombre
                                 color: Colors.black,
                               ),
                             ],
                           ),
                           scrollAxis: Axis.horizontal,
                           velocity: 50.0,
                           pauseAfterRound: Duration(seconds:1),
                         ),
                         decoration: BoxDecoration(

                           borderRadius: BorderRadius.circular(10), // arrondi des coins
                         ),

                       ),

                   Container(
                           child: ElevatedButton(
                               onPressed:(){
                                 Navigator.push(context,
                                     MaterialPageRoute(builder:(context)=>LoginPage())
                                 );
                               },
                             style: ElevatedButton.styleFrom(
                               backgroundColor: Colors.transparent,
                             ),
                             child: Text(
                               "SE CONNECTER",
                               style: TextStyle(fontSize: 18, color: Colors.white),
                             ),

                           ),

                         ),
                         Container(

                         )
                       ],
                     ),
               ),
             ),
             Container(
                margin: EdgeInsets.only(
                  right: 15,
                  bottom: 2
                ),
                 child: Align(
                   alignment: Alignment.centerRight, // droite verticale centrée
                   child: Text(
                     "A P P",
                     style: TextStyle(
                       fontSize: 42,
                       fontWeight: FontWeight.w900,
                       color: Colors.deepPurple,
                       shadows: [
                         Shadow(
                           offset: Offset(2, 5),
                           blurRadius: 10,
                           color: Colors.black,
                         ),
                       ],
                     ),
                   ),
                 )


             )
           ]
         ),
       )
    );
  }
}