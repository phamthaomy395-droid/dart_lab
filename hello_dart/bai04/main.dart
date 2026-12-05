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