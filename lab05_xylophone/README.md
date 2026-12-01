# Lab 05 — Xylophone

Bảy phím Do, Re, Mi, Fa, Sol, La, Si tương ứng C5 đến B5. Chạm các phím nhanh để thử chuỗi nốt. App phản hồi trên phím và hiển thị nốt vừa chạm.

```powershell
cd lab05_xylophone
flutter pub get
flutter run
```

`lib/main.dart` khai báo phím và tương tác. `lib/note_player.dart` tải trước một trình phát cho mỗi nốt qua `audioplayers` và giải phóng khi rời màn hình. Bảy WAV mono PCM được tổng hợp riêng, không dùng bản nhạc bên ngoài. Có thể tạo lại bằng `python tool/generate_notes.py`.
