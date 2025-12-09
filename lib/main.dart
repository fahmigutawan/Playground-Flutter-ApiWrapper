import 'package:apiwrapper/bloc/main_bloc.dart';
import 'package:apiwrapper/bloc/main_event.dart';
import 'package:apiwrapper/bloc/main_state.dart';
import 'package:apiwrapper/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'helper/resource.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: TheContent(),
    );
  }
}

class TheContent extends StatefulWidget {
  const TheContent({super.key});

  @override
  State<TheContent> createState() => _TheContentState();
}

class _TheContentState extends State<TheContent> {
  late MainBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = MainBloc();
    bloc.add(LoadProduct());
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_) => bloc,
        child: BlocBuilder<MainBloc, MainState>(
          builder: (context, state) {
            switch (state.products.status) {
              case Status.loading:
                return Center(child: CircularProgressIndicator());
              case Status.success:
                return Center(
                  child: Text("Sukses"),
                );
              case Status.error:
                return Center(
                  child: Text("Error"),
                );
            }
          },
        ),
      ),
    );
  }
}
