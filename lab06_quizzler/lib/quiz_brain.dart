import 'question.dart';

class QuizBrain {
  static const questions = [
    Question(
      topic: 'Flutter',
      text: 'Dùng Expanded bên trong Row có thể cho một widget chiếm phần chiều ngang còn lại.',
      answer: true,
      explanation:
          'Expanded phân chia không gian còn lại của Row theo giá trị flex.',
    ),
    Question(
      topic: 'Flutter',
      text: 'Navigator.pop luôn mở thêm một màn hình mới.',
      answer: false,
      explanation: 'Navigator.pop đóng màn hình trên cùng. Navigator.push mới thêm màn hình.',
    ),
    Question(
      topic: 'Flutter',
      text: 'ListView.builder tạo phần tử theo nhu cầu khi danh sách cuộn.',
      answer: true,
      explanation:
          'Builder tạo widget theo chỉ số khi cần, hữu ích với danh sách dài.',
    ),
    Question(
      topic: 'Dart',
      text: 'Một danh sách khai báo final luôn cấm thêm phần tử.',
      answer: false,
      explanation: 'final khóa việc gán lại biến. Một List có thể thay đổi vẫn cho phép gọi add.',
    ),
    Question(
      topic: 'Dart',
      text: 'await có thể chờ Future mà vẫn cho vòng lặp sự kiện xử lý công việc khác.',
      answer: true,
      explanation: 'Khi chờ Future, hàm async tạm dừng tại await và tiếp tục khi có kết quả.',
    ),
    Question(
      topic: 'Dart',
      text: 'int? trong Dart biểu thị kiểu số nguyên cho phép giá trị null.',
      answer: true,
      explanation: 'Dấu ? cho phép biến nhận null bên cạnh các giá trị int.',
    ),
    Question(
      topic: 'Git',
      text: 'git add tự động đẩy tệp lên GitHub.',
      answer: false,
      explanation: 'git add cập nhật vùng staging cục bộ. git push gửi commit đến remote.',
    ),
    Question(
      topic: 'Git',
      text: 'Có thể tạo commit với các thay đổi đã đưa vào staging khi không có Internet.',
      answer: true,
      explanation: 'Commit được tạo trong kho Git cục bộ. Kết nối chỉ cần cho các thao tác với máy chủ từ xa.',
    ),
    Question(
      topic: 'Git',
      text: 'git status tự động sửa các xung đột merge.',
      answer: false,
      explanation: 'git status báo trạng thái và tệp xung đột. Bạn vẫn cần xử lý nội dung xung đột.',
    ),
    Question(
      topic: 'Cơ sở dữ liệu',
      text: 'Khóa chính giúp định danh duy nhất mỗi hàng trong bảng.',
      answer: true,
      explanation: 'Một khóa chính có thể gồm nhiều cột. Tổ hợp giá trị phải duy nhất và các cột khóa không nhận NULL.',
    ),
    Question(
      topic: 'Cơ sở dữ liệu',
      text: 'INNER JOIN luôn giữ cả hàng không có bản ghi khớp ở hai bảng.',
      answer: false,
      explanation: 'INNER JOIN chỉ giữ các cặp hàng khớp điều kiện. LEFT JOIN có thể giữ hàng không khớp bên trái.',
    ),
    Question(
      topic: 'Cơ sở dữ liệu',
      text: 'Trong SQL, WHERE có thể lọc hàng theo một điều kiện.',
      answer: true,
      explanation:
          'WHERE chỉ giữ những hàng có biểu thức điều kiện cho kết quả đúng.',
    ),
    Question(
      topic: 'IT cơ bản',
      text: 'Mã trạng thái HTTP 404 thường cho biết không tìm thấy tài nguyên được yêu cầu.',
      answer: true,
      explanation: '404 là Not Found. Máy chủ không tìm thấy tài nguyên hiện tại hoặc không muốn tiết lộ nó tồn tại.',
    ),
    Question(
      topic: 'IT cơ bản',
      text: 'Một byte theo cách dùng thông thường gồm 4 bit.',
      answer: false,
      explanation:
          'Một byte thông thường gồm 8 bit. Nhóm 4 bit được gọi là nibble.',
    ),
    Question(
      topic: 'IT cơ bản',
      text: 'RAM thông thường giữ nguyên dữ liệu khi máy tính mất điện.',
      answer: false,
      explanation: 'RAM thông thường là bộ nhớ khả biến. Dữ liệu trong đó mất đi khi ngừng cấp điện.',
    ),
  ];

  int _index = 0;
  int _correct = 0;
  bool? _selectedAnswer;

  Question get currentQuestion => questions[_index];
  int get questionNumber => _index + 1;
  int get total => questions.length;
  int get answered => _index + (_selectedAnswer == null ? 0 : 1);
  int get correct => _correct;
  int get incorrect => answered - correct;
  bool? get selectedAnswer => _selectedAnswer;
  bool get isLastQuestion => answered == total;

  void answer(bool value) {
    if (_selectedAnswer != null) return;
    _selectedAnswer = value;
    if (value == currentQuestion.answer) _correct++;
  }

  void nextQuestion() {
    if (_selectedAnswer == null || isLastQuestion) return;
    _index++;
    _selectedAnswer = null;
  }

  void reset() {
    _index = 0;
    _correct = 0;
    _selectedAnswer = null;
  }
}
