
import 'dart:async';


Future<String> taiDuLieuNguoiDung(int id) async {
  await Future.delayed(Duration(seconds: 2));

  final tenNguoiDung = {
    1: 'Nguyen Van A',
    2: 'Tran Thi B',
    3: 'Le Van C',
    4: 'Pham Thi D',
    5: 'Hoang Van E',
  };

  return 'Nguoi dung #$id: ${tenNguoiDung[id] ?? "Khong ro ten"}';
}


Future<void> main() async {
  // Cach 1: Tai dong thoi bang Future.wait
  var dongHo = Stopwatch()..start();

  final ketQua = await Future.wait([
    taiDuLieuNguoiDung(1),
    taiDuLieuNguoiDung(2),
    taiDuLieuNguoiDung(3),
    taiDuLieuNguoiDung(4),
    taiDuLieuNguoiDung(5),
  ]);

  dongHo.stop();
  print('Ket qua tai dong thoi: $ketQua');
  print('Thoi gian tai dong thoi: ${dongHo.elapsedMilliseconds} ms');

  // Cach 2: Tai tuan tu bang for va await
  dongHo = Stopwatch()..start();

  final danhSach = <String>[];

  for (var id = 1; id <= 5; id++) {
    final nguoiDung = await taiDuLieuNguoiDung(id);
    danhSach.add(nguoiDung);
  }

  dongHo.stop();
  print('Ket qua tai tuan tu: $danhSach');
  print('Thoi gian tai tuan tu: ${dongHo.elapsedMilliseconds} ms');
}
