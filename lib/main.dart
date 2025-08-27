import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Navigation',
      routes: {
        '/': (context) => const HomeScreen(),
        '/details': (context) => const DetailScreen(message:'Hello from HomePage'),
      },
    );
  }
}

//create two screens and navigate (task 0)
//home screen passes a string (task 1)
class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: const Text('Home Screen'),
      ),
      body: Center(
        child: ElevatedButton(
          key: const Key('goToDetailButton'),
          onPressed: () {
            Navigator.pushNamed(context, '/details');
          },
          child: const Text('Go to detail'),
        )
      )
    );
  }
}

//detail screen recieves message (task 1)
class DetailScreen extends StatelessWidget{
  final String message;
  const DetailScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Detail screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Text(
              message,
              key: const Key('messageText'),
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height:20),
            ElevatedButton(
              key: const Key('backButton'),
              onPressed: (){
                Navigator.pop(context);
              },
              child: const Text('go back'),
            )
          ]
        )
      ),
    );
  }
}