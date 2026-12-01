# Thay đổi trong 9 Flutter Lab

## Rà soát trước triển khai

Mốc rà soát là `fc6dbae` trên `main`. Git không báo thay đổi cục bộ ở thời điểm bắt đầu. Nhánh làm việc là `feat/personalize-flutter-labs`.

| Lab | Trước khi chỉnh sửa | Thay đổi dự kiến | Kiến thức giữ lại |
| --- | --- | --- | --- |
| 01 | Ảnh kim cương nền xanh xám. Test còn gọi lớp đếm số mẫu. | Phòng trưng bày Black Diamond, hình cắt giác tự dựng và chú thích ngắn. | Scaffold, AppBar, Image, Text, bố cục. |
| 02 | Thẻ xanh dùng ảnh và thông tin của một sinh viên khác. | Thẻ sinh viên 23IT073 với monogram, trường, kỹ năng và GitHub. | StatelessWidget, bố cục, widget tái sử dụng. |
| 03 | Gieo riêng từng viên hoặc gieo cả hai, có tổng. | Mặt xúc xắc vẽ bằng widget, đếm lượt, lịch sử 5 lượt và đặt lại. | Random, StatefulWidget, setState. |
| 04 | Chạm ảnh để đổi giữa 5 câu trả lời tiếng Anh. | Quả cầu vũ trụ với câu trả lời tiếng Việt, chuyển cảnh nhẹ và bộ đếm. | Xử lý tương tác và chọn ngẫu nhiên. |
| 05 | Bảy phím dùng một AudioPlayer mới mỗi lần nhấn. | Phím theo dáng thanh đàn, asset WAV tổng hợp, tải sẵn và tái sử dụng trình phát. | Flutter packages, asset và phát âm thanh. |
| 06 | 10 câu Flutter/Dart tiếng Anh, chuyển câu ngay sau trả lời. | 15 câu IT tiếng Việt, giải thích theo câu, tiến trình, kết quả và chơi lại. | Question, QuizBrain, quản lý trạng thái. |
| 07 | Truyện lạc đường có 8 nút và 2 kết thúc. | Truyện đồ án với ít nhất 12 nút, 4 kết thúc và kiểm thử toàn bộ đường đi. | Story, Choice, StoryBrain và điều hướng. |
| 08 | Tuổi và giới tính không tham gia công thức, kết quả áp ngưỡng người lớn. | Hai số đo có điều khiển và kiểm tra đầu vào, kết quả BMI số trung tính. | Widget tái sử dụng, công thức, Navigator. |
| 09 | Khởi động bằng vị trí hiện tại, cần thiết lập khóa và thiếu tệp màn hình chính được import. | Đà Nẵng mặc định, thời tiết thực từ Open-Meteo, tìm theo danh sách, lưu yêu thích và dự báo. | HTTP, JSON, async/await. |

Hai scaffold Xylophone đếm số mẫu bị lồng trong Lab 04, tách biệt với Xylophone ở thư mục gốc. Phạm vi bàn giao gồm đúng chín project cấp gốc.
## Thay đổi đã triển khai

### Lab 01 — Black Diamond

- **Sau khi chỉnh sửa.** Phòng trưng bày nền than với điểm nhấn vàng, ảnh PNG nguyên bản có alpha, chú thích và khả năng cuộn khi cần.
- **Tệp quan trọng.** `lib/main.dart`, `images/black_diamond.png`, `pubspec.yaml`, `test/widget_test.dart`.
- **Lý do.** Ảnh cắt giác tạo điểm nhìn chính và nội dung giải thích được trong một màn hình. Ảnh được tạo bằng OpenAI ImageGen.

### Lab 02 — MiCard

- **Sau khi chỉnh sửa.** Hồ sơ đúng sinh viên và trường, chữ CH thay ảnh, kỹ năng Flutter/Dart/Git và sao chép GitHub có phản hồi.
- **Tệp quan trọng.** `lib/main.dart`, `pubspec.yaml`, `test/widget_test.dart`.
- **Lý do.** Thông tin có thể kiểm chứng từ yêu cầu và thao tác sao chép giúp dùng link ngay.

### Lab 03 — Dice

- **Sau khi chỉnh sửa.** Bàn xanh, mặt chấm màu ngà bằng Flutter widget, gieo riêng hoặc hai viên, tổng, bộ đếm và năm bản ghi mới nhất. Đặt lại trả về cặp 1–1.
- **Tệp quan trọng.** `lib/main.dart`, `pubspec.yaml`, `test/widget_test.dart`.
- **Lý do.** Lịch sử cho phép nhìn lại từng lượt và widget mặt chấm minh họa bố cục.

### Lab 04 — Magic 8 Ball

- **Sau khi chỉnh sửa.** Quả cầu và quỹ đạo tự vẽ, 18 câu tiếng Việt, tránh lặp liền nhau, đếm lượt và hiệu ứng chuyển câu. Hai scaffold Xylophone lồng nhầm đã được gỡ.
- **Tệp quan trọng.** `lib/main.dart`, `pubspec.yaml`, `test/widget_test.dart`.
- **Lý do.** Nội dung phù hợp sinh viên và có thể dùng ngoại tuyến. Chín project cấp gốc là các ứng dụng chạy độc lập.

### Lab 05 — Xylophone

- **Sau khi chỉnh sửa.** Bảy thanh đàn riêng màu có phản hồi, WAV tổng hợp C5–B5, preload và tái sử dụng `AudioPool` theo nốt.
- **Tệp quan trọng.** `lib/main.dart`, `lib/note_player.dart`, `assets/note*.wav`, `tool/generate_notes.py`.
- **Lý do.** Âm thanh có nguồn rõ ràng, kiểm chứng được tần số và tiết kiệm việc tạo trình phát mới.

### Lab 06 — IT Quiz

- **Sau khi chỉnh sửa.** 15 câu Việt hóa có lời giải, năm nhóm chủ đề, đếm đúng/sai, tiến trình, màn kết quả, chơi lại.
- **Tệp quan trọng.** `lib/main.dart`, `lib/question.dart`, `lib/quiz_brain.dart`, `test/widget_test.dart`.
- **Lý do.** Thêm bước đọc giải thích trước khi chuyển câu. Nội dung trải đều các kiến thức nhập môn.

### Lab 07 — 24 giờ trước deadline

- **Sau khi chỉnh sửa.** 13 nút, 4 kết thúc, 14 đường đi từ đầu. Câu chuyện có xử lý lỗi dữ liệu, conflict và quyết định trước giờ nộp.
- **Tệp quan trọng.** `lib/main.dart`, `lib/story.dart`, `lib/story_brain.dart`, `test/widget_test.dart`.
- **Lý do.** Các lựa chọn dẫn tới hậu quả dễ phân biệt. Test duyệt toàn bộ đường dẫn để phát hiện nhánh hỏng.

### Lab 08 — BMI

- **Sau khi chỉnh sửa.** Hai đơn vị cm/kg, slider và nút tăng giảm, phạm vi nhập hợp lệ, màn kết quả trung tính và Tính lại.
- **Tệp quan trọng.** `lib/main.dart`, `lib/calculator_brain.dart`, `lib/result_page.dart`, `test/`.
- **Lý do.** Tập trung vào công thức và hai biến thực sự sử dụng. Kết quả dùng để tham khảo; cách diễn giải cho trẻ em và thanh thiếu niên phụ thuộc tuổi, giới tính.

### Lab 09 — Clima

- **Sau khi chỉnh sửa.** Đà Nẵng mặc định, có độ ẩm, gió, trạng thái, dự báo 3 ngày, tìm có danh sách, lưu yêu thích và vị trí tùy chọn. Có tải, thử lại và báo không tìm thấy.
- **Tệp quan trọng.** `lib/screens/`, `lib/services/`, `pubspec.yaml`, `test/widget_test.dart`.
- **Lý do.** Open-Meteo phù hợp với demo phi thương mại, dùng dữ liệu thực qua HTTP và dễ chạy mà không cần thiết lập khóa.

## Nguồn đối chiếu

- Câu hỏi IT được đối chiếu với tài liệu chính thức theo chủ đề. [Flutter](https://docs.flutter.dev/ui/interactivity) · [Dart](https://dart.dev/language) · [Git](https://git-scm.com/docs) · [PostgreSQL](https://www.postgresql.org/docs/current/tutorial.html) · [HTTP](https://www.rfc-editor.org/rfc/rfc9110.html).
- Tham chiếu cho giới hạn diễn giải BMI. [CDC](https://www.cdc.gov/bmi/child-teen-calculator/index.html).
- Thông tin dữ liệu và đơn vị thời tiết. [Open-Meteo Forecast](https://open-meteo.com/en/docs) · [Geocoding](https://open-meteo.com/en/docs/geocoding-api).
