# CloudWatch Logs Insights – Tuần 4

Người phụ trách: Kiên (24110030)  
Ngày thực hiện: 29/12/2026

Triển khai và thực thi ba truy vấn Logs Insights trên hai Log Groups /acw/apache/az1/access và /acw/apache/az2/access trong 7 ngày: thống kê mã HTTP, thống kê lỗi 5xx, thống kê lỗi 5xx theo thời gian. Cả ba truy vấn trả về trạng thái Complete.

## Kết quả HTTP Status

| Mã HTTP | AZ1 | AZ2 | Tổng |
|---|---:|---:|---:|
| 200 | 5 | 4 | 9 |
| 400 | 3 | 0 | 3 |
| 404 | 6 | 4 | 10 |
| 500 | 11 | 0 | 11 |
| **Tổng** | **25** | **8** | **33** |

Có 11 lỗi HTTP 500 tại AZ1 và không ghi nhận lỗi HTTP 5xx tại AZ2 trong khoảng thời gian truy vấn. Toàn bộ 11 lỗi HTTP 500 thuộc nhóm 5 phút bắt đầu lúc 12:15 UTC ngày 24/12/2026.

## Thống kê truy vấn HTTP Status

| Chỉ số | Kết quả |
|---|---:|
| Records scanned | 33 |
| Records matched | 33 |
| Bytes scanned | 5.781 |
| Log Groups scanned | 2 |
| Result count | 6 |

Query ID: efb536ca-c0e5-4aeb-bcaf-a47d7bb79ef3.

Ba truy vấn trong monitoring/logs-insights/ cho phép thống kê, lọc và xác định thời gian phát sinh lỗi HTTP 5xx theo từng Availability Zone.
