import 'package:creative_flutter_app/models/pokemon.dart';
import 'package:flutter/material.dart';

class PokeDetailsScreen extends StatefulWidget {
  Pokemon pokeDetails;
  Color color;
  PokeDetailsScreen(
      {required this.pokeDetails, required this.color, super.key});

  @override
  State<PokeDetailsScreen> createState() => _PokeDetailsScreenState();
}

class _PokeDetailsScreenState extends State<PokeDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          centerTitle: true,
          title: Text(widget.pokeDetails.forms[0].name ?? "No name found"),
        ),
        body: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.5,
                decoration: BoxDecoration(
                    color: widget.color,
                    image: const DecorationImage(
                        image: AssetImage("assets/images/pokemon.jpg"),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter)),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.5,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(50),
                            topRight: Radius.circular(50))),
                    child: Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Text(
                                "Abilities: ",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ),
                              widget.pokeDetails.abilities.isNotEmpty
                                  ? Text(widget.pokeDetails.abilities
                                      .map((ele) => ele.ability?.name)
                                      .join(", "))
                                  : const Text(
                                      "No Types found",
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 20),
                                    )
                              // widget.pokeDetails.abilities.isNotEmpty
                              //     ? Wrap(
                              //         children: [
                              //           ...(widget.pokeDetails.abilities)
                              //               .map((element) =>
                              //                   _getItems(element, true))
                              //               .toList()
                              //         ],
                              //       )
                              //     : const Text(
                              //         "No Abilities found",
                              //         style: TextStyle(
                              //             color: Colors.black, fontSize: 20),
                              //       )
                            ],
                          ),
                          Row(
                            children: [
                              const Text(
                                "Types: ",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ),
                              widget.pokeDetails.types.isNotEmpty
                                  ? Text(widget.pokeDetails.types
                                      .map((ele) => ele.type?.name)
                                      .join(", "))
                                  : const Text(
                                      "No Types found",
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 20),
                                    )
                              // widget.pokeDetails.abilities.isNotEmpty
                              //     ? Wrap(
                              //         children: [
                              //           ...(widget.pokeDetails.types)
                              //               .map((element) =>
                              //                   _getItems(element, false))
                              //               .toList()
                              //         ],
                              //       )
                              //     : const Text(
                              //         "No Types found",
                              //         style: TextStyle(
                              //             color: Colors.black, fontSize: 20),
                              //       )
                            ],
                          )
                        ],
                      ),
                    )),
              ),
            ],
          ),
        ));
  }

  Widget _getItems(element, isAbility) {
    return isAbility
        ? Text(
            "${element.ability?.name}, ",
            style: const TextStyle(color: Colors.black, fontSize: 15),
          )
        : Text(
            "${element.type.name}, ",
            style: const TextStyle(color: Colors.black, fontSize: 15),
          );
  }
}
