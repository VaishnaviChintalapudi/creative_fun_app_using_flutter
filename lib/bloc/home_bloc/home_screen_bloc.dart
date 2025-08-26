import 'package:creative_flutter_app/bloc/home_bloc/home_events.dart';
import 'package:creative_flutter_app/bloc/home_bloc/home_states.dart';
import 'package:creative_flutter_app/models/pokemon.dart';
import 'package:creative_flutter_app/models/pokemon_details_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreenBloc extends Bloc<HomeEvents, HomeStates> {
  final _dio = Dio();
  List<Pokemon> pokeDetails = [];

  HomeScreenBloc() : super(PokemonIntial()) {
    on<GetPokeMonDetailsEvents>((event, emit) {
      _fetchPokemonDetails();
    });
  }

  Future<void> _fetchPokemonDetails() async {
    try {
      emit(ShowLoadingState());
      const apiUrl = "https://pokeapi.co/api/v2/pokemon?limit=20&offset=0";
      final response = await _dio.get(apiUrl);
      final pokemonDetails = PokemonDetails.fromJson(response.data);
      _getDetailedResponse(pokemonDetails);
    } on DioException catch (err) {
      emit(ShowFailureSnackBarStates(err.message ?? "Something went wrong"));
    } catch (err) {
      emit(ShowFailureSnackBarStates(err.toString()));
    }
  }

  Future<void> _getDetailedResponse(PokemonDetails pokemonDetails) async {
    try {
      emit(ShowLoadingState());
      await assignPokeData(pokemonDetails);
      Future.delayed(
        Duration(seconds: 2),
        () {
          emit(ShowSuccessSnackBarStates(pokeDetails: pokeDetails));
        },
      );
      //emit(ShowSuccessSnackBarStates(pokeDetails: pokeDetails));
    } catch (error) {
      emit(ShowFailureSnackBarStates(error.toString()));
    }
  }

  Future<void> assignPokeData(PokemonDetails pokemonDetails) async {
    pokemonDetails.results.forEach((element) async {
      print("@@@Name ${element.name}");

      var apiUrl = "https://pokeapi.co/api/v2/pokemon/${element.name}";

      try {
        final response = await _dio.get(apiUrl);
        final individualPokeMonDetails = Pokemon.fromJson(response.data);
        pokeDetails.add(individualPokeMonDetails);
      } on DioException catch (err) {
        emit(ShowFailureSnackBarStates(err.message ?? "Something went wrong"));
      } catch (error) {
        emit(ShowFailureSnackBarStates(error.toString()));
      }
    });
  }
}
