//LLM generated needs to be redone
import 'package:flutter/material.dart';

class SedokuCell extends StatelessWidget {
  final int value;
  final int row;
  final int col;
  final void Function(int guess) onDrop;

  const SedokuCell({
    super.key,
    required this.value,
    required this.row,
    required this.col,
    required this.onDrop,
  });

  BoxBorder _cellBorder() {
    return Border(
      top: BorderSide(width: row == 0 ? 2 : 0.5, color: Colors.black),
      left: BorderSide(width: col == 0 ? 2 : 0.5, color: Colors.black),
      right: BorderSide(width: (col == 2 || col == 5 || col == 8) ? 2 : 0.5, color: Colors.black),
      bottom: BorderSide(width: (row == 2 || row == 5 || row == 8) ? 2 : 0.5, color: Colors.black),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Locked / solved cell
    if (value != 0) {
      return Container(
        decoration: BoxDecoration(color: Colors.grey.shade200, border: _cellBorder()),
        alignment: Alignment.center,
        child: Text('$value', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      );
    }

    // Empty cell accepting 1..9 drops
    return DragTarget<int>(
      onAcceptWithDetails: (details) => onDrop(details.data),
      builder: (context, candidateData, rejectedData) {
        return Container(
          decoration: BoxDecoration(
            color: candidateData.isNotEmpty ? Colors.blue.shade100 : Colors.white,
            border: _cellBorder(),
          ),
        );
      },
    );
  }
}

class DraggableNumberTile extends StatelessWidget {
  final int number;

  const DraggableNumberTile({super.key, required this.number});

  Widget _box(Color color) {
    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black54),
      ),
      alignment: Alignment.center,
      child: Text('$number', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Draggable<int>(
        data: number,
        feedback: Material(
          color: Colors.transparent,
          child: SizedBox(width: 44, child: _box(Colors.blue.shade200)),
        ),
        child: _box(Colors.blue.shade50),
      ),
    );
  }
}