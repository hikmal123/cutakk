import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Kolom isian berlabel untuk form Login dan Daftar.
/// Jika [kataSandi] bernilai true, isinya disamarkan dan ada tombol Lihat.
class KolomIsian extends StatefulWidget {
  final String label;
  final String petunjuk;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool kataSandi;
  final String? bantuan;
  final TextInputType? jenisInput;

  const KolomIsian({
    super.key,
    required this.label,
    required this.petunjuk,
    required this.controller,
    required this.validator,
    this.kataSandi = false,
    this.bantuan,
    this.jenisInput,
  });

  @override
  State<KolomIsian> createState() => _KolomIsianState();
}

class _KolomIsianState extends State<KolomIsian> {
  late bool tersembunyi = widget.kataSandi;

  OutlineInputBorder garis(Color warna) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: warna),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Warna.cokelat,
            ),
          ),
          const SizedBox(height: 7),
          TextFormField(
            controller: widget.controller,
            validator: widget.validator,
            obscureText: tersembunyi,
            keyboardType: widget.jenisInput,
            style: const TextStyle(fontSize: 14, color: Warna.cokelat),
            decoration: InputDecoration(
              hintText: widget.petunjuk,
              hintStyle: const TextStyle(fontSize: 14, color: Warna.redup),
              helperText: widget.bantuan,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
              enabledBorder: garis(Warna.krem),
              focusedBorder: garis(Warna.cokelat),
              errorBorder: garis(Warna.galat),
              focusedErrorBorder: garis(Warna.galat),
              suffixIcon: widget.kataSandi
                  ? TextButton(
                      onPressed: () {
                        setState(() => tersembunyi = !tersembunyi);
                      },
                      child: Text(
                        tersembunyi ? 'Lihat' : 'Tutup',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Warna.cokelat,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
