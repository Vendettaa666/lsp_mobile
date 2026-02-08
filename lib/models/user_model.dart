class Siswa {
  final String nis;
  final String nama;
  final String kelas;
  final String password;

  Siswa({
    required this.nis,
    required this.nama,
    required this.kelas,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'nis': nis,
      'nama': nama,
      'kelas': kelas,
      'password': password,
    };
  }

  factory Siswa.fromJson(Map<String, dynamic> json) {
    return Siswa(
      nis: json['nis'],
      nama: json['nama'],
      kelas: json['kelas'],
      password: json['password'],
    );
  }
}

class Admin {
  final String username;
  final String password;

  Admin({required this.username, required this.password});

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
    };
  }

  factory Admin.fromJson(Map<String, dynamic> json) {
    return Admin(
      username: json['username'],
      password: json['password'],
    );
  }
}