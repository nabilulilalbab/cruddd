import 'package:flutter/material.dart';

class Pokemon extends StatelessWidget {
  Pokemon({super.key});

  final List<String> lispokemon = [
    "bulbasur",
    "charmander",
    "Eevee",
    "Pidgey",
    "Pikachu",
    "Pokeball",
    "Rattata",
    "snorlax",
    "squirtle",
    "zubat",
  ];
  @override
  Widget build(BuildContext context) {
    print("log: $lispokemon");
    return Scaffold(
      appBar: AppBar(title: Text("test")),
      body: Container(color: Colors.white),
    );
  }
}
