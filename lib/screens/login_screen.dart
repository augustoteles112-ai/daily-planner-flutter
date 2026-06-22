import 'package:flutter/material.dart';
import 'calendar_screen.dart';


class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [
              Colors.deepPurple,
              Colors.blueAccent,
            ],

          ),

        ),


        child: Center(

          child: Card(

            margin: const EdgeInsets.all(25),


            child: Padding(

              padding: const EdgeInsets.all(25),


              child: Column(

                mainAxisSize: MainAxisSize.min,


                children: [


                  const Text(

                    "Bem Vindo,\nAugusto!",

                    textAlign: TextAlign.center,


                    style: TextStyle(

                      fontSize: 32,

                      fontWeight: FontWeight.bold,

                    ),

                  ),


                  const SizedBox(height: 10),


                  const Text(

                    "MEU RA: 5166954",

                    style: TextStyle(

                      fontSize: 16,

                    ),

                  ),


                  const SizedBox(height: 25),


                  TextField(

                    decoration: InputDecoration(

                      labelText: "Email",

                      border: OutlineInputBorder(),

                    ),

                  ),


                  const SizedBox(height: 15),


                  TextField(

                    obscureText: true,


                    decoration: InputDecoration(

                      labelText: "Senha",

                      border: OutlineInputBorder(),

                    ),

                  ),


                  const SizedBox(height: 20),


                  SizedBox(

                    width: double.infinity,


                    child: ElevatedButton(

                      onPressed: (){


                        Navigator.push(

                          context,


                          MaterialPageRoute(

                            builder: (context) => CalendarScreen(),

                          ),

                        );


                      },


                      child: const Text(

                        "Entrar",

                      ),

                    ),

                  ),


                  TextButton(

                    onPressed: (){},


                    child: const Text(

                      "Não é cadastrado? Cadastre-se",

                    ),

                  )


                ],

              ),

            ),

          ),

        ),

      ),

    );

  }

}