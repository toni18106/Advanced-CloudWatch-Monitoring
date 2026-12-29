# Kiểm tra và triển khai bản cải tiến tuần 3

Người phụ trách: Khang (24110024)  
Ngày thực hiện: 29/12/2026

Phiên bản repository đối chiếu: [557ff5c712e42783a63fb2a44c4c3f0961a15c84](https://github.com/toni18106/Advanced-CloudWatch-Monitoring/commit/557ff5c712e42783a63fb2a44c4c3f0961a15c84).

## Dashboard Multi-AZ

Đối chiếu file monitoring/dashboard-multi-az.json với Dashboard đang triển khai bằng AWS CLI, jq và diff. Phiên bản AWS thiếu các đường ngưỡng và cấu hình trục Y so với mã nguồn trên GitHub.

| Nội dung | Trước cập nhật | Sau cập nhật |
|---|---|---|
| Ngưỡng CPU 80% | Thiếu | Đã bổ sung |
| Ngưỡng Memory 80% | Thiếu | Đã bổ sung |
| Ngưỡng Disk 80% | Thiếu | Đã bổ sung |
| Ngưỡng HTTP 5xx: 5 lỗi/phút | Thiếu | Đã bổ sung |
| Trục Y CPU, Memory, Disk | Tự động | 0–100% |
| Cận dưới trục Y HTTP 5xx | Tự động | 0 |

Kiểm tra tám Alarm xác nhận ngưỡng CPU, Memory, Disk bằng 80%; ngưỡng HTTP 5xx bằng 5 tại period 60 giây. Sao lưu Dashboard hiện tại, triển khai JSON từ GitHub bằng aws cloudwatch put-dashboard và lấy cấu hình mới để đối chiếu.

Kết quả triển khai: DashboardValidationMessages rỗng.  
Kết quả đối chiếu: PASS: GitHub Dashboard matches AWS Dashboard.

Dashboard ACW-Multi-AZ-Dashboard trên AWS đã đồng nhất với cấu hình trong repository. Thao tác không thay đổi các Alarm.

## Kiểm tra mã nguồn Load Test

Kiểm tra cú pháp file testing/load-test.sh bằng bash -n. Kết quả: PASS. File sử dụng nproc để xác định số tiến trình tải và trap để thu hồi tiến trình khi kết thúc.
