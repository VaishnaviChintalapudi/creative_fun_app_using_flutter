import 'package:creative_flutter_app/bloc/authbloc/login_bloc.dart';
import 'package:creative_flutter_app/bloc/authbloc/login_events.dart';
import 'package:creative_flutter_app/bloc/authbloc/login_states.dart';
import 'package:creative_flutter_app/main.dart';
import 'package:creative_flutter_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final LoginBloc loginBloc;

  final TextEditingController _emailController =
      TextEditingController(text: "abc@gmail.com");
  final TextEditingController _pwdController =
      TextEditingController(text: "123456");

  @override
  void initState() {
    loginBloc = BlocProvider.of<LoginBloc>(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text("LoginScreen"),
              backgroundColor: Colors.blue,
            ),
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                Colors.blue.withOpacity(0.5),
                Colors.yellow.withOpacity(0.4),
                Colors.green.withOpacity(0.5)
              ])),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Lottie.asset("assets/animations/Pokemon.json",
                        width: 200, height: 200, fit: BoxFit.fill),
                      // Image.asset(
                      //   "assets/images/pokemon.png",
                      //   width: MediaQuery.of(context).size.width,
                      //   height: 250,
                      // ),
                      Text(
                        "Please enter your details to continue",
                        style: TextStyle(
                            color: Colors.black.withOpacity(0.8),
                            fontWeight: FontWeight.bold,
                            fontSize: 20),
                      ),
                      const SizedBox(height: 40),
                      Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _emailController,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.only(left: 10),
                                    border: OutlineInputBorder(),
                                    labelText: "Please enter you email"),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please enter email";
                                  } else if (!loginBloc.isValidEmail(value)) {
                                    return "Please enter valid email";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 25,
                              ),
                              TextFormField(
                                controller: _pwdController,
                                obscureText: loginBloc.passwordVisibility,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                        onPressed: () {
                                          loginBloc.add(
                                              ChangePasswordVisibilityEvents());
                                        },
                                        icon: loginBloc.passwordVisibility
                                            ? const Icon(Icons.visibility)
                                            : const Icon(Icons.visibility_off)),
                                    contentPadding:
                                        const EdgeInsets.only(left: 10),
                                    border: const OutlineInputBorder(),
                                    labelText: "Enter password"),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please enter password";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 40,
                              ),
                              ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                              Colors.blue),
                                      shape: MaterialStateProperty.all(
                                          RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10))),
                                      minimumSize: MaterialStateProperty.all(
                                          Size(
                                              MediaQuery.of(context).size.width,
                                              45))),
                                  onPressed: () {
                                    if (_formKey.currentState?.validate() ??
                                        false) {
                                      _navigateToHomeScreen();
                                    }
                                  },
                                  child: const Text(
                                    "Sign In",
                                    style: TextStyle(
                                        color: Colors.yellow, fontSize: 20.0),
                                  ))
                            ],
                          ))
                    ],
                  ),
                ),
              ),
            ));
      },
    );
  }

  void _navigateToHomeScreen() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) {
        return const PokemonMainScreen();
      },
    ));
  }
}
