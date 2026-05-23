import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) => const Center(
        child: CircularProgressIndicator(),
      );
}

class ErrorWidget extends StatelessWidget {
  final Object error;
  const ErrorWidget({super.key, required this.error});

  @override
  Widget build(BuildContext context) => Center(
        child: Text(
          'Error: $error',
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      );
}
