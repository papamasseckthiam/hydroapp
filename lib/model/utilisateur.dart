import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class Utilisateur {
  final String id;
  final String prenom;
  final String nom;
  final String email;

  Utilisateur(
      {required this.id, required this.prenom, required this.nom, required this.email});


  factory Utilisateur.FirebaseFirestore(DocumentSnapshot doc){
    Map data = doc.data() as Map<String, dynamic>;
    return Utilisateur(
        id: doc.id,
        prenom: data['prenom'] ?? '',
        nom: data['nom'] ?? '',
        email: data['email'] ?? '');
  }
  Map<String,dynamic> toMap(){
    return {
      'id': id,
      'prenom' : prenom,
      'nom' : nom,
      'email' : email
    };
  }
}