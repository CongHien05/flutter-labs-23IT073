# Hướng dẫn quay demo 9 Flutter Lab

Mỗi video theo thứ tự mã nguồn → lệnh Flutter → ứng dụng → thao tác → kết quả. Bắt đầu mỗi video từ thư mục gốc. Có thể chạy `flutter pub get` trước buổi quay nếu chưa cài các gói.

## Lab 01 — Black Diamond (35–45 giây)

1. **Mở mã nguồn.** Mở `lib/main.dart` và trình bày `IAmRichApp`, `Scaffold`, `AppBar`, `Image.asset`. Mở thêm `pubspec.yaml` ở khai báo `images/black_diamond.png`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab01_i_am_rich
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Mở màn hình Black Diamond. Cuộn nếu quay trên màn hình thấp để hiện đủ ảnh, tiêu đề và mô tả. Dữ liệu mẫu là ảnh kim cương đen có nền trong suốt.
5. **Hiển thị kết quả.** Ảnh nổi trên nền tối, dưới ảnh là tiêu đề vàng và mô tả tiếng Việt.

**Nếu được hỏi.** Flutter đóng gói ảnh trong assets. `LayoutBuilder` và `SingleChildScrollView` giúp bố cục căn giữa hoặc cuộn.

## Lab 02 — MiCard (50–60 giây)

1. **Mở mã nguồn.** Mở `lib/main.dart` và trình bày `MiCardPage`, `SkillRow`, `_copyGitHub`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab02_micard
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Cuộn từ avatar `CH` xuống kỹ năng. Ở dòng GitHub, bấm nút sao chép. Dùng hồ sơ có sẵn của Phạm Công Hiền, MSSV `23IT073`.
5. **Hiển thị kết quả.** Đúng họ tên, trường, học phần và kỹ năng. SnackBar báo đã sao chép `https://github.com/CongHien05`.

**Nếu được hỏi.** `StatelessWidget` cho hồ sơ tĩnh, tái sử dụng `SkillRow`, gọi `Clipboard.setData` bất đồng bộ và kiểm tra context còn tồn tại.

## Lab 03 — Dice (60–75 giây)

1. **Mở mã nguồn.** Mở `lib/main.dart` và trình bày `DicePage`, `_rollDice`, `_reset`, `DiceFace`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab03_dice
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Bấm **Gieo cả hai** 6 lần, chạm viên trái thêm 1 lần rồi bấm **Đặt lại**. Dùng các giá trị thực xuất hiện trong lần quay.
5. **Hiển thị kết quả.** Mỗi mặt trong 1–6, tổng 2–12. Khi chạm viên trái, viên phải giữ nguyên. Sau 7 lượt, có lịch sử từ #7 đến #3. Đặt lại về hai mặt 1, 0 lượt và lịch sử trống.

**Nếu được hỏi.** `Random.nextInt(6) + 1`, thay đổi trạng thái trong `setState`, cấu trúc lưu từng lượt và giới hạn danh sách.

## Lab 04 — Magic 8 Ball (50–60 giây)

1. **Mở mã nguồn.** Mở `lib/main.dart` và trình bày `answers`, `_askBall`, `AnimatedSwitcher`, `OrbitPainter`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab04_magic_8_ball
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Nghĩ câu “Hôm nay mình có hoàn thành bài không?”. Bấm **Hỏi quả cầu**, rồi chạm quả cầu thêm hai lần.
5. **Hiển thị kết quả.** Có câu tiếng Việt trong danh sách 18 câu. Câu liền kề khác nhau, chuyển mờ nhẹ và bộ đếm lên 3.

**Nếu được hỏi.** Chọn ngẫu nhiên bằng chỉ số, loại chỉ số vừa xuất hiện và dùng `ValueKey` cho hiệu ứng chuyển câu.

## Lab 05 — Xylophone (60–75 giây)

1. **Mở mã nguồn.** Mở `lib/main.dart` để trình bày `_playSound` và `NoteKey`, `lib/note_player.dart` để trình bày `NotePlayer`, rồi mở `pubspec.yaml` ở khai báo `assets/`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab05_xylophone
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Chạm Do → Mi → Sol → Do, sau đó chơi từ Do đến Si nhanh hơn. Bật âm thanh trên thiết bị để thu tiếng trong video.
5. **Hiển thị kết quả.** Phím phản hồi khi chạm và dòng nốt gần nhất đổi theo thao tác. Nghe chuỗi nốt, cuối lượt hiện `Si · B5`.

**Nếu được hỏi.** Asset WAV đóng gói cùng app, mỗi nốt có AudioPool riêng để tải trước và chơi liên tiếp. `dispose` dọn trình phát.

## Lab 06 — IT Quiz (90–120 giây)

1. **Mở mã nguồn.** Mở `lib/question.dart` để trình bày `Question`, `lib/quiz_brain.dart` để trình bày `QuizBrain.answer`, `nextQuestion`, `reset`, rồi đến `lib/main.dart` với `QuizPage` và `QuizResult`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab06_quizzler
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Chọn **Đúng** ở câu 1, đọc giải thích rồi bấm **Câu tiếp theo**. Ở câu 2, cũng chọn **Đúng** để minh họa đáp án sai. Trả lời 13 câu còn lại, bấm **Xem kết quả** rồi **Chơi lại**.
5. **Hiển thị kết quả.** Câu 1 báo chính xác. Câu 2 báo chưa chính xác và giải thích `Navigator.pop`. Điểm cuối khớp số câu đã trả lời đúng. Chơi lại về câu 1 và điểm 0–0.

**Nếu được hỏi.** Tách model khỏi giao diện, chỉ ghi nhận đáp án một lần, tiến trình tính theo số câu đã trả lời và điều hướng qua màn kết quả.

## Lab 07 — 24 giờ trước deadline (75–90 giây)

1. **Mở mã nguồn.** Mở `lib/story.dart` với `Story` và `Choice`, `lib/story_brain.dart` với `stories`, `choose`, `restart`, rồi đến `lib/main.dart` với `StoryPage`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab07_destini
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Lượt 1 chọn **Nhắn bạn trong nhóm** → **Gộp nhánh của bạn ấy** → **Gọi bạn rà lại bản gộp**. Bấm **Bắt đầu lại**. Lượt 2 chọn **Tự lần theo log** → **Đọc tài liệu của List** → **Chạy thêm ca dữ liệu rỗng** → **Cài sạch và kiểm tra lần cuối**.
5. **Hiển thị kết quả.** Hai kết thúc tương ứng là **Một bàn tay nữa** và **Bản nộp qua cả hai ca**. Khởi động lại đưa về mốc 24 giờ.

**Nếu được hỏi.** `nextStory` là chỉ số của nút kế tiếp. Nút không có lựa chọn là kết thúc. Test duyệt toàn bộ 14 đường dẫn.

## Lab 08 — BMI (50–65 giây)

1. **Mở mã nguồn.** Mở `lib/main.dart` với `MeasurementInput` và `_calculate`, `lib/calculator_brain.dart` với `calculateBMI`, rồi đến `lib/result_page.dart` với `ResultPage`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab08_bmi_calculator
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Dùng mặc định 170 cm và 65 kg. Bấm **Tính BMI**, đọc màn kết quả, bấm **Tính lại** rồi chạm **Tăng cân nặng** để đổi thành 66 kg và tính thêm một lần.
5. **Hiển thị kết quả.** Kết quả lần đầu `22,5`, lần sau `22,8`. Màn hình ghi rõ số đo dùng để tính và phạm vi tham khảo của chỉ số.

**Nếu được hỏi.** Đổi cm sang m trước khi bình phương, tách widget nhập, kiểm tra phạm vi và dùng `Navigator.pop` để trở về số đo vừa nhập.

## Lab 09 — Clima (80–100 giây)

1. **Mở mã nguồn.** Mở `lib/services/networking.dart` để trình bày `NetworkHelper.getData`, `lib/services/weather.dart` với `WeatherModel` và `WeatherReport.fromJson`, và `lib/services/favorites.dart` với `FavoritesStore`. Mở `lib/screens/location_screen.dart` với `_loadWeather` và `lib/screens/city_screen.dart` với `_submit`.
2. **Chạy Flutter.** Chạy lệnh sau từ thư mục gốc.

   ```powershell
   cd lab09_clima
   flutter run
   ```

3. **Hiển thị ứng dụng.** Chờ màn hình chính xuất hiện.
4. **Thao tác với dữ liệu mẫu.** Khi có Internet, đợi thời tiết Đà Nẵng. Bấm **Tìm thành phố**, nhập `Hanoi`, bấm **Tìm kiếm** rồi chọn **Hà Nội**. Bấm biểu tượng lưu, mở lại app rồi chọn thành phố trong yêu thích. Thử chuỗi `zzzzxzzzz` để minh họa trạng thái trống.
5. **Hiển thị kết quả.** Đà Nẵng mở mặc định. Sau khi chọn Hà Nội, số liệu và dự báo lấy từ API. Thành phố yêu thích còn sau khi khởi động lại. Chuỗi không khớp hiện thông báo phù hợp. Các số liệu thay đổi theo thời điểm quay.

**Nếu được hỏi.** `await` HTTP, giải mã JSON, dùng mã thời tiết để chọn nhãn, xử lý lỗi/timeout và ghi danh sách bằng `SharedPreferencesAsync`.
