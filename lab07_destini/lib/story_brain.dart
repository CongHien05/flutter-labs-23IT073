import 'story.dart';

class StoryBrain {
  static const stories = [
    Story(
      timeLeft: '24 giờ',
      title: 'Build đỏ ngay đêm trước hạn',
      text: 'Bạn còn đúng 24 giờ. App văng khi mở màn hình nộp bài. Cốc cà phê thì đã hoàn thành nhiệm vụ từ lâu.',
      choices: [
        Choice(text: 'Tự lần theo log', nextStory: 1),
        Choice(text: 'Nhắn bạn trong nhóm', nextStory: 2),
      ],
    ),
    Story(
      timeLeft: '22 giờ',
      title: 'Log chỉ đúng một dòng',
      text: 'Lỗi xảy ra khi danh sách rỗng. Log chỉ vào đoạn mở phần tử đầu tiên, ngay trước dòng TODO bạn viết tuần trước.',
      choices: [
        Choice(text: 'Đọc tài liệu của List', nextStory: 3),
        Choice(text: 'Thử xử lý bằng một giá trị tạm', nextStory: 4),
      ],
    ),
    Story(
      timeLeft: '21 giờ',
      title: 'Có người xem cùng',
      text: 'Bạn cùng nhóm gửi một bản sửa cho dữ liệu rỗng và nhắc rằng bản đó sửa cùng tệp bạn vừa đụng tới.',
      choices: [
        Choice(text: 'Gộp nhánh của bạn ấy', nextStory: 5),
        Choice(text: 'Cùng chạy lại trên máy khác', nextStory: 6),
      ],
    ),
    Story(
      timeLeft: '18 giờ',
      title: 'Tìm được nguyên nhân',
      text: 'Tài liệu nói danh sách rỗng không có phần tử đầu tiên. Bạn thêm trạng thái trống và chạy lại được luồng chính.',
      choices: [
        Choice(text: 'Chạy thêm ca dữ liệu rỗng', nextStory: 7),
        Choice(text: 'Đóng gói ngay', nextStory: 8),
      ],
    ),
    Story(
      timeLeft: '16 giờ',
      title: 'Chạy được… một nửa',
      text: 'Giá trị tạm giúp qua màn đầu, nhưng màn tiếp theo lại hiển thị tên người dùng là Không rõ.',
      choices: [
        Choice(text: 'Thay bản vá bằng xử lý dữ liệu rỗng', nextStory: 7),
        Choice(text: 'Giữ bản vá để kịp nộp', nextStory: 8),
      ],
    ),
    Story(
      timeLeft: '12 giờ',
      title: 'Git báo conflict',
      text: 'Hai người sửa cùng đoạn. Bạn mở tệp để xem cả hai phần, rồi nghe đồng đội nói: “Đừng chọn cả hai chỉ vì thấy nút đẹp.”',
      choices: [
        Choice(text: 'Đối chiếu và gộp từng phần', nextStory: 7),
        Choice(text: 'Gọi bạn rà lại bản gộp', nextStory: 12),
      ],
    ),
    Story(
      timeLeft: '8 giờ',
      title: 'Máy khác, lỗi khác',
      text: 'Máy bạn cùng nhóm dùng bộ dữ liệu cũ. App mở được nhưng thao tác lưu chưa hoạt động với dữ liệu đó.',
      choices: [
        Choice(text: 'Sửa và chạy lại dữ liệu cũ', nextStory: 7),
        Choice(text: 'Quay demo luồng chạy ổn', nextStory: 9),
      ],
    ),
    Story(
      timeLeft: '3 giờ',
      title: 'Danh sách kiểm tra',
      text: 'Ca dữ liệu rỗng và dữ liệu cũ đều qua. Bạn vẫn còn thời gian cài lại APK để chắc mình đang kiểm tra đúng bản.',
      choices: [
        Choice(text: 'Cài sạch và kiểm tra lần cuối', nextStory: 10),
        Choice(text: 'Gửi bản hiện tại kèm ghi chú', nextStory: 9),
      ],
    ),
    Story(
      timeLeft: '1 giờ',
      title: 'Tệp nộp đã sẵn sàng',
      text: 'Bạn có một APK và một đoạn clip. Cổng nộp báo còn một giờ. Clip đang hiển thị bản dựng cũ hơn APK.',
      choices: [
        Choice(text: 'Sửa clip và gửi bản có ghi chú', nextStory: 9),
        Choice(text: 'Tải APK lên ngay', nextStory: 11),
      ],
    ),
    Story(
      timeLeft: 'Còn ít phút',
      title: 'Nộp đúng hạn với ghi chú',
      text: 'Bạn nộp đúng hạn và ghi rõ luồng đã kiểm tra. Khi trình bày, bạn biết phần nào có thể mở lên ngay và phần nào cần giải thích.',
      choices: [],
    ),
    Story(
      timeLeft: 'Còn ít phút',
      title: 'Bản nộp qua cả hai ca',
      text: 'APK cài sạch và chạy qua cả hai ca kiểm tra. Bạn gửi đúng tệp, sau đó mới đóng tab deadline.',
      choices: [],
    ),
    Story(
      timeLeft: 'Hết giờ',
      title: 'Clip và APK lệch phiên bản',
      text: 'Cổng nhận tệp kịp giờ. Khi mở clip để so lại, bạn thấy màn demo khác APK. Bạn ghi chú sự khác biệt để giải thích khi trình bày.',
      choices: [],
    ),
    Story(
      timeLeft: 'Kết thúc',
      title: 'Một bàn tay nữa',
      text: 'Cả nhóm kịp tìm ra một lỗi mới trong cuộc gọi và phân công xử lý. Bạn xin nộp lại bản sửa, kèm mô tả cụ thể phần còn thiếu.',
      choices: [],
    ),
  ];

  int _currentStoryIndex = 0;

  int get currentIndex => _currentStoryIndex;
  Story get currentStory => stories[_currentStoryIndex];
  bool get isFinished => currentStory.choices.isEmpty;

  void choose(int choiceIndex) {
    final choices = currentStory.choices;
    if (choiceIndex < 0 || choiceIndex >= choices.length) return;
    _currentStoryIndex = choices[choiceIndex].nextStory;
  }

  void restart() {
    _currentStoryIndex = 0;
  }
}
