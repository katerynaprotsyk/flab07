import 'package:flutter/material.dart';

class V2 extends StatefulWidget {
  const V2({super.key});

  @override
  State<V2> createState() => _V2State();
}

class _V2State extends State<V2> {
  double _topLeft = 0.0;
  double _topRight = 0.0;
  double _bottomLeft = 0.0;
  double _bottomRight = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_topLeft),
              topRight: Radius.circular(_topRight),
              bottomLeft: Radius.circular(_bottomLeft),
              bottomRight: Radius.circular(_bottomRight),
            ),
          ),
        ),

        const SizedBox(height: 50),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Text("TL: ${_topLeft.toStringAsFixed(1)}"),
                  Slider(value: _topLeft, min: 0, max: 100, onChanged: (value) => setState(() => _topLeft = value),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Text("TR: ${_topRight.toStringAsFixed(1)}"),
                  Slider(value: _topRight, min: 0, max: 100, onChanged: (value) => setState(() => _topRight = value),
                  ),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Text("BL: ${_bottomLeft.toStringAsFixed(1)}"),
                  Slider(value: _bottomLeft, min: 0, max: 100, onChanged: (value) => setState(() => _bottomLeft = value),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Text("BR: ${_bottomRight.toStringAsFixed(1)}"),
                  Slider(value: _bottomRight, min: 0, max: 100, onChanged: (value) => setState(() => _bottomRight = value),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
