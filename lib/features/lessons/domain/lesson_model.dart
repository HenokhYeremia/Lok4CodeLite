class LessonModel {
  final int id;
  final String title;
  final String description;
  final String content;
  final String level;
  final int estimatedMinutes;
  final List<String> tags;

  const LessonModel({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.level,
    required this.estimatedMinutes,
    required this.tags,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'content': content,
    'level': level,
    'estimatedMinutes': estimatedMinutes,
    'tags': tags,
  };

  factory LessonModel.fromJson(Map<String, dynamic> json) => LessonModel(
    id: json['id'] as int,
    title: json['title'] as String,
    description: json['description'] as String,
    content: json['content'] as String,
    level: json['level'] as String,
    estimatedMinutes: json['estimatedMinutes'] as int,
    tags: List<String>.from(json['tags'] as List),
  );

  factory LessonModel.fromJsonPlaceholder(Map<String, dynamic> json) {
    final id = json['id'] as int;

    const titles = [
      'Variabel dan Nilai',
      'Tipe Data Dasar',
      'Operator dalam Dart',
      'Percabangan If dan Else',
      'Perulangan For dan While',
      'Membuat dan Memanggil Fungsi',
      'List dan Koleksi Data',
      'Map: Data Berpasangan',
      'Class dan Object',
      'Future dan Pemrograman Asinkron',
    ];
    const descriptions = [
      'Pelajari cara menyimpan dan mengubah data menggunakan variabel.',
      'Kenali String, int, double, bool, dan tipe data penting lainnya.',
      'Gunakan operator hitung, perbandingan, dan logika dalam program.',
      'Tentukan tindakan program berdasarkan kondisi yang berbeda.',
      'Jalankan blok kode berulang kali secara efisien.',
      'Kelompokkan kode agar dapat digunakan kembali dengan mudah.',
      'Simpan sekumpulan nilai secara terurut menggunakan List.',
      'Simpan dan akses data melalui pasangan kunci dan nilai.',
      'Pahami dasar pemrograman berorientasi objek di Dart.',
      'Tangani proses yang membutuhkan waktu tanpa membekukan aplikasi.',
    ];
    const contents = [
      'Variabel adalah tempat untuk menyimpan sebuah nilai. Di Dart, gunakan var jika tipe data dapat dikenali secara otomatis, atau tulis tipe datanya secara langsung.\n\nContoh:\nString nama = "Budi";\nint umur = 18;\nvar kota = "Surabaya";\n\nGunakan final jika nilai hanya ditetapkan satu kali dan const untuk nilai tetap yang sudah diketahui saat proses kompilasi.',
      'Dart memiliki beberapa tipe data dasar. String menyimpan teks, int menyimpan bilangan bulat, double menyimpan bilangan desimal, dan bool menyimpan nilai true atau false.\n\nContoh:\nString bahasa = "Dart";\nint jumlahMateri = 10;\ndouble nilai = 87.5;\nbool sudahLulus = true;\n\nMemilih tipe data yang tepat membuat kode lebih jelas dan mengurangi kesalahan.',
      'Operator digunakan untuk melakukan operasi pada nilai. Operator aritmatika meliputi +, -, *, /, dan %. Operator perbandingan meliputi ==, !=, >, dan <. Operator logika meliputi &&, ||, dan !.\n\nContoh:\nint total = 10 + 5;\nbool lulus = total >= 12;\n\nHasil perbandingan dan operasi logika selalu berupa bool.',
      'Percabangan membuat program dapat memilih tindakan berdasarkan kondisi. Gunakan if untuk kondisi utama, else if untuk kondisi tambahan, dan else sebagai pilihan terakhir.\n\nContoh:\nif (nilai >= 70) {\n  print("Lulus");\n} else {\n  print("Belum lulus");\n}\n\nKondisi di dalam tanda kurung harus menghasilkan nilai bool.',
      'Perulangan membantu menjalankan kode berkali-kali. Gunakan for ketika jumlah pengulangan sudah diketahui dan while ketika pengulangan bergantung pada suatu kondisi.\n\nContoh:\nfor (int i = 1; i <= 5; i++) {\n  print(i);\n}\n\nPastikan kondisi perulangan akhirnya menjadi false agar program tidak mengalami perulangan tanpa akhir.',
      'Fungsi adalah blok kode yang memiliki nama dan tugas tertentu. Fungsi dapat menerima parameter dan mengembalikan hasil.\n\nContoh:\nint tambah(int a, int b) {\n  return a + b;\n}\n\nint hasil = tambah(4, 6);\n\nFungsi membuat kode lebih ringkas, mudah diuji, dan dapat digunakan kembali.',
      'List menyimpan beberapa nilai secara terurut. Indeks List dimulai dari angka 0. Gunakan add untuk menambah data dan remove untuk menghapus data.\n\nContoh:\nList<String> bahasa = ["Dart", "Java"];\nbahasa.add("Python");\nprint(bahasa[0]);\n\nGunakan perulangan for-in untuk membaca setiap elemen dalam List.',
      'Map menyimpan data sebagai pasangan kunci dan nilai. Setiap kunci harus unik dan digunakan untuk mengambil nilai terkait.\n\nContoh:\nMap<String, dynamic> siswa = {\n  "nama": "Budi",\n  "nilai": 90,\n};\nprint(siswa["nama"]);\n\nMap cocok digunakan untuk merepresentasikan data dengan atribut yang memiliki nama.',
      'Class adalah cetak biru, sedangkan object adalah wujud data yang dibuat dari class tersebut. Class dapat memiliki properti, constructor, dan method.\n\nContoh:\nclass Siswa {\n  final String nama;\n  Siswa(this.nama);\n  void belajar() => print("\$nama belajar");\n}\n\nKonsep ini membantu menyusun aplikasi menjadi bagian yang terstruktur.',
      'Operasi asinkron digunakan untuk pekerjaan yang membutuhkan waktu, seperti mengambil data dari internet. Future mewakili hasil yang akan tersedia nanti, sedangkan await menunggu hasil tanpa membekukan antarmuka.\n\nContoh:\nFuture<String> ambilData() async {\n  await Future.delayed(Duration(seconds: 1));\n  return "Selesai";\n}\n\nGunakan try-catch untuk menangani kegagalan pada operasi asinkron.',
    ];

    final levels = ['Pemula', 'Pemula', 'Menengah'];
    final minutes = [5, 10, 10, 10, 15, 10, 15, 10, 15, 10];
    final tagSets = [
      ['Dart', 'Variabel'],
      ['Dart', 'Tipe Data'],
      ['Dart', 'Operator'],
      ['Dart', 'Percabangan'],
      ['Dart', 'Perulangan'],
      ['Dart', 'Fungsi'],
      ['Dart', 'List', 'Koleksi'],
      ['Dart', 'Map', 'Koleksi'],
      ['Dart', 'Kelas', 'OOP'],
      ['Dart', 'Asinkron', 'Future'],
    ];

    final index = (id - 1) % titles.length;

    return LessonModel(
      id: id,
      title: titles[index],
      description: descriptions[index],
      content: contents[index],
      level: levels[(id - 1) % levels.length],
      estimatedMinutes: minutes[(id - 1) % minutes.length],
      tags: tagSets[(id - 1) % tagSets.length],
    );
  }
}
