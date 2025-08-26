import 'package:flutter/material.dart';

@immutable
sealed class LoginStates {}

class LoginIntial extends LoginStates {}

class ChangePasswordVisibilityStates extends LoginStates {}
