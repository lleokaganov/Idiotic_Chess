import 'package:flutter/material.dart';
import 'chess_board.dart';

void main() => runApp(const ChessApp());

class ChessApp extends StatelessWidget {
  const ChessApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Idiotic Chess',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        home: const BoardPage(),
      );
}

/// The board is the whole app: ordinary chess where white is you and black is the
/// "idiot" — a coward who answers every one of your moves with two random ones.
class BoardPage extends StatelessWidget {
  const BoardPage({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
        backgroundColor: Color(0xFF1F2024),
        body: SafeArea(child: ChessBoard()),
      );
}
