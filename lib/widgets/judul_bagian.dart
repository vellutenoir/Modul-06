import 'package:flutter/material.dart';

/// Judul bagian yang seragam di seluruh halaman, gaya teks dari textTheme.
class JudulBagian extends StatelessWidget {
  const JudulBagian(this.teks, {super.key, this.trailing});

  final String teks;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              teks,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
