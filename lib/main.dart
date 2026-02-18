import 'package:flutter/material.dart';
import 'package:interview_assigements/providers/voucher_provider.dart';
import 'package:interview_assigements/repository/voucher_repository.dart';
import 'package:interview_assigements/screens/voucher_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => VoucherProvider(VoucherRepository()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
       home: VoucherScreen(),
    );
  }
}
