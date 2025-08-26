import 'package:flutter/material.dart';

@immutable
sealed class LoginEvents {}

class ChangePasswordVisibilityEvents extends LoginEvents {}


