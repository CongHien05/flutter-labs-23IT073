# Lab 03 — Dice

Bàn xúc xắc hai viên. Gieo riêng mỗi viên bằng cách chạm mặt xúc xắc, hoặc gieo cả hai. Mỗi thao tác tính một lượt. Lịch sử giữ năm lượt gần nhất và có thể đặt lại.

```powershell
cd lab03_dice
flutter pub get
flutter run
```

Trong `lib/main.dart`, `DiceFace` sắp xếp chấm bằng widget, còn `DicePage` cập nhật kết quả và lịch sử với `setState`.
