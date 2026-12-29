# Kiểm thử CPU Alarm và Recovery – Tuần 4

Người phụ trách: Khang (24110024)  
Ngày thực hiện: 29/12/2026

## Cấu hình kiểm thử

Thực hiện trên EC2 AZ1 (i-0910438af8f71f8af, t3.micro, 2 vCPU) bằng AWS Systems Manager Run Command. AZ2 hoạt động bình thường để đối chiếu. CPU Credit trước thử nghiệm đạt 44,94; chế độ CPU Credit là standard. Script tạo tải đồng thời trên hai vCPU trong 900 giây.

Alarm ACW-CPU-High-AZ1 sử dụng CPUUtilization, Average, ngưỡng 80%, chu kỳ 300 giây và yêu cầu 2/2 điểm dữ liệu vượt ngưỡng.

## Kết quả

| Sự kiện | Thời điểm (UTC) |
|---|---|
| Bắt đầu tạo tải | 11:24:11 |
| Alarm chuyển OK sang ALARM và thực thi SNS | 11:31:51 |
| Kết thúc tạo tải | 11:39:11 |
| Alarm trở về OK | 11:41:51 |

| Chỉ tiêu | Kết quả |
|---|---|
| Thời lượng tạo tải | 15 phút |
| Hai điểm CPU trong thư cảnh báo | 99,9766% và 99,9992% |
| CPU cao nhất trong thư cảnh báo | 99,9992% |
| SSM Command | Success |
| SNS | Đã nhận email |
| Thời gian chuyển ALARM đến OK | 10 phút |
| Thời gian từ lúc dừng tải đến OK | 2 phút 40 giây |

Command ID: 61b873fe-4118-4e20-a0e6-f695f713592e.

## Nhận xét

CPU AZ1 đạt gần 100%, vượt ngưỡng 80% tại hai chu kỳ đánh giá. CloudWatch kích hoạt cảnh báo và SNS chuyển thông báo đến email sinh viên. Sau khi dừng tạo tải, CPU giảm về khoảng 1% và hai CPU Alarm trở về trạng thái OK. Bài kiểm thử đáp ứng yêu cầu kích hoạt cảnh báo và phục hồi hệ thống.

So với CPU cao nhất 53,82% trong tuần 3, kết quả tuần 4 đạt mức cao hơn và kích hoạt được cảnh báo CPU thực tế.
