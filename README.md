# Flutter Labs · 23IT073

**Phạm Công Hiền** · 23IT073

Phát triển ứng dụng di động đa nền tảng (1)

Đại học Công nghệ Thông tin và Truyền thông Việt – Hàn

Repository gồm chín project Flutter độc lập. Mỗi lab có `pubspec.yaml`, mã nguồn và bộ test riêng.

| Lab | Ứng dụng | Nội dung thực hành |
| --- | --- | --- |
| 01 | [Black Diamond](lab01_i_am_rich/README.md) | Scaffold, AppBar, ảnh asset và bố cục. |
| 02 | [MiCard](lab02_micard/README.md) | Widget hồ sơ, vùng nhớ tạm và SnackBar. |
| 03 | [Dice](lab03_dice/README.md) | StatefulWidget, Random, tổng điểm và lịch sử. |
| 04 | [Magic 8 Ball](lab04_magic_8_ball/README.md) | Câu trả lời ngẫu nhiên và chuyển cảnh nhẹ. |
| 05 | [Xylophone](lab05_xylophone/README.md) | Flutter package, âm thanh từ assets và tải trước. |
| 06 | [IT Quiz](lab06_quizzler/README.md) | Model câu hỏi, giải thích và kết quả. |
| 07 | [24 giờ trước deadline](lab07_destini/README.md) | Cốt truyện phân nhánh, kết thúc và khởi động lại. |
| 08 | [BMI](lab08_bmi_calculator/README.md) | Widget nhập liệu tái sử dụng và điều hướng. |
| 09 | [Clima](lab09_clima/README.md) | HTTP, JSON, async/await và dữ liệu cục bộ. |

## Chạy một lab

Từ thư mục gốc, vào thư mục lab muốn chạy rồi dùng Flutter. Ví dụ:

```powershell
cd lab03_dice
flutter pub get
flutter run
```

Môi trường kiểm tra dùng Flutter 3.47.9 và Dart 3.13.7. Lab 09 cần Internet và dùng Open-Meteo cho mục đích phi thương mại. Tùy chọn dùng vị trí chỉ xin quyền khi được bấm.

Trên Windows, với Lab 05 và 09, Flutter có thể yêu cầu Developer Mode để tạo symlink cho plugin desktop. Khi chỉ chạy Android, có thể dùng `$env:FLUTTER_WINDOWS='false'` và `flutter run -d <device-id>` trong cùng phiên PowerShell.

## Tài liệu

- [Kịch bản quay demo](docs/DEMO-GUIDE.md)
- [Rà soát và thay đổi từng lab](docs/LAB-CHANGES.md)
- [Báo cáo kiểm thử](docs/TEST-REPORT.md)
