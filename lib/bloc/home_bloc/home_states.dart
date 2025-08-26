import 'package:creative_flutter_app/models/pokemon.dart';
import 'package:creative_flutter_app/models/pokemon_details_model.dart';
import 'package:flutter/material.dart';

@immutable
sealed class HomeStates {}

class PokemonIntial extends HomeStates {}

class GetPokeMonDetailsStates extends HomeStates {}

class ShowSuccessSnackBarStates extends HomeStates {
  final List<Pokemon> pokeDetails;
  ShowSuccessSnackBarStates({required this.pokeDetails});
}

class ShowFailureSnackBarStates extends HomeStates {
  final String errorMsg;
  ShowFailureSnackBarStates(this.errorMsg);
}

class ShowLoadingState extends HomeStates {}
