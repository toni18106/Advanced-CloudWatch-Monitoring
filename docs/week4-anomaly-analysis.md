# Phân tích Anomaly Detection – Tuần 4

Người phụ trách: Khang (24110024)  
Ngày kiểm tra và khắc phục: 29/12/2026

## Kiểm tra ban đầu

Hai Anomaly Detector CPU ở trạng thái TRAINED, nhưng ACW-CPU-Anomaly-AZ1 và ACW-CPU-Anomaly-AZ2 ở trạng thái INSUFFICIENT_DATA với lý do “2 datapoints were unknown”.

| Kết quả truy vấn ban đầu | AZ1 | AZ2 |
|---|---:|---:|
| Điểm CPU trong khoảng 2 giờ | 16 | 16 |
| Cận dưới Anomaly Band trong khoảng 2 giờ | 0 | 0 |
| Cận trên Anomaly Band trong khoảng 2 giờ | 0 | 0 |
| Điểm CPU trong 7 ngày | 65 | 65 |
| Điểm mỗi cận Band trong 7 ngày (period 300s) | 49 | 49 |

Dữ liệu Band ban đầu chỉ nằm trong khoảng 13:45–17:45 UTC ngày 24/12/2026. Cả hai Alarm sử dụng period 300 giây, phù hợp với EC2 Basic Monitoring.

## Kết quả sau khi tiếp tục thu thập dữ liệu

Giữ hai EC2 hoạt động và tiếp tục thu thập CPU metric. Không thay đổi cấu hình Alarm hoặc cách xử lý missing data. Khi kiểm tra lại, hai Anomaly Detector vẫn TRAINED, Band đã có dữ liệu mới và cả hai Alarm tự chuyển sang OK.

| Chỉ tiêu kiểm tra sau (13:20 UTC, 29/12/2026) | AZ1 | AZ2 |
|---|---:|---:|
| Điểm CPU trong 3 giờ | 35 | 35 |
| Điểm dữ liệu cận dưới | 11 | 11 |
| Điểm dữ liệu cận trên | 11 | 11 |
| CPU mới nhất (%) | 0,9466 | 1,1613 |
| Cận dưới (%) | 0 | 0 |
| Cận trên (%) | 9,9643 | 6,6085 |
| Trạng thái Alarm | OK | OK |

Thời gian chuyển trạng thái theo CloudWatch Console: AZ1 12:31:32 UTC, AZ2 12:31:44 UTC ngày 29/12/2026. Cả hai Alarm đều dùng cấu hình CPUUtilization vượt cận trên của Band trong 2 điểm dữ liệu trong 10 phút; missing data vẫn được xử lý là missing.

## Kết luận

Việc tiếp tục nuôi dữ liệu CPU đã tạo được Anomaly Band hiện tại tại cả hai Availability Zone. Hai Alarm tự khôi phục từ INSUFFICIENT_DATA sang OK; đáp ứng yêu cầu khắc phục tình trạng thiếu dữ liệu của tuần 4. Đợt kiểm thử CPU cao trước đó xảy ra khi Band chưa có dữ liệu tương ứng, nên không sử dụng đợt này để khẳng định Anomaly Alarm đã kích hoạt khi CPU vượt Band.

Minh chứng: Khang_14_Anomaly_AZ1_OK.png và Khang_15_Anomaly_AZ2_OK.png.
