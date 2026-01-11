import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'location_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class nouveauSignalement extends StatefulWidget {
  const nouveauSignalement({Key? key}) : super(key: key);
  @override
  _nouveauSignalementState createState() => _nouveauSignalementState();
}

class _nouveauSignalementState extends State<nouveauSignalement> {
  TextEditingController Description = TextEditingController();
  TextEditingController Atitude = TextEditingController();
  TextEditingController Longitude = TextEditingController();
  String? _selectedLatitude;
  String? _selectedLongitude;
  final ImagePicker _imagePicker = ImagePicker();
  List<XFile> _selectedImages = [];

  
  Future<void> _openLocationPicker() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LocationPicker()),
    );
    
    if (result != null) {
      setState(() {
        _selectedLatitude = result['latitude'];
        _selectedLongitude = result['longitude'];
      });
    }
  }

  // Fonction pour sélectionner une photo depuis l'appareil photo
  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          _selectedImages.add(image);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur lors de la prise de photo: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Fonction pour sélectionner une photo depuis la galerie
  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          _selectedImages.add(image);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur lors de la sélection: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Fonction pour afficher le dialogue de choix (Appareil photo ou Galerie)
  Future<void> _showImageSourceDialog() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Ajouter une photo"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: const Text("Appareil photo"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromCamera();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.green),
                title: const Text("Galerie"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Fonction pour supprimer une photo
  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.blueAccent,
            title: ( Text("NOUVEAU SIGNALEMENTS",

              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,


              ),
            )
            )
        ),
        body:Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white70,
          child:Column(
            children: [
              Container(
                //Container principal pour localisation
                width: double.infinity,
                height: 200,
                margin:EdgeInsets.all(10),
                decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Colors.black,
                        width: 2,
                      ),
                      bottom: BorderSide(
                        color: Colors.black,
                        width: 2,
                      ),
                      right: BorderSide(
                        color: Colors.black,
                        width: 2,
                      ),
                      left: BorderSide(
                        color: Colors.black,
                        width: 2,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(10)

                ),
                child: Column(
                  children: [
                    Container(
                      //C ontainer pour le text localisation


                      height: 30,
                      margin:EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border(

                          bottom: BorderSide(
                            color: Colors.black,
                            width: 2,
                          ),


                        ),


                      ),
                      child: Text("Localisation",
                        style: TextStyle(

                            fontSize: 18
                        ),
                      ),
                    ),
                    Container(
                      //CONTAINER POUR LE GPS
                      width: double.infinity,
                      height: 35,

                      margin:EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                            bottom: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                            right: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                            left: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),

                          ),
                          borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [Colors.blue, Colors.greenAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),


                      ),
                      child: ElevatedButton(
                        onPressed: _openLocationPicker,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                        ),
                        child: Text("Localiser ma position",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18
                          ),
                        ),

                      ),
                    ),
                    if (_selectedLatitude != null && _selectedLongitude != null)
                      Container(
                        width: double.infinity,
                        margin: EdgeInsets.all(5),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          border: Border.all(color: Colors.green, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Lieu sélectionné:",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.green.shade900,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Latitude: $_selectedLatitude",
                              style: TextStyle(fontSize: 12),
                            ),
                            Text(
                              "Longitude: $_selectedLongitude",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                //Container principal pour la partie description
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),
                        bottom: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),
                        right: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),left: BorderSide(
                        color: Colors.black,
                        width: 2
                    )
                    ),
                    borderRadius: BorderRadius.circular(10)
                ),
                margin: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Container(
                      //Container pour le titre
                      height: 30,
                      decoration: BoxDecoration(
                        border: Border(

                          bottom: BorderSide(
                              color: Colors.black,
                              width: 2
                          ),

                        ),


                      ),
                      margin: EdgeInsets.all(5),
                      child: Text("Description",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),

                    ),
                    Container(
                      // pour la DESCRIPTION
                      width: double.infinity,
                      height: 90,
                      decoration: BoxDecoration(

                          borderRadius: BorderRadius.circular(10)
                      ),
                      margin: EdgeInsets.all(5),
                      child: TextFieldTapRegion(
                      child:TextField(
                      controller:Description,
                      decoration: InputDecoration(
                          hintText:"Décrivez le probleme",
                          border:OutlineInputBorder()
                      ),
                    ) ),
                    )
                  ],
                ),
              ),

              Container(
                //Container pour les images
                width: double.infinity,
                height: 350,
                decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),
                        bottom: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),
                        right: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),left: BorderSide(
                        color: Colors.black,
                        width: 2
                    )
                    ),
                    borderRadius: BorderRadius.circular(10)
                ),
                margin: EdgeInsets.all(5),
                child: Column(
                  children: [
                    Container(
                      //pour le titre
                      height: 30,
                      decoration: BoxDecoration(
                        border:Border(

                            bottom: BorderSide(
                                width: 2,
                                color: Colors.black
                            )
                        ),

                      ),
                      margin:EdgeInsets.all(5),
                      child: Text("Photos",
                        style: TextStyle(
                          fontSize: 18,

                        ),
                      ),
                    ),

                    Container(
                      //pour les images
                      width: double.infinity,
                      height: 30,
                      decoration: BoxDecoration(
                        border:Border(

                            bottom: BorderSide(
                                width: 2,
                                color: Colors.black
                            ),
                            top: BorderSide(
                                width: 2,
                                color: Colors.black
                            ),right: BorderSide(
                            width: 2,
                            color: Colors.black
                        ),left: BorderSide(
                            width: 2,
                            color: Colors.black
                        )
                        ),
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [Colors.blue, Colors.greenAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),

                      ),
                      margin:EdgeInsets.all(5),
                      child:ElevatedButton(
                        onPressed: _showImageSourceDialog,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                        ),
                        child: Text("Ajouter des photos",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18
                          ),
                        ),
                      )


                    ),
                    // Grille d'images sélectionnées
                    Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        minHeight: 125,
                        maxHeight: 250,
                      ),
                      decoration: BoxDecoration(
                          border:Border(
                              bottom: BorderSide(
                                  width: 2,
                                  color: Colors.black
                              ),
                              top: BorderSide(
                                  width: 2,
                                  color: Colors.black
                              ),right: BorderSide(
                              width: 2,
                              color: Colors.black
                          ),left: BorderSide(
                              width: 2,
                              color: Colors.black
                          )
                          ),
                          borderRadius: BorderRadius.circular(10)

                      ),
                      margin:EdgeInsets.all(5),
                      padding: EdgeInsets.all(8),
                      child: _selectedImages.isEmpty
                          ? Center(
                              child: Text(
                                "Aucune image sélectionnée",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            )
                          : GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemCount: _selectedImages.length,
                              itemBuilder: (context, index) {
                                return Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(
                                        File(_selectedImages[index].path),
                                        width: double.infinity,
                                        height: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: GestureDetector(
                                        onTap: () => _removeImage(index),
                                        child: Container(
                                          padding: EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            Icons.close,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                    )
                  ],
                ),
              ),

              Container(
                //Container pour le boutton soumettre
                width: double.infinity,
                height: 40,
                decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),
                        bottom: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),
                        right: BorderSide(
                            color: Colors.black,
                            width: 2
                        ),left: BorderSide(
                        color: Colors.black,
                        width: 2
                    )
                    ),
                    borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.greenAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                margin: EdgeInsets.all(5),

                child:ElevatedButton(
                  onPressed: () {
                    //child:Navigator.push(context,MaterialPageRoute(builder: :(context)=>));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                  ),
                  child: Text("Soumettre le Signement",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18
                    ),
                  ),

                ),

              )
            ],
          ),
        )

    );
  }

}

