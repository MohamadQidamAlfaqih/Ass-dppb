class ExerciseModel {
  String nama;
  String durasi;
  String level;
  double progress;

  ExerciseModel({
    required this.nama,
    required this.durasi,
    required this.level,
    required this.progress,
  });
}

List<ExerciseModel> daftarLatihan = [
  ExerciseModel(
    nama: 'Push Up',
    durasi: '15 Menit',
    level: 'Menengah',
    progress: 1.0,
  ),
  ExerciseModel(
    nama: 'Pull Up',
    durasi: '10 Menit',
    level: 'Menengah',
    progress: 0.45,
  ),
  ExerciseModel(
    nama: 'Sit Up',
    durasi: '12 Menit',
    level: 'Pemula',
    progress: 1.0,
  ),
  ExerciseModel(
    nama: 'Squat Jump',
    durasi: '15 Menit',
    level: 'Menengah',
    progress: 0.2,
  ),
  ExerciseModel(
    nama: 'Plank Hold',
    durasi: '5 Menit',
    level: 'Pemula',
    progress: 1.0,
  ),
  ExerciseModel(
    nama: 'Jumping Jack',
    durasi: '10 Menit',
    level: 'Pemula',
    progress: 1.0,
  ),
];
