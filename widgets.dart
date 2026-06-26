import 'package:flutter/material.dart';
 
 
// Checkbox
 
class customCheckbox extends StatelessWidget {
  final fun;
  final bool valor;
  const customCheckbox({
    super.key,
    required this.fun,
    required this.valor,
  });
 
  @override
  Widget build(BuildContext context) {
 
    return Checkbox(
      value: valor,
      onChanged:(val){
      fun(val);
                }
    );
  }
}
 
// Segmento
 
class customSegment extends StatelessWidget {
    final fun;
    final String selection;
    final elementos;
 
    const customSegment({
      super.key,
      required this.fun,
      required this.selection,
      required this.elementos,
    });
 
  @override
  Widget build(BuildContext context) {
 
    return SegmentedButton<String>(
       segments: elementos,
        selected: {selection},
        onSelectionChanged: (val){
          fun(val.first);
      },              
    );
  }
}
 
//Switch
 
class customSwitch extends StatelessWidget {
  final fun;
  final bool valor;
  const customSwitch({
    super.key,
    required this.fun,
    required this.valor,
  });
 
  @override
  Widget build(BuildContext context) {
 
    return Switch(
      value: valor,
      onChanged:(val){
      fun(val);
                }
    );
  }
}
 
// Slider
 
class customSlider extends StatelessWidget {
  final fun;
  final double valor;
  final double min;
  final double max;
  const customSlider({
    super.key,
    required this.fun,
    required this.valor,
    required this.min,
    required this.max
  });
 
  @override
  Widget build(BuildContext context) {
 
    return Slider(
          min: 1,
          max: 30,
          value: valor,
          onChanged: (val){
            fun(val);
      }
    );
  }
}
 
// Icon button
 
class customIcoButton extends StatelessWidget {
  final fun;
  final ico;
  final color;
  final String dica;
  const customIcoButton({
    super.key,
    required this.fun,
    required this.ico,
    required this.color,
    required this.dica
  });
 
  @override
  Widget build(BuildContext context) {
 
    return IconButton(
      onPressed:fun,
      icon: ico,
      color: color,
      tooltip: dica,
      iconSize: 50,
      );
 
  }
}