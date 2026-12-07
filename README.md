
# Advanced CloudWatch Monitoring

Advanced AWS CloudWatch Monitoring with Multi-AZ, Anomaly Detection, SNS Escalation and Cost Optimization.

## Thành viên nhóm
 Nguyễn Duy Khang 24110024 
 Phạm Trung Kiên  24110030 



## 1. Giới thiệu đề tài

Đề tài xây dựng hệ thống giám sát nâng cao cho ứng dụng Web trên nền tảng Amazon Web Services (AWS), sử dụng Amazon CloudWatch để thu thập, phân tích và giám sát các chỉ số hoạt động, nhật ký hệ thống và lỗi ứng dụng.

Hệ thống được thiết kế theo kiến trúc Multi-AZ nhằm nâng cao khả năng duy trì hoạt động khi xảy ra sự cố tại một Availability Zone.

## 2. Mục tiêu đề tài

- Xây dựng cơ sở hạ tầng AWS bằng AWS CLI và Bash Script.
- Triển khai ứng dụng Web trên hai Availability Zone.
- Giám sát CPU, RAM, Disk và nhật ký ứng dụng.
- Phát hiện lỗi HTTP 5xx bằng CloudWatch Metric Filter.
- Sử dụng Anomaly Detection để phát hiện bất thường.
- Gửi cảnh báo qua Amazon SNS khi lỗi kéo dài.
- Thực hiện Load Testing để đánh giá hệ thống cảnh báo.
- Giám sát và so sánh hoạt động giữa hai Availability Zone.
- Tối ưu chi phí CloudWatch thông qua Log Retention và quản lý Custom Metrics.

## 3. Kiến trúc hệ thống

![System Architecture](docs/diagram.drawio.png)

### 3.1. Cơ sở hạ tầng mạng

| Thành phần | Cấu hình |
|---|---|
| AWS Region | us-east-1 |
| VPC | acw-vpc |
| VPC CIDR | 10.0.0.0/16 |
| Availability Zone A | us-east-1a |
| Availability Zone B | us-east-1b |
| Public Subnet A | 10.0.1.0/24 |
| Public Subnet B | 10.0.2.0/24 |
| Internet Gateway | acw-igw |
| Route Table | acw-public-rt |
| Security Group | acw-web-sg |
| Inbound Rule | HTTP - TCP 80 |

### 3.2. Lưu trữ và bảo mật

Amazon S3 được sử dụng để lưu trữ các sản phẩm và tài liệu của dự án.

Cấu hình bảo mật:

- Block Public Access.
- Server-side Encryption (SSE-S3, AES256).
- Bucket Versioning.
- Resource Tagging.
- Kiểm tra tài nguyên tồn tại trước khi triển khai.
- Kiểm tra AWS Region được phép sử dụng.

### 3.3. Hệ thống giám sát dự kiến

- Amazon EC2 Web Server.
- Amazon CloudWatch Agent.
- Amazon CloudWatch Metrics.
- Amazon CloudWatch Logs.
- CloudWatch Logs Insights.
- CloudWatch Metric Filter.
- CloudWatch Anomaly Detection.
- CloudWatch Alarms.
- CloudWatch Dashboard.
- Amazon SNS.
- AWS Systems Manager Parameter Store.

## 4. Cấu trúc Repository

```text
Advanced-CloudWatch-Monitoring/
├── CauTruc/
│   ├── taovpc.sh
│   ├── kiemtravpc.sh
│   ├── taobucket.sh
│   └── taosg.sh
├── MinhChung/
│   └── week1/
├── docs/
│   └── diagram.drawio.png
├── monitoring/
├── testing/
├── .gitattributes
├── .gitignore
└── README.md
```

| Thư mục | Chức năng |
|---|---|
| CauTruc | Các script triển khai cơ sở hạ tầng AWS |
| MinhChung | Hình ảnh minh chứng triển khai và kiểm thử |
| docs | Sơ đồ kiến trúc và tài liệu dự án |
| monitoring | Cấu hình hệ thống giám sát |
| testing | Các script và kết quả kiểm thử |

## 5. Yêu cầu môi trường

- AWS Academy Learner Lab.
- AWS CloudShell.
- AWS CLI.
- Bash.
- Git và GitHub.
- Quyền IAM phù hợp với các dịch vụ được triển khai.

## 6. Hướng dẫn triển khai

Các lệnh dưới đây được thực hiện trên AWS CloudShell.

### 6.1. Clone Repository

```bash
git clone https://github.com/toni18106/Advanced-CloudWatch-Monitoring.git
cd Advanced-CloudWatch-Monitoring
export AWS_PAGER=""
```

Nếu Repository đã tồn tại:

```bash
git pull origin main
```

### 6.2. Triển khai VPC Multi-AZ

```bash
bash CauTruc/taovpc.sh us-east-1
```

### 6.3. Kiểm tra cơ sở hạ tầng VPC

```bash
bash CauTruc/kiemtravpc.sh
```

### 6.4. Triển khai S3 Bucket

```bash
bash CauTruc/taobucket.sh us-east-1
```

### 6.5. Triển khai Security Group

```bash
bash CauTruc/taosg.sh us-east-1
```

Lưu ý: Các script triển khai có cơ chế kiểm tra tài nguyên đã tồn tại nhằm hạn chế việc tạo tài nguyên trùng lặp.

## 7. Kết quả triển khai tuần 1

| Nội dung | Kết quả |
|---|---|
| Khởi tạo Repository | PASS |
| Tạo VPC | PASS |
| Tạo hai Public Subnet | PASS |
| Tạo Internet Gateway | PASS |
| Cấu hình Route Table | PASS |
| Kiểm tra Subnet Association | PASS |
| Tạo S3 Bucket | PASS |
| S3 Block Public Access | PASS |
| S3 Encryption | PASS |
| S3 Versioning | PASS |
| Kiểm thử Upload và Download S3 | PASS |
| Kiểm tra hai phiên bản S3 Object | PASS |
| Tạo Security Group | PASS |
| Kiểm tra HTTP Inbound Rule | PASS |
| Kiểm tra tài nguyên trùng lặp | PASS |
| Kiểm tra Region không hợp lệ đối với VPC và S3 | PASS |
| Thiết kế sơ đồ kiến trúc | PASS |

### Minh chứng triển khai

Toàn bộ hình ảnh minh chứng tuần 1 được lưu tại:

[Minh chứng tuần 1](MinhChung/week1/)

## 8. Tiến độ dự án

### Tuần 1 - Thiết kế và triển khai cơ sở hạ tầng

- [x] Khởi tạo GitHub Repository.
- [x] Thiết kế kiến trúc hệ thống.
- [x] Triển khai VPC Multi-AZ.
- [x] Triển khai S3 Bucket.
- [x] Triển khai Security Group.
- [x] Cải tiến và kiểm thử các Bash Script.
- [x] Thu thập hình ảnh minh chứng.
- [x] Tổng hợp tài liệu nghiên cứu AWS.
- [ ] Hoàn thiện báo cáo tuần 1.

### Giai đoạn tiếp theo - Dự kiến

- [ ] Triển khai EC2 trên hai Availability Zone.
- [ ] Triển khai ứng dụng Web.
- [ ] Cấu hình CloudWatch Agent.
- [ ] Cấu hình SSM Parameter Store.
- [ ] Thu thập Metrics và Logs.
- [ ] Cấu hình Metric Filter HTTP 5xx.
- [ ] Cấu hình CloudWatch Alarms.
- [ ] Cấu hình Anomaly Detection.
- [ ] Cấu hình SNS Email Notification.
- [ ] Xây dựng CloudWatch Dashboard.
- [ ] Thực hiện Load Testing.
- [ ] Kiểm thử khả năng giám sát Multi-AZ.
- [ ] Phân tích và tối ưu chi phí.
- [ ] Hoàn thiện báo cáo tổng kết.

## 9. Sử dụng AI trong quá trình phát triển

AI được sử dụng để hỗ trợ:

- Đề xuất kiến trúc hệ thống.
- Xây dựng phiên bản ban đầu của Bash Script.
- Giải thích các dịch vụ AWS.
- Phân tích lỗi và đề xuất cải tiến mã nguồn.
- Hỗ trợ xây dựng tài liệu kỹ thuật.

Các script được kiểm tra, chỉnh sửa và triển khai thực tế trên AWS Learner Lab. Quá trình phát triển và cải tiến được lưu lại thông qua lịch sử Git Commit và hình ảnh minh chứng.

## 10. Tài liệu tham khảo

- [Amazon VPC Documentation](https://docs.aws.amazon.com/vpc/)
- [Amazon EC2 Documentation](https://docs.aws.amazon.com/ec2/)
- [Amazon S3 Documentation](https://docs.aws.amazon.com/s3/)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [Amazon CloudWatch Documentation](https://docs.aws.amazon.com/cloudwatch/)
- [Amazon SNS Documentation](https://docs.aws.amazon.com/sns/)
- [AWS Systems Manager Documentation](https://docs.aws.amazon.com/systems-manager/)
- [Amazon CloudWatch Pricing](https://aws.amazon.com/cloudwatch/pricing/)

## 11. Thông tin dự án

- Project: Advanced CloudWatch Monitoring
- Platform: Amazon Web Services (AWS)
- Environment: AWS Academy Learner Lab
- Status: In Progress
