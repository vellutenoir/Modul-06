import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/pengajuan_cubit.dart';

/// Ikon tujuan Warga beserta badge jumlah pengajuan.
///
/// BlocSelector hanya memantau `totalPengajuan`. Ketika jumlah berubah,
/// hanya widget ini yang dibangun ulang, bukan NavigationBar/NavigationRail
/// yang memuatnya. Perubahan lain pada PengajuanState yang tidak mengubah
/// jumlah juga tidak memicu build ulang.
class IkonWargaBadge extends StatelessWidget {
  const IkonWargaBadge({super.key, this.terpilih = false});

  final bool terpilih;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PengajuanCubit, PengajuanState, int>(
      selector: (state) => state.totalPengajuan,
      builder: (context, total) {
        return Badge(
          isLabelVisible: total > 0,
          label: Text('$total'),
          child: Icon(terpilih ? Icons.people : Icons.people_outline),
        );
      },
    );
  }
}
