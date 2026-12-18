---
name: reb-interior-fitout-handover-qa
description: >-
  Kích hoạt khi: Khi bàn giao mặt bằng thô từ Ban quản lý tòa nhà cho nhà thầu thi công Fit-out. Thiết lập quy trình kiểm soát chất lượng thi công hoàn thiện nội thất (Fit-out) cho văn phòng, cửa hàng bán lẻ, căn hộ và khách sạn, bao gồm kiểm tra trước nghiệm thu, lập danh mục lỗi (Snag List) và nghiệm thu bàn giao đưa vào sử dụng. Đầu ra: Bộ Checklist nghiệm thu Fit-out theo từng bộ môn (Xây dựng, Đồ gỗ, MEP, PCCC).
---

# Quy trình nghiệm thu thi công hoàn thiện nội thất (Fit-out) và snag list

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Repository:** `vbc-official/reb-interior-fitout-handover-qa`

## 1. Khi nào kích hoạt
- Khi bàn giao mặt bằng thô từ Ban quản lý tòa nhà cho nhà thầu thi công Fit-out.
- Khi thực hiện kiểm tra chất lượng các hạng mục hoàn thiện (vách thạch cao, trần, sơn, sàn, đồ gỗ nội thất, MEP, PCCC) trước khi bàn giao cho Chủ đầu tư.
- Khi lập Snag List (Defect List), theo dõi khắc phục lỗi và chốt biên bản bàn giao chính thức.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Nghị định 06/2021/NĐ-CP về quản lý chất lượng thi công xây dựng công trình.
- Quy chuẩn kỹ thuật quốc gia về an toàn cháy cho nhà và công trình (QCVN 06:2022/BXD) đối với cải tạo hệ thống đầu phun sprinkler, báo cháy khi ngăn vách.
- Tiêu chuẩn nghiệm thu hoàn thiện nội thất (dung sai phẳng, khe hở, độ đồng màu, vận hành phụ kiện) và Nội quy thi công Fit-out của Tòa nhà.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hồ sơ thiết kế & Shop Drawing được duyệt** | Bản vẽ bố trí mặt bằng nội thất, trần, đèn, điện mạng, điều hòa, PCCC và bảng mẫu vật liệu (Material Board) đã ký duyệt. |
| **Nội quy Fit-out của Ban quản lý tòa nhà** | Quy định giờ thi công gây ồn, đặt cọc thi công, vận chuyển vật tư qua thang hàng và yêu cầu đấu nối PCCC/BMS tòa nhà. |
| **Danh mục hạng mục hoàn thiện** | Xây tô, thạch cao, sơn nước, lát gạch/thảm/sàn gỗ, đồ gỗ liền tường (Joinery), kính, thiết bị vệ sinh và MEP. |
| **Tiêu chí nghiệm thu và dung sai cho phép** | Tiêu chuẩn kiểm tra độ phẳng tường/sàn, khe hở cánh tủ, độ rọi ánh sáng (Lux), lưu lượng gió lạnh và áp suất thử ống nước. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm tra đầu vào mặt bằng và phê duyệt vật liệu mẫu (Material Approval)
  - Lập Biên bản nhận mặt bằng thô có ghi nhận hiện trạng sàn, tường, đầu chờ MEP và chỉ số điện nước.
  - Duyệt mẫu thực tế (Mock-up / Material Sample) cho gỗ công nghiệp, vải, đá, sơn, thiết bị chiếu sáng trước khi sản xuất hàng loạt tại xưởng.

### Bước 2: Nghiệm thu phần ẩn giấu (MEP & Khung xương) trước khi đóng trần/vách
  - Kiểm tra thử áp lực đường ống cấp thoát nước, thông ống điện mạng, kiểm tra cách nhiệt ống gió và vị trí đầu báo cháy/sprinkler.
  - Chụp ảnh định vị toàn bộ hệ thống trên trần/trong vách trước khi đóng tấm thạch cao.

### Bước 3: Kiểm tra lắp đặt hoàn thiện và đồ gỗ nội thất (Joinery QA)
  - Kiểm tra độ phẳng, khe hở giữa các tấm vách, bề mặt sơn dưới ánh sáng đèn thực tế và độ chắc chắn của phụ kiện (bản lề, ray trượt, khóa).
  - Kiểm tra hoàn thiện PCCC (thử khói, thử áp đầu phun, đèn exit, chiếu sáng sự cố) phối hợp với Ban quản lý tòa nhà.

### Bước 4: Đi kiểm tra hiện trường lập Snag List (Pre-handover Inspection)
  - Tổ chức đi kiểm tra từng phòng/khu vực cùng Chủ đầu tư, Tư vấn và Nhà thầu; gắn băng dính đánh dấu vị trí lỗi và chụp ảnh đánh số thứ tự.
  - Phân loại Snag List thành 2 nhóm: Lỗi nghiêm trọng chặn bàn giao (Major/Critical) và Lỗi thẩm mỹ nhỏ khắc phục sau bàn giao (Minor).

### Bước 5: Khắc phục Snag List, vệ sinh công nghiệp và ký Biên bản bàn giao
  - Đóng từng mục trên Snag List có ảnh chụp 'Trước - Sau' và chữ ký xác nhận hoàn thành của Giám sát.
  - Thực hiện vệ sinh công nghiệp, bàn giao chìa khóa, thẻ từ, hồ sơ bảo hành thiết bị và ký Biên bản nghiệm thu bàn giao (Handover Certificate).

## 5. Công thức & Quy tắc kiểm soát
- Nguyên tắc nghiệm thu ánh sáng & khoảng cách: Kiểm tra bề mặt sơn/gỗ ở khoảng cách quan sát tiêu chuẩn 1,5m dưới ánh sáng hoàn thiện thực tế.
- Tất cả hạng mục cải tạo vách ngăn kín trần đều bắt buộc phải điều chỉnh vị trí đầu phun Sprinkler và đầu báo cháy để đảm bảo không có vùng mù PCCC.
- Không đóng gói bàn giao nếu còn tồn tại lỗi thuộc nhóm Critical (rò rỉ nước, chập điện, lỗi PCCC, cửa không khóa được).

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Đóng trần thạch cao xong mới phát hiện thiếu dây nguồn hoặc sai vị trí miệng gió điều hòa, phải đục phá sửa lại gây mất thẩm mỹ.
- [!] Ghi Snag List chung chung không có vị trí phòng cụ thể và ảnh chụp kèm theo, dẫn đến nhà thầu bỏ sót hoặc tranh cãi khi nghiệm thu lại.
- [!] Quên nghiệm thu hoàn trả đặt cọc thi công Fit-out với Ban quản lý tòa nhà dẫn đến bị giữ tiền cọc kéo dài.

### Checklist đầu ra bắt buộc
- [ ] Bộ Checklist nghiệm thu Fit-out theo từng bộ môn (Xây dựng, Đồ gỗ, MEP, PCCC).
- [ ] Bảng theo dõi Snag List (Snagging Tracker) có mã lỗi, vị trí, ảnh trước/sau và hạn khắc phục.
- [ ] Biên bản nghiệm thu bàn giao mặt bằng hoàn thiện kèm danh mục chìa khóa & tài sản bàn giao.
- [ ] Hồ sơ hoàn công Fit-out và phiếu bảo hành thiết bị gửi Ban quản lý tòa nhà.
