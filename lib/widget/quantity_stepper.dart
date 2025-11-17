import 'package:flutter/material.dart';

class QuantityStepper extends StatefulWidget {
  final int value;
  final int min;
  final int max;
  final ValueChanged<int>? onChanged;
  final double height; // overall control height
  final double pillSize; // the middle pill size

  const QuantityStepper({
    super.key,
    this.value = 1,
    this.min = 0,
    this.max = 99,
    this.onChanged,
    this.height = 46,
    this.pillSize = 34,
  });

  @override
  State<QuantityStepper> createState() => _QuantityStepperState();
}

class _QuantityStepperState extends State<QuantityStepper> {
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value.clamp(widget.min, widget.max);
  }

  void _set(int v) {
    final nv = v.clamp(widget.min, widget.max);
    if (nv != _value) {
      setState(() => _value = nv);
      widget.onChanged?.call(nv);
    }
  }

  @override
  Widget build(BuildContext context) {
    final canDec = _value > widget.min;
    final canInc = _value < widget.max;

    return Container(
      height: widget.height,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)), // light grey
        color: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // minus
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            icon: Icon(
              Icons.remove,
              color: canDec ? Colors.black54 : Colors.grey.shade300,
            ),
            onPressed: canDec ? () => _set(_value - 1) : null,
          ),

          // center pill with value
          Container(
            width: widget.pillSize,
            height: widget.pillSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(widget.pillSize),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Text(
              '$_value',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

          // plus
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            icon: const Icon(Icons.add, color: Color(0xFF53B175)), // green
            onPressed: canInc ? () => _set(_value + 1) : null,
          ),
        ],
      ),
    );
  }
}
