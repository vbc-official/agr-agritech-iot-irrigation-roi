# Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-agritech-iot-irrigation-roi` | **Giấy phép:** MIT

Hướng dẫn lập mô hình tài chính đánh giá hiệu quả đầu tư (ROI, NPV, Payback) cho hệ thống tưới nhỏ giọt/tưới phun tự động (Fertigation) kết hợp cảm biến độ ẩm đất, thời tiết IoT trên trang trại cây ăn quả, rau màu và nhà màng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Chủ trang trại, Hợp tác xã hoặc doanh nghiệp nông nghiệp công nghệ cao cân nhắc đầu tư hệ thống tưới nhỏ giọt tự động và cảm biến IoT nhưng chưa rõ bao lâu thu hồi vốn.
- Cần so sánh phương án tưới truyền thống (tưới dí/phun thủ công) với phương án tưới nhỏ giọt châm phân tự động (Fertigation + IoT).
- Lập bảng thuyết minh hiệu quả đầu tư (Business Case) để trình Hội đồng quản trị HTX hoặc ngân hàng xem xét cấp vốn.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-agritech-iot-irrigation-roi` để thực hiện: Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Tính toán hiệu quả đầu tư (ROI) hệ thống tưới nhỏ giọt và cảm biến IoT."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nguyên lý phân tích tài chính dự án đầu tư nông nghiệp (CAPEX, OPEX, Dòng tiền chiết khấu NPV, Tỷ suất hoàn vốn nội bộ IRR, Thời gian hoàn vốn Payback).
- Thực hành quản lý nước tưới và dinh dưỡng chính xác (Precision Irrigation & Fertigation) giúp giảm 30-50% nước, 20-35% phân bón và 50-70% nhân công tưới.
- Các tiêu chuẩn kỹ thuật cơ bản về thiết kế hệ thống tưới nhỏ giọt (lọc đĩa/lọc cát, bù áp, châm phân Venturi/bơm định lượng) và kết nối IoT (LoRaWAN/4G/Wi-Fi).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Quy mô & loại cây trồng** | Diện tích canh tác (ha), loại cây (sầu riêng, bưởi, cà phê, rau nhà màng...), mật độ cây và địa hình (bằng phẳng hay đất dốc). |
| **Chi phí vận hành hiện tại** | Số công lao động tưới/bón phân mỗi tháng, tiền điện/dầu chạy máy bơm, chi phí phân bón hàng năm và năng suất bình quân hiện tại. |
| **Báo giá đầu tư (CAPEX)** | Chi phí đường ống chính/nhánh, dây nhỏ giọt bù áp, bộ lọc, máy bơm, bộ châm phân tự động, van điện từ và trạm cảm biến IoT. |
| **Kỳ vọng cải thiện & tuổi thọ** | Tuổi thọ thiết bị (thường 5-10 năm), chi phí thay dây nhỏ giọt/bảo trì hàng năm và mức tăng năng suất/chất lượng dự kiến. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Quy mô & loại cây trồng": "<Diện tích canh tác (ha), loại cây (sầu riêng, bư>",
  "Chi phí vận hành hiện tại": "<Số công lao động tưới/bón phân mỗi tháng, tiền đ>",
  "Báo giá đầu tư (CAPEX)": "<Chi phí đường ống chính/nhánh, dây nhỏ giọt bù á>",
  "Kỳ vọng cải thiện & tuổi thọ": "<Tuổi thọ thiết bị (thường 5-10 năm), chi phí tha>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Lập tổng mức đầu tư (CAPEX) theo cấu hình kỹ thuật phù hợp
  - Tách rõ 2 lớp đầu tư: (1) Hạ tầng tưới nhỏ giọt/châm phân cơ bản (bơm, lọc, ống, đầu tưới bù áp nếu đất dốc) và (2) Lớp tự động hóa IoT (van điện từ, bộ điều khiển PLC/App, cảm biến độ ẩm đất/EC/pH).
  - Kiểm tra tính tương thích nguồn nước (nước phèn, nhiều phù sa cần lắp thêm bể lắng và bộ lọc cát/lọc đĩa tự xả để tránh nghẹt béc tưới).

### Bước 2: Định lượng 4 nguồn lợi ích tài chính hàng năm (Annual Benefits)
  - Tiết kiệm nhân công tưới và bón phân: tính số ngày công giảm được mỗi vụ x đơn giá công lao động địa phương.
  - Tiết kiệm phân bón (nhờ hòa tan qua nước tưới thẳng vào vùng rễ - Fertigation, thường giảm 20-30%) và tiết kiệm điện/nước bơm tưới (giảm 30-50%).
  - Tăng doanh thu nhờ tăng năng suất và tỷ lệ hàng loại 1 (đồng đều kích cỡ, hạn chế sốc nước/rụng trái).

### Bước 3: Tính toán chi phí vận hành bổ sung (Incremental OPEX) của hệ thống mới
  - Tính tiền phân bón hòa tan chuyên dùng (thường đắt hơn phân rải hạt thông thường trên mỗi kg, nhưng tổng lượng dùng lại giảm đi).
  - Dự trù chi phí bảo trì, thay thế ron/đầu tưới, phí thuê bao SIM 4G/Cloud cho bộ điều khiển IoT và khấu hao thay dây nhỏ giọt định kỳ.

### Bước 4: Chạy mô hình dòng tiền ROI, Payback, NPV và Phân tích độ nhạy
  - Tính dòng tiền ròng hàng năm trong vòng đời 5-7 năm, xác định Thời gian hoàn vốn (Payback), ROI (%) và NPV ở mức lãi suất chiết khấu (ví dụ 10%/năm).
  - Chạy kịch bản thận trọng (chỉ tính tiết kiệm chi phí, chưa tính tăng năng suất) để đảm bảo dự án vẫn khả thi ngay cả khi giá nông sản giảm.

### Bước 5: Đề xuất lộ trình triển khai phân kỳ (Phased Rollout) giảm rủi ro
  - Nếu vốn hạn chế, đề xuất đầu tư chuẩn hệ thống ống và châm phân cơ học trước (chiếm ~70% hiệu quả), sau đó mới gắn thêm van điện từ và cảm biến IoT ở giai đoạn 2.
  - Thực hiện lắp đặt thí điểm trên một lô 0.5 - 1 ha trước khi nhân rộng toàn trang trại để hiệu chỉnh thông số thực tế và đào tạo công nhân vận hành.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Công thức ROI đơn giản: `ROI (%) = ((Tổng lợi ích ròng cộng dồn - Tổng CAPEX) / Tổng CAPEX) x 100%`.
- Thời gian hoàn vốn (Payback Period) = `Tổng CAPEX / (Tiết kiệm nhân công + Tiết kiệm phân bón + Tiết kiệm điện nước + Tăng trưởng lãi gộp hàng năm - OPEX tăng thêm)`.
- Nguyên tắc kỹ thuật sống còn: Với đất dốc hoặc luống dài > 100m, bắt buộc dùng béc/dây nhỏ giọt bù áp (Pressure Compensating) để đảm bảo độ đồng đều tưới >= 90% giữa đầu và cuối hàng.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Đầu tư cảm biến IoT đắt tiền nhưng thiếu bộ lọc nước phù hợp khiến béc tưới bị nghẹt phèn/cặn chỉ sau 1 vụ, nông dân quay lại tưới tay bỏ xó hệ thống.
- [!] Tính doanh thu kỳ vọng tăng vọt 50% một cách lạc quan quá mức để làm đẹp bảng ROI, dẫn đến vỡ kế hoạch dòng tiền thực tế.
- [!] Quên tính chi phí chuyển sang phân bón tan hoàn toàn trong nước khi dùng hệ thống châm phân nhỏ giọt.

### Checklist đầu ra bắt buộc
- [ ] Bảng mô hình tính toán ROI, NPV, IRR và Thời gian hoàn vốn 5-7 năm (kèm kịch bản thận trọng)
- [ ] Bảng so sánh chi phí - lợi ích giữa Tưới truyền thống và Tưới nhỏ giọt IoT
- [ ] Checklist thông số kỹ thuật bắt buộc (bộ lọc, bù áp, châm phân, kết nối IoT) trước khi ký hợp đồng nhà thầu
- [ ] Lộ trình triển khai 2 giai đoạn tối ưu dòng tiền cho trang trại/HTX

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-agritech-iot-irrigation-roi.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-agritech-iot-irrigation-roi` (Windows) hoặc `~/.gemini/config/plugins/agr-agritech-iot-irrigation-roi` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-agritech-iot-irrigation-roi/` vào `.agents/skills/agr-agritech-iot-irrigation-roi` hoặc `.claude/skills/agr-agritech-iot-irrigation-roi`.

### Cấu trúc tệp trong Repository
```text
agr-agritech-iot-irrigation-roi/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-agritech-iot-irrigation-roi/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
