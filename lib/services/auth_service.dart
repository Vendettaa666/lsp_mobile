import '../models/user_model.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final List<Admin> _adminList = [
    Admin(username: "admin", password: "123"),
  ];

  final List<Siswa> _siswaList = [
    Siswa(nis: "12345", nama: "Vndettaa", kelas: "XII RPL 1", password: "123"),
    Siswa(nis: "67890", nama: "Siti Aminah", kelas: "XI TKJ 2", password: "123"),
  ];

  Admin? _currentAdmin;
  Siswa? _currentSiswa;

  Admin? loginAdmin(String username, String password) {
    try {
      final admin = _adminList.firstWhere(
        (a) => a.username == username && a.password == password,
      );
      _currentAdmin = admin;
      _currentSiswa = null;
      return admin;
    } catch (e) {
      return null;
    }
  }

  Siswa? loginSiswa(String nis, String password) {
    try {
      final siswa = _siswaList.firstWhere(
        (s) => s.nis == nis && s.password == password,
      );
      _currentSiswa = siswa;
      _currentAdmin = null;
      return siswa;
    } catch (e) {
      return null;
    }
  }

  void registerSiswa(Siswa siswa) {
    _siswaList.add(siswa);
  }

  void logout() {
    _currentAdmin = null;
    _currentSiswa = null;
  }

  Admin? get currentAdmin => _currentAdmin;
  Siswa? get currentSiswa => _currentSiswa;
  bool get isAdmin => _currentAdmin != null;
  bool get isSiswa => _currentSiswa != null;
}
