class Course {
  const Course({
    required this.code,
    required this.title,
    required this.credits,
    required this.status,
    required this.description,
  });

  final String code;
  final String title;
  final int credits;
  final String status;
  final String description;
}

const List<Course> coursesData = [
  Course(
    code: 'IF101',
    title: 'Dasar Pemrograman',
    credits: 3,
    status: 'Selesai',
    description: 'Pengenalan algoritma dan dasar pemrograman.',
  ),
  Course(
    code: 'IF102',
    title: 'Struktur Data',
    credits: 3,
    status: 'Berlangsung',
    description: 'Pengelolaan data menggunakan struktur yang efisien.',
  ),
  Course(
    code: 'IF201',
    title: 'Pemrograman Berorientasi Objek',
    credits: 3,
    status: 'Berlangsung',
    description: 'Konsep kelas, objek, pewarisan, dan polimorfisme.',
  ),
  Course(
    code: 'IF202',
    title: 'Basis Data',
    credits: 3,
    status: 'Belum diambil',
    description: 'Perancangan basis data dan bahasa query.',
  ),
  Course(
    code: 'IF301',
    title: 'Pengembangan Aplikasi Mobile',
    credits: 3,
    status: 'Belum diambil',
    description: 'Pembuatan aplikasi mobile dengan antarmuka responsif.',
  ),
];
