import 'package:flutter/material.dart';
import 'package:tune_app/models/tune_model.dart';
import 'package:tune_app/widgets/tune_item.dart';

class TuneView extends StatelessWidget {
  TuneView({super.key});
  final List<TuneModel> tunes = [
    TuneModel(color: Colors.red, sound: 'bass-wiggle.mp3'),
    TuneModel(color: Colors.yellow, sound: 'comedic-silence.mp3'),
    TuneModel(color: Colors.green, sound: 'crack_glass.mp3'),
    TuneModel(color: Colors.blue, sound: 'pianos-by.mp3'),
    TuneModel(color: Colors.orange, sound: 'space-animal.mp3'),
    TuneModel(color: Colors.purple, sound: 'stomp_wav.mp3'),
    TuneModel(color: Colors.teal, sound: 'sunflower-street.mp3'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xff253238),
        elevation: 0,
        title: const Text(
          'Flutter Tunes',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: tunes
            .map(
              (color) => TuneItem(
                tune: color,
              ),
            )
            .toList(),
      ),
    );
  }

  // List<TuneItem> getTuneItems() {
  //   List<TuneItem> items = [];
  //   for (var color in colors) {
  //     items.add(TuneItem(color: color));
  //   }
  //   return items;
  // }
}
