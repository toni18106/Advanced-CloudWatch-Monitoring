
# Advanced CloudWatch Monitoring

Hệ thống giám sát nâng cao trên AWS sử dụng CloudWatch, Multi-AZ, Anomaly Detection, SNS Escalation và Cost Optimization.

## Thành viên nhóm

| Nguyễn Duy Khang | 24110024 | 

| Phạm Trung Kiên | 24110030 | GitHub: zakkvn2006-cmyk

## Mục tiêu

- Triển khai ứng dụng Web trên hai Availability Zone.
- Giám sát Metrics và Logs bằng Amazon CloudWatch.
- Phát hiện bất thường bằng Anomaly Detection.
- Cảnh báo lỗi HTTP 5xx kéo dài thông qua Amazon SNS.
- Kiểm thử tải và khả năng chịu lỗi Multi-AZ.
- Phân tích và tối ưu chi phí CloudWatch.

## Kiến trúc hệ thống

![System Architecture](docs/diagram.drawio.png)

## Cấu trúc thư mục

| Thư mục | Nội dung |
|---|---|
| CauTruc | Script triển khai hạ tầng AWS |
| monitoring | Cấu hình hệ thống giám sát |
| testing | Script kiểm thử |
| docs | Sơ đồ và tài liệu kỹ thuật |
| MinhChung | Hình ảnh minh chứng |

## Công nghệ sử dụng

- Amazon VPC, EC2, S3.
- Amazon CloudWatch, SNS.
- AWS IAM, Systems Manager.
- AWS CLI, Bash, Git, GitHub.

## Hướng dẫn triển khai hạ tầng

Thực hiện trên AWS CloudShell tại Region us-east-1.

```bash
git clone https://github.com/toni18106/Advanced-CloudWatch-Monitoring.git
cd Advanced-CloudWatch-Monitoring

bash CauTruc/taovpc.sh us-east-1
bash CauTruc/kiemtravpc.sh
bash CauTruc/taobucket.sh us-east-1
bash CauTruc/taosg.sh us-east-1
```

## Báo cáo tiến độ theo tuần

### Tuần 1: Thiết kế và triển khai cơ sở hạ tầng AWS

- [Phân công công việc tuần 1](docs/phancongtuan1.md)
- [Báo cáo tuần 1](docs/BaoCaoTuan1.docx)
- [Hình ảnh minh chứng tuần 1](MinhChung/week1/)


