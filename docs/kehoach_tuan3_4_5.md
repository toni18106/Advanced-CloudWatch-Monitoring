# Kế hoạch tuần 3–4

## Tuần 3 – Alarm và Dashboard
- Khang: xây dựng dashboard Multi-AZ cho CPU, RAM, disk và HTTP 5xx; kiểm tra cấu hình anomaly detection và alarm theo từng AZ.
- Kiên: đề xuất chuẩn bị kịch bản tải có kiểm soát, kiểm tra spike/sustained/recovery, tổng hợp lịch sử alarm và email SNS.
- Đầu ra: dashboard, kết quả kiểm thử từng AZ, minh chứng chống cảnh báo do spike ngắn; kiểm tra tối thiểu 5 alarm có cấu hình SNS.

## Tuần 4 – Logs Insights và chi phí
- Khang: truy vấn Logs Insights theo mã HTTP, thời gian và AZ; đối chiếu với metric filter.
- Kiên: đề xuất thống kê dung lượng log, số custom metrics, alarm và dashboard; tính chi phí tháng và so sánh retention 7 ngày với 30 ngày theo giả định công khai.
- Đầu ra: truy vấn, ảnh kết quả, bảng chi phí và giả định, tài liệu hướng dẫn.


