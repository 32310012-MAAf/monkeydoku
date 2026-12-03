//LLM generated needs to be redone by hand 

import 'package:flutter/material.dart';
import 'SedokuGame.dart';
import 'SedokuWidgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  SedokuGame? _game;

  // Label -> number of popped cells
  final Map<String, int> _difficulties = {
    'Debug': 1,
    'Easy': 25,
    'Normal': 40,
    'Hard': 55,
  };

  @override
  void initState() {
    super.initState();
    // Triggers requirement #1 right after the blank screen renders
    WidgetsBinding.instance.addPostFrameCallback((_) => _showDifficultyDialog());
  }

  void _showDifficultyDialog() {
    int selected = _difficulties['Debug']!;

    showDialog(
      context: context,
      barrierDismissible: _game != null, // Must pick a difficulty on initial launch
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Select Difficulty'),
          content: DropdownButton<int>(
            isExpanded: true,
            value: selected,
            items: _difficulties.entries
                .map((e) => DropdownMenuItem(value: e.value, child: Text(e.key)))
                .toList(),
            onChanged: (val) => setDialogState(() => selected = val!),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  if (_game == null) {
                    _game = SedokuGame(selected);
                  } else {
                    _game!.newGame(selected);
                  }
                });
              },
              child: const Text('Play'),
            ),
          ],
        ),
      ),
    );
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Completed!'),
        content: Text('Final Score: ${_game!.score}'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Close win popup
              _showDifficultyDialog(); // Loop back to #1
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _handleDrop(int row, int col, int guess) {
    setState(() {
      final bool isCorrect = _game!.checker(row, col, guess);
      if (!isCorrect) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(
            content: Text('Wrong number! Streak reset.'),
            duration: Duration(milliseconds: 700),
          ));
      } else if (_game!.complete) {
        _showWinDialog();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Score header
              Text(
                'Score: ${_game?.score ?? 0}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              // 9x9 Grid (blank box until difficulty is picked)
              AspectRatio(
                aspectRatio: 1,
                child: _game == null
                    ? Container(decoration: BoxDecoration(border: Border.all(width: 2)))
                    : GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 81,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 9,
                        ),
                        itemBuilder: (context, index) {
                          final int row = index ~/ 9;
                          final int col = index % 9;
                          return SedokuCell(
                            value: _game!.slavelist[row][col],
                            row: row,
                            col: col,
                            onDrop: (guess) => _handleDrop(row, col, guess),
                          );
                        },
                      ),
              ),

              // Draggable 1..9 tray
              Row(
                children: List.generate(9, (i) => DraggableNumberTile(number: i + 1)),
              ),

              // Mid-game retry button -> loops back to #1
              ElevatedButton(
                onPressed: _showDifficultyDialog,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}