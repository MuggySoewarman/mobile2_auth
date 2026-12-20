/// Kumpulan fungsi validasi input.
/// Setiap fungsi mengembalikan `null` jika input valid,
/// atau `String` berisi pesan kesalahan jika tidak valid.
class Validators {
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$',
  );

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Nama tidak boleh kosong';
    if (v.length < 3) return 'Nama minimal 3 karakter';
    if (v.length > 50) return 'Nama maksimal 50 karakter';
    if (!RegExp(r"^[a-zA-Z\s.'-]+$").hasMatch(v)) {
      return 'Nama hanya boleh berisi huruf dan spasi';
    }
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email tidak boleh kosong';
    if (v.contains(' ')) return 'Email tidak boleh mengandung spasi';
    if (!v.contains('@')) return 'Email harus mengandung tanda "@"';
    if (!_emailRegex.hasMatch(v)) {
      return 'Format email tidak valid (contoh: nama@gmail.com)';
    }
    return null;
  }

  /// Validasi password untuk REGISTER (aturan ketat).
  static String? passwordStrong(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password tidak boleh kosong';
    if (v.length < 8) return 'Password minimal 8 karakter';
    if (!RegExp(r'[A-Z]').hasMatch(v)) {
      return 'Password harus mengandung minimal 1 huruf besar';
    }
    if (!RegExp(r'[a-z]').hasMatch(v)) {
      return 'Password harus mengandung minimal 1 huruf kecil';
    }
    if (!RegExp(r'[0-9]').hasMatch(v)) {
      return 'Password harus mengandung minimal 1 angka';
    }
    return null;
  }

  /// Validasi password untuk LOGIN (cukup cek tidak kosong & panjang).
  static String? passwordLogin(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password tidak boleh kosong';
    if (v.length < 6) return 'Password minimal 6 karakter';
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    final v = value ?? '';
    if (v.isEmpty) return 'Konfirmasi password tidak boleh kosong';
    if (v != original) return 'Konfirmasi password tidak sama dengan password';
    return null;
  }
}