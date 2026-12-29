# Đánh giá Log Retention – Tuần 4

Người phụ trách: Kiên (24110030)  
Ngày kiểm tra: 29/12/2026

| Log Group | StoredBytes | Retention |
|---|---:|---|
| /acw/apache/az1/access | 3.095 | 7 ngày |
| /acw/apache/az1/error | 768 | 7 ngày |
| /acw/apache/az2/access | 952 | 7 ngày |
| /acw/apache/az2/error | 661 | 7 ngày |
| **Tổng** | **5.476** | |

Kiểm tra bằng AWS CLI và CloudWatch Log Groups xác nhận cả bốn log group đều áp dụng chính sách lưu trữ 1 tuần. Hai log group access có mỗi nhóm một Metric Filter phục vụ giám sát HTTP 5xx.

So sánh chính sách 7 ngày và 30 ngày: với cùng tốc độ phát sinh log và tỷ lệ nén ở trạng thái ổn định, thời gian lưu 7 ngày giảm 23/30 = 76,67% dung lượng lưu trữ so với lưu 30 ngày. Mức giảm này chỉ phản ánh phần lưu trữ log.

Kết quả kiểm tra xác nhận chính sách 7 ngày đang được áp dụng thống nhất cho Apache Access Logs và Error Logs tại cả hai Availability Zone.

## Lượng log tiếp nhận

Đến thời điểm kiểm tra ngày 29/12/2026, chỉ số IncomingBytes trong tháng 12 ghi nhận AZ1 Access 37.620 bytes, AZ1 Error 4.298 bytes, AZ2 Access 5.626 bytes và AZ2 Error 3.687 bytes. Tổng lượng log tiếp nhận là 51.231 bytes.
