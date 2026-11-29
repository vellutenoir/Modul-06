import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorit_cubit.dart';

/// Ikon bintang untuk menandai/membatalkan tanda favorit sebuah layanan.
///
/// BlocSelector memilih nilai `bool` (favorit atau tidak) untuk satu nama
/// layanan saja, sehingga menandai layanan A tidak membangun ulang bintang
/// pada kartu layanan B.
class TombolFavorit extends StatelessWidget {
  const TombolFavorit({super.key, required this.namaLayanan});

  final String namaLayanan;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return BlocSelector<FavoritCubit, Set<String>, bool>(
      selector: (favorit) => favorit.contains(namaLayanan),
      builder: (context, favorit) {
        return IconButton(
          tooltip: favorit ? 'Batalkan favorit' : 'Tandai favorit',
          icon: Icon(
            favorit ? Icons.star_rounded : Icons.star_border_rounded,
            color: favorit ? skema.primary : skema.onSurfaceVariant,
          ),
          onPressed: () {
            final cubit = context.read<FavoritCubit>();
            if (favorit) {
              cubit.batalTandai(namaLayanan);
            } else {
              cubit.tandai(namaLayanan);
            }
          },
        );
      },
    );
  }
}
