import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/theme_cubit.dart';

/// Sakelar mode gelap yang dapat dipasang di halaman mana pun.
class SakelarModeGelap extends StatelessWidget {
  const SakelarModeGelap({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        final gelap = mode == ThemeMode.dark;
        return SwitchListTile(
          secondary: Icon(gelap ? Icons.dark_mode : Icons.light_mode),
          title: const Text('Mode gelap'),
          subtitle: Text(gelap ? 'Tampilan gelap aktif' : 'Tampilan terang aktif'),
          value: gelap,
          onChanged: (nilai) => context.read<ThemeCubit>().aturGelap(nilai),
        );
      },
    );
  }
}
