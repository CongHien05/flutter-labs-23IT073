# Báo cáo kiểm thử Flutter Labs

Chạy ngày 02/12/2026 trên Windows 10 với Flutter 3.47.9, Dart 3.13.7 và Android SDK 36.1. Nhánh kiểm thử là `feat/personalize-flutter-labs`.

## Phân tích, test và build APK

Các lệnh chạy trong từng project là `flutter pub get`, `dart format lib test`, `flutter analyze --no-pub`, `flutter test --no-pub` và `flutter build apk --debug --no-pub`. Tham số `--no-pub` dùng kết quả của bước tải dependency trước đó.

| Lab | Ứng dụng | Pub get | Format | Analyze | Test | APK debug |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | [I Am Rich](../lab01_i_am_rich/README.md) | Đạt | Đạt | Đạt | 1 đạt | Đạt |
| 2 | [MiCard](../lab02_micard/README.md) | Đạt | Đạt | Đạt | 1 đạt | Đạt |
| 3 | [Dice](../lab03_dice/README.md) | Đạt | Đạt | Đạt | 1 đạt | Đạt |
| 4 | [Magic 8 Ball](../lab04_magic_8_ball/README.md) | Đạt | Đạt | Đạt | 1 đạt | Đạt |
| 5 | [Xylophone](../lab05_xylophone/README.md) | Đạt | Đạt | Đạt | 1 đạt | Đạt |
| 6 | [IT Quiz](../lab06_quizzler/README.md) | Đạt | Đạt | Đạt | 2 đạt | Đạt |
| 7 | [24 giờ trước deadline](../lab07_destini/README.md) | Đạt | Đạt | Đạt | 2 đạt | Đạt |
| 8 | [BMI](../lab08_bmi_calculator/README.md) | Đạt | Đạt | Đạt | 3 đạt | Đạt |
| 9 | [Clima](../lab09_clima/README.md) | Đạt | Đạt | Đạt | 2 đạt | Đạt |

Có **14 test đạt**. APK của từng lab nằm dưới `build/app/outputs/flutter-apk/app-debug.apk` trong thư mục lab. Trên máy kiểm thử, Lab 05 và 09 dùng `FLUTTER_WINDOWS=false` và `FLUTTER_LINUX=false` trong tiến trình xác minh Android để tránh yêu cầu symlink của plugin desktop.

## Phạm vi test tự động

- **Lab 1.** Ảnh asset, tiêu đề, màn hình 360 × 640.
- **Lab 2.** Hồ sơ và đường dẫn GitHub gửi đến clipboard.
- **Lab 3.** 35 lượt gieo hai viên, gieo riêng, tổng, giới hạn 5 lượt và đặt lại.
- **Lab 4.** 18 câu trả lời, 12 lượt hỏi, kiểm tra không lặp liền nhau.
- **Lab 5.** 7 phím đúng chỉ số asset và chuỗi chạm lặp.
- **Lab 6.** Đủ 15 câu, 5 chủ đề, giải thích, điểm 14/15, chọn một lần và chơi lại.
- **Lab 7.** Duyệt 14 đường đến 4 kết thúc từ 13 nút, kiểm tra không vòng lặp, tương tác và khởi động lại.
- **Lab 8.** Công thức, dữ liệu ngoài phạm vi, giao diện 320 × 600, kết quả và tính lại.
- **Lab 9.** HTTP giả lập trong test cho tải, lỗi và thử lại, tìm có/không có kết quả, lưu yêu thích và dự báo.

## Tài nguyên âm thanh và dịch vụ thời tiết

- Bảy WAV đều là PCM mono, 16 bit, 44.100 Hz, dài 0,36 giây. Các tần số đo được theo thứ tự Do, Re, Mi, Fa, Sol, La, Si là 523,25 · 587,33 · 659,26 · 698,46 · 783,99 · 880,00 · 987,77 Hz. Sai số nhỏ hơn 1 Hz so với nốt đích. Chưa đo độ trễ âm thanh trên thiết bị thật.
- Gọi trực tiếp Open-Meteo đã nhận được thời tiết Đà Nẵng kèm dự báo ba ngày và kết quả tìm Hà Nội. Giá trị trong test được cung cấp qua HTTP giả lập. [Open-Meteo Forecast](https://open-meteo.com/en/docs) · [Geocoding](https://open-meteo.com/en/docs/geocoding-api).

## Kiểm thử trên Android

Đã cài APK debug và chạy thao tác chính của **9/9 lab** trên AVD Android API 35 ở độ phân giải 480 × 854. Trong các màn hình đã mở, kiểm tra ảnh và log Flutter không phát hiện lỗi overflow. AVD dùng bộ dựng hình thay thế Impeller khi chạy kiểm thử.

| Lab | Thao tác đã quan sát | Trước chỉnh sửa | Sau chỉnh sửa |
| --- | --- | --- | --- |
| 01 | Mở trang Black Diamond, kiểm tra hình, tiêu đề và chú thích. | [Ảnh trước](../build/lab-review/screenshots/before/lab01_i_am_rich.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab01_i_am_rich.png) |
| 02 | Kiểm tra hồ sơ, cuộn đến GitHub và bấm sao chép. SnackBar báo đã sao chép. | [Ảnh trước](../build/lab-review/screenshots/before/lab02_micard.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab02_micard.png) |
| 03 | Gieo cả hai, xác nhận lượt tăng và đặt lại về 0. | [Ảnh trước](../build/lab-review/screenshots/before/lab03_dice.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab03_dice.png) |
| 04 | Hỏi quả cầu, xác nhận bộ đếm lên 1. | [Ảnh trước](../build/lab-review/screenshots/before/lab04_magic_8_ball.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab04_magic_8_ball.png) |
| 05 | Chạm bảy phím, kiểm tra giao diện hiển thị nốt vừa chạm. | [Ảnh trước](../build/lab-review/screenshots/before/lab05_xylophone.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab05_xylophone.png) |
| 06 | Chọn Đúng ở câu đầu, đọc giải thích rồi chuyển sang câu 2. | [Ảnh trước](../build/lab-review/screenshots/before/lab06_quizzler.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab06_quizzler.png) |
| 07 | Đi đến kết thúc qua nhánh hỏi bạn và Git conflict rồi bắt đầu lại. | [Ảnh trước](../build/lab-review/screenshots/before/lab07_destini.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab07_destini.png) |
| 08 | Tính 170 cm / 65 kg, xem 22,5 và trở lại màn nhập. | [Ảnh trước](../build/lab-review/screenshots/before/lab08_bmi_calculator.png) | [Ảnh sau](../build/lab-review/screenshots/after/lab08_bmi_calculator.png) |
| 09 | Tải Đà Nẵng, tìm Hà Nội, lưu yêu thích qua lần mở lại và kiểm tra truy vấn không có kết quả. | Bản gốc lỗi build | [Ảnh sau](../build/lab-review/screenshots/after/lab09_clima.png) |

Ảnh và log được lưu cục bộ trong `build/lab-review/`. Lab 09 ở mốc `fc6dbae` không build được vì thiếu `lib/screens/location_screen.dart`. Tùy chọn GPS của Clima và hành vi trên iOS hoặc thiết bị vật lý chưa được xác minh.

Ảnh thao tác bổ sung gồm [lời giải IT Quiz](../build/lab-review/screenshots/after/lab06_quizzler-giai-thich.png), [kết thúc Destini](../build/lab-review/screenshots/after/lab07_destini-ket-thuc.png), [kết quả BMI](../build/lab-review/screenshots/after/lab08_bmi_calculator-ket-qua.png) và [tìm kiếm trống của Clima](../build/lab-review/screenshots/after/lab09_clima-khong-ket-qua.png).
