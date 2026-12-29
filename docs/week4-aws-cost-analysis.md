# Đánh giá chi phí sử dụng AWS – Tuần 4

Người phụ trách: Khang (24110024)  
Ngày kiểm tra: 29/12/2026  
Nguồn dữ liệu: AWS Cost Explorer, UnblendedCost, nhóm theo dịch vụ. Kỳ thống kê từ 01/12 đến hết 28/12/2026.

## Chi phí theo dịch vụ

| Dịch vụ | Chi phí (USD) |
|---|---:|
| Amazon CloudWatch | 1,0524541924 |
| EC2 – Other | 0,4834429263 |
| Amazon Elastic Compute Cloud – Compute | 0,1736251192 |
| Amazon Virtual Private Cloud | 0,0836527800 |
| Amazon Simple Storage Service | 0,0000932021 |
| AWS Key Management Service | 0,0000720000 |
| CloudWatch Events | 0,0000060000 |
| Amazon Simple Queue Service | 0,0000008000 |
| AWS CloudShell | 0,0000000849 |
| Tax | 0 |
| Amazon Simple Notification Service | 0 |
| AWS Lambda | 0 |
| AWS CloudFormation | 0 |
| **Tổng** | **1,7933471049** |

## Đánh giá

Qua kiểm tra trên AWS Cost Explorer, tổng chi phí sử dụng các dịch vụ AWS của tài khoản triển khai hệ thống từ ngày 01/12 đến 28/12/2026 là 1,79 USD. Trong đó, Amazon CloudWatch phát sinh chi phí cao nhất với khoảng 1,05 USD (58,69%), tiếp theo là EC2 – Other với 0,48 USD (26,96%), EC2 – Compute với 0,17 USD (9,68%) và Amazon VPC với 0,08 USD (4,66%).

Nhìn chung, chi phí sử dụng AWS ở mức thấp, phù hợp với quy mô dự án học tập và thử nghiệm. CloudWatch chiếm tỷ trọng lớn nhất, phù hợp với trọng tâm giám sát của dự án. Nhóm tối ưu quy mô sử dụng thông qua việc duy trì thời gian lưu trữ CloudWatch Logs ở mức 7 ngày, sử dụng EC2 Basic Monitoring và một Dashboard chung để giám sát hai Availability Zone.

Cost Explorer đánh dấu dữ liệu kỳ hiện tại là Estimated. Số liệu phản ánh chi phí toàn bộ tài khoản trong kỳ truy vấn.
