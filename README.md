# Lab 4 – Flutter UI Fundamentals

## 1. Tổng quan dự án
Dự án này là bài thực hành Lab 4, được xây dựng nhằm mục đích giúp sinh viên làm quen và thực hành thiết kế giao diện người dùng (UI) bằng hệ thống Widget cốt lõi của Flutter. 

Ứng dụng bao gồm một màn hình chính đóng vai trò điều hướng và 5 màn hình tương ứng với 5 bài tập thực hành các khái niệm khác nhau về UI trong Flutter.

## 2. Cấu trúc thư mục
Dự án áp dụng kiến trúc phân chia thư mục mô-đun hóa để mã nguồn rõ ràng và dễ bảo trì:

```text
lab4_ui_fundamentals/
├── lib/
│   ├── models/
│   │   └── item_model.dart        # Lớp dữ liệu cho danh sách
│   ├── screens/
│   │   ├── home_screen.dart       # Màn hình điều hướng chính
│   │   ├── exercise_1_screen.dart # Bài 1: Core Widgets
│   │   ├── exercise_2_screen.dart # Bài 2: Input Widgets
│   │   ├── exercise_3_screen.dart # Bài 3: Layout Basics
│   │   ├── exercise_4_screen.dart # Bài 4: App Structure & Theme
│   │   └── exercise_5_screen.dart # Bài 5: Debugging UI
│   └── main.dart                  # Điểm khởi chạy ứng dụng

Cách giải quyết vấn đề để hoàn thiện ứng dụng
Trong suốt dự án, chúng ta đã đối mặt với 5 nhóm vấn đề chính về giao diện và giải quyết chúng bằng các công cụ của Flutter như sau:

## Vấn đề 1: Hiển thị các nội dung tĩnh cơ bản (Bài tập 1)

Thử thách: Cần hiển thị văn bản, hình ảnh, biểu tượng và danh sách thông tin người dùng lên màn hình.

Giải pháp: Sử dụng các StatelessWidget (Widget không trạng thái) vì dữ liệu không thay đổi. Áp dụng Text cho chữ, Image.network cho ảnh từ web, Icon cho biểu tượng, và kết hợp Card với ListTile để tạo ra một thẻ thông tin gọn gàng, có sẵn các vị trí (leading, title, subtitle, trailing) dễ căn chỉnh.

Vấn đề 2: Lấy dữ liệu đầu vào và tương tác với người dùng (Bài tập 2)

Thử thách: Làm sao để thanh trượt (Slider), nút gạt (Switch) hoạt động trơn tru và ngày tháng được cập nhật lên màn hình khi người dùng chọn?

Giải pháp: Chuyển sang sử dụng StatefulWidget (Widget có trạng thái). Khai báo các biến lưu trữ giá trị (như _sliderValue, _switchValue) và bọc các đoạn mã thay đổi giá trị bên trong hàm setState(). Lệnh này báo cho Flutter biết giao diện cần được vẽ lại với dữ liệu mới.

Vấn đề 3: Sắp xếp các thành phần UI thành bố cục hoàn chỉnh (Bài tập 3)

Thử thách: Cần sắp xếp nhiều phần tử theo chiều dọc, chiều ngang và có một danh sách cuộn được mà không bị lỗi giao diện.

Giải pháp: Sử dụng Column để xếp dọc và Row để xếp ngang. Để quản lý danh sách dài, chúng ta dùng ListView.builder kết hợp với một lớp dữ liệu ItemModel tự định nghĩa. Việc này giúp tự động hóa việc tạo danh sách dựa trên mảng dữ liệu thay vì sao chép mã nhiều lần.

Vấn đề 4: Xây dựng bộ khung chuẩn và thêm chế độ tối (Bài tập 4)

Thử thách: Cần một cấu trúc màn hình chuyên nghiệp (có thanh tiêu đề, thân trang, nút nổi) và tính năng chuyển đổi giao diện Sáng/Tối.

Giải pháp: Bọc toàn bộ màn hình trong Scaffold – widget cung cấp sẵn bộ khung chuẩn của Material Design (gồm appBar, body, floatingActionButton). Để làm chế độ tối, chúng ta bọc Scaffold bằng widget Theme và thay đổi tham số data giữa ThemeData.light() và ThemeData.dark() thông qua biến trạng thái _isDarkMode.

Vấn đề 5: Xử lý các xung đột kích thước và không gian (Bài tập 5)

Thử thách: Flutter thường báo lỗi màn hình đỏ hoặc sọc vàng đen khi nội dung vượt quá màn hình (Overflow) hoặc các widget lồng nhau không xác định được chiều cao (ListView trong Column).

Giải pháp: * Dùng SingleChildScrollView để biến một khu vực cố định thành khu vực có thể cuộn được, giải quyết lỗi Overflow.

Dùng Expanded bọc bên ngoài ListView để báo cho Flutter biết danh sách này chỉ được phép chiếm phần không gian trống còn lại của Column, giải quyết lỗi chiều cao vô hạn.

Dùng Builder để lấy đúng BuildContext cục bộ khi gọi các hộp thoại (như DatePicker).