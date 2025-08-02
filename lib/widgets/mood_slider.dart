import 'package:flutter/material.dart';

class MoodSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;
  const MoodSlider({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: value,
          min: 0,
          max: 4,
          divisions: 4,
          onChanged: onChanged,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('😞'),
            Text('😐'),
            Text('😊'),
            Text('😁'),
            Text('🤩'),
          ],
        ),
      ],
    );
  }
}
