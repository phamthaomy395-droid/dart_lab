class TaiKhoan {
final String chuTaiKhoan;
double soDu;

TaiKhoan(this.chuTaiKhoan, {this.soDu = 0});

void napTien(double soTien) {
soDu += soTien;
print('$chuTaiKhoan nap $soTien, so du moi: $soDu');
}

bool rutTien(double soTien) {
if (soTien > soDu) {
print('$chuTaiKhoan rut that bai: khong du so du');
return false;
}

soDu -= soTien;
return true;


}

@override
String toString() => 'TaiKhoan($chuTaiKhoan, so du: $soDu)';
}

// Tai khoan tra gop
class TaiKhoanTraGop extends TaiKhoan {
double soNoConLai;

TaiKhoanTraGop(
super.chuTaiKhoan, {
super.soDu,
this.soNoConLai = 0,
});

@override
bool rutTien(double soTien) {
if (soTien > soDu) {
print('$chuTaiKhoan rut that bai: khong du so du');
return false;
}

if (soNoConLai > 0) {
  final tienTraNo =
      soTien <= soNoConLai ? soTien : soNoConLai;

  soNoConLai -= tienTraNo;
  soTien -= tienTraNo;

  print('Da tra no: $tienTraNo');
  print('So no con lai: $soNoConLai');
}

if (soTien > 0) {
  soDu -= soTien;
}

return true;


}
}

class TaiKhoanTietKiem extends TaiKhoan {
final double laiSuatNam;

TaiKhoanTietKiem(
super.chuTaiKhoan,
this.laiSuatNam, {
super.soDu,
});

void congLaiThang() {
final tien = soDu * laiSuatNam / 12;
napTien(tien);
}

@override
bool rutTien(double soTien) {
print('Luu y: rut tu tai khoan tiet kiem co the mat lai suat.');
return super.rutTien(soTien);
}
}

abstract class CoTheInSaoKe {
String inSaoKe();
}

class TaiKhoanThanhToan extends TaiKhoan implements CoTheInSaoKe {
TaiKhoanThanhToan(super.chuTaiKhoan, {super.soDu});

@override
String inSaoKe() =>
'Sao ke: $chuTaiKhoan - So du hien tai: $soDu';
}

mixin GhiNhatKy {
final List<String> nhatKy = [];

void ghi(String noiDung) {
nhatKy.add(noiDung);
print('[LOG] $noiDung');
}
}

class TaiKhoanVIP extends TaiKhoan with GhiNhatKy {
TaiKhoanVIP(super.chuTaiKhoan, {super.soDu});

@override
void napTien(double soTien) {
super.napTien(soTien);
ghi('Nap $soTien vao tai khoan VIP');
}
}

void main() {
// Bước 1
final tk = TaiKhoan('Nguyen Van A', soDu: 100000);
tk.napTien(50000);
tk.rutTien(30000);
print(tk);

// Bước 2
final tkTietKiem = TaiKhoanTietKiem(
'Tran Thi B',
0.06,
soDu: 1000000,
);

tkTietKiem.congLaiThang();
tkTietKiem.congLaiThang();
tkTietKiem.rutTien(200000);

// Bước 3
final tkThanhToan = TaiKhoanThanhToan(
'Le Van C',
soDu: 500000,
);

print(tkThanhToan.inSaoKe());

// Bước 4
final tkVIP = TaiKhoanVIP(
'Pham Thi D',
soDu: 1000000,
);

tkVIP.napTien(200000);
tkVIP.napTien(300000);

print(tkVIP.nhatKy);

// Tai khoan tra gop
final traGop = TaiKhoanTraGop(
'Nguyen Van E',
soDu: 1000000,
soNoConLai: 300000,
);

traGop.rutTien(200000);

print('So no con lai: ${traGop.soNoConLai}');
print('So du: ${traGop.soDu}');
}