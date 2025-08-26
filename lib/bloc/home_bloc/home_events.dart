import 'package:flutter/material.dart';

@immutable
sealed class HomeEvents {}

class GetPokeMonDetailsEvents extends HomeEvents {}

class ShowSuccessSnackBarEvent extends HomeEvents {}

class ShowFailureSnackBarEvent extends HomeEvents {}
