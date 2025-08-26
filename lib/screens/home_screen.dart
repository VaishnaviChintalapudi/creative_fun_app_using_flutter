import 'dart:math';

import 'package:creative_flutter_app/bloc/home_bloc/home_events.dart';
import 'package:creative_flutter_app/bloc/home_bloc/home_screen_bloc.dart';
import 'package:creative_flutter_app/bloc/home_bloc/home_states.dart';
import 'package:creative_flutter_app/models/pokemon.dart';
import 'package:creative_flutter_app/models/pokemon_details_model.dart';
import 'package:creative_flutter_app/screens/poke_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PokemonMainScreen extends StatefulWidget {
  const PokemonMainScreen({super.key});

  @override
  State<PokemonMainScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<PokemonMainScreen> {
  late final homebloc;
  Color? bgColor;

  @override
  void initState() {
    homebloc = BlocProvider.of<HomeScreenBloc>(context);
    homebloc.add(GetPokeMonDetailsEvents());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeScreenBloc, HomeStates>(
      listener: (context, state) {
        if (state is ShowFailureSnackBarStates) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(state.errorMsg),
            backgroundColor: Colors.red,
          ));
        }
      },
      builder: (context, state) {
        if (state is ShowSuccessSnackBarStates) {
          List<Pokemon> _result = state.pokeDetails;
          return Scaffold(
            appBar: AppBar(
              title: const Text("Pokemon Details"),
              backgroundColor: Colors.blue,
            ),
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              margin: const EdgeInsets.all(20),
              child: GridView.builder(
                itemCount: _result.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      _navigateToDetailsScreen(state.pokeDetails[index]);
                    },
                    child: Card(
                        color: _getRandomColor(),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        child: Center(
                          child: Text(
                            _result[index].forms[0].name ?? "No Data",
                            style: const TextStyle(
                                color: Colors.black, fontSize: 20),
                          ),
                        )),
                  );
                },
              ),
            ),
          );
        } else if (state is ShowLoadingState) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Color _getRandomColor() {
    final random = Random();
    int red = random.nextInt(256);
    int green = random.nextInt(256);
    int blue = random.nextInt(256);

    Color _color = Color.fromRGBO(red, green, blue, 0.5);
    bgColor = _color;

    return _color;
  }

  void _navigateToDetailsScreen(Pokemon pokeDetails) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) {
        return PokeDetailsScreen(
          pokeDetails: pokeDetails,
          color: bgColor!,
        );
      },
    ));
  }
}
