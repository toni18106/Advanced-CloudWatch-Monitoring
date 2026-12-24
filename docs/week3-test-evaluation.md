# Đánh giá kết quả kiểm thử CloudWatch – Tuần 3

## 1. Mục tiêu

Đánh giá khả năng giám sát tài nguyên Multi-AZ, phản ứng của hệ thống khi CPU tăng tải và cơ chế hạn chế thông báo cảnh báo trùng lặp.

## 2. Kết quả kiểm thử tải

Ngày thực hiện: 24/12/2026.

| Kịch bản | Thời lượng |
|---|---|
| Spike Test | 30 giây |
| Cool Down | 60 giây |
| Sustained Test | 12 phút |
| Recovery Test | 10 phút |

Tổng thời gian thực hiện: 23 phút 30 giây.

## 3. Đánh giá Dashboard Multi-AZ

- CPU AZ1 đạt mức cao nhất quan sát được khoảng 53,82%.
- Sau khi kết thúc tạo tải, CPU AZ1 giảm về khoảng 0,72%.
- CPU AZ2 duy trì ở mức thấp.
- Memory Usage dao động khoảng 22,4–26%.
- Disk Usage tương đối ổn định ở khoảng 24,44%.

Kết quả cho thấy Dashboard có khả năng hiển thị sự khác biệt về mức sử dụng tài nguyên giữa hai Availability Zone.

## 4. Đánh giá cơ chế cảnh báo

Composite Alarm ACW-5xx-Composite-MultiAZ chuyển sang trạng thái ALARM lúc 12:25:40 UTC và thực hiện thành công hành động SNS theo lịch sử cảnh báo.

Cảnh báo chuyển về trạng thái OK lúc 12:26:40 UTC.

Việc vô hiệu hóa hành động thông báo trực tiếp tại alarm thành phần và tập trung thông báo tại Composite Alarm giúp hạn chế thông báo trùng lặp.

Tuy nhiên, trạng thái OK của Composite Alarm không đồng nghĩa với việc tất cả alarm thành phần đều có đủ dữ liệu.

## 5. Hạn chế

- CPU chưa đạt ngưỡng cảnh báo 80%.
- Chu kỳ thu thập CPU 5 phút chưa thể hiện rõ Spike Test kéo dài 30 giây.
- Anomaly Detection vẫn ở trạng thái Insufficient data.
- Chưa đủ căn cứ xác nhận khả năng phát hiện bất thường của Anomaly Detection.
- Chưa định lượng được số lượng thông báo trùng lặp giảm bao nhiêu.

## 6. Đề xuất cải tiến

- Thu thập thêm dữ liệu để Anomaly Detection xây dựng đường cơ sở.
- Kiểm thử bổ sung với tải CPU phù hợp để xác nhận cảnh báo ngưỡng.
- Kiểm tra cách xử lý dữ liệu thiếu của các alarm thành phần.
- Đối chiếu lịch sử cảnh báo và thông báo SNS để đánh giá hiệu quả hạn chế cảnh báo trùng lặp.

## 7. Minh chứng tham khảo

- Script kiểm thử: https://github.com/toni18106/Advanced-CloudWatch-Monitoring/commit/908f96cf6a542631f5f33d178fb7536d0137745e
- Bộ ảnh minh chứng: https://github.com/toni18106/Advanced-CloudWatch-Monitoring/blob/main/MinhChung/Tu%E1%BA%A7n%203.zip

## 8. Ghi chú sử dụng AI

AI hỗ trợ xây dựng bản dự thảo tài liệu. Sinh viên phụ trách đối chiếu số liệu, kiểm tra minh chứng, chỉnh sửa nội dung và chịu trách nhiệm về kết quả đánh giá cuối cùng.
