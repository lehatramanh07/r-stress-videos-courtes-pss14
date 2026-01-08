# 📱 Étude Corrélationnelle : Vidéos Courtes & Stress Auto-Perçu

![R](https://img.shields.io/badge/Analysis-R-blue) ![Statistics](https://img.shields.io/badge/Stats-Spearman-yellow) ![Psychology](https://img.shields.io/badge/Field-Psychology-red) ![Open Data](https://img.shields.io/badge/Data-Cleaned-green)

## 📌 Présentation du Projet

Ce dự án tìm hiểu mối liên hệ giữa thời gian xem video ngắn (TikTok, Reels, Shorts) và mức độ stress tự cảm nhận ở sinh viên. Dựa trên nghiên cứu của **Jana et al. (2024)[cite_start]** [cite: 19][cite_start], chúng mình đã thực hiện "phi y tế hóa" các khái niệm lâm sàng để phù hợp với bối cảnh nghiên cứu tâm lý học đường[cite: 26, 27].

[cite_start]**Kết quả chính:** Giả thuyết về mối tương quan thuận không được xác nhận ($\rho=0.082, p=0.564$) [cite: 196][cite_start], nhưng có một phát hiện bất ngờ là **tuổi tác ảnh hưởng đáng kể đến stress** ($r=-0.32, p=0.0195$)[cite: 171, 172].

---

## 🚀 Objectifs de la Recherche

* [cite_start]**Analyse de corrélation :** Đánh giá liệu tăng thời gian xem video có làm tăng stress hay không[cite: 15].
* [cite_start]**Opérationnalisation :** Chuyển đổi các khái niệm lý thuyết thành biến số đo lường được thông qua các thang đo chuẩn[cite: 16].
* [cite_start]**Rigueur méthodologique :** Áp dụng các kiểm định thống kê suy diễn phù hợp (Spearman thay cho Pearson khi vi phạm tính chuẩn)[cite: 189, 190].

---

## 🛠️ Stack Technique & Méthodologie

* [cite_start]**Outils :** Ngôn ngữ **R** (Xử lý dữ liệu, Kiểm định mối liên quan) [cite: 108, 109][cite_start], Google Sheets (Lọc dữ liệu thô)[cite: 104].
* **Échelles :** Sử dụng thang đo stress **PSS-14** của Cohen et al. (1983) [cite_start][cite: 72].
* [cite_start]**Échantillon :** $N=52$ sinh viên đại học từ 18 đến 25 tuổi[cite: 46, 48].

---

## 📊 Analyses Clés & Insights

### 1. Kiểm định giả thuyết chính
* [cite_start]Không tìm thấy mối liên hệ có ý nghĩa thống kê giữa thời gian xem và stress ($\rho=0.082$)[cite: 196].
* [cite_start]Chỉ số $p=0.564 > 0.05$, do đó không thể bác bỏ giả thuyết không ($H_0$)[cite: 194, 198].

### 2. Phát hiện mới: Tác động của tuổi tác
* [cite_start]Tìm thấy tương quan nghịch có ý nghĩa giữa tuổi và stress ($r=-0.32, p=0.0195$)[cite: 171].
* [cite_start]**Insight:** Sinh viên càng lớn tuổi (trong nhóm 18-25) thì mức độ stress tự cảm nhận càng có xu hướng giảm[cite: 172].

### 3. Hạn chế của nghiên cứu
* [cite_start]**Bám lệch giới tính:** Mẫu nghiên cứu có **84.6% là nữ** (44 nữ vs 8 nam)[cite: 134, 139]. [cite_start]Điều này làm giảm khả năng tổng quát hóa kết quả cho toàn bộ sinh viên[cite: 210, 211].

---

## 📂 Structure du Repository

* [cite_start]`data/` : Chứa file dữ liệu đã được làm sạch (.csv)[cite: 104].
* [cite_start]`Script/` : Mã nguồn R thực hiện các phép kiểm định thống kê[cite: 109].
* [cite_start]`Rapport_de_Recherche.pdf` : Báo cáo chi tiết về khung lý thuyết và thảo luận[cite: 1, 2].

---
[cite_start]*Réalisé par **Lê, H. T. A** - Novembre 2025* [cite: 6, 11]
