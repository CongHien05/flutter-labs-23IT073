# Lab 09 — Clima

Clima mở ở Đà Nẵng và tải thời tiết từ Open-Meteo. Có nhiệt độ, độ ẩm, gió, trạng thái hiện tại và ba ngày dự báo. Tìm thành phố theo tên, chọn đúng khu vực và lưu thành phố yêu thích trên thiết bị. Vị trí hiện tại là tùy chọn.

```powershell
cd lab09_clima
flutter pub get
flutter run
```

Cần Internet để lấy thời tiết và tìm thành phố. Open-Meteo cung cấp API không cần khóa cho mục đích phi thương mại. Dự báo dựa trên mô hình thời tiết của nhà cung cấp. [Dự báo Open-Meteo](https://open-meteo.com/en/docs) · [API tìm địa danh](https://open-meteo.com/en/docs/geocoding-api).

Mở `lib/services/networking.dart` và `lib/services/weather.dart` để trình bày HTTP, JSON và mã thời tiết. `lib/screens/location_screen.dart` và `lib/screens/city_screen.dart` đưa các trạng thái tải, lỗi và kết quả lên giao diện. `lib/services/favorites.dart` xử lý lưu cục bộ.
