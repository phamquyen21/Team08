# Chess_Team8 — Trò chơi Cờ Vua 2D (Java Swing)

## 1. Giới thiệu

**Chess_Team8** là ứng dụng cờ vua 2D trên máy tính được phát triển hoàn toàn bằng **Java 17 (OOP + Swing/Graphics2D)**, không phụ thuộc thư viện hay game engine bên ngoài. Quân cờ vector, hiệu ứng chuyển động, giao diện bàn cờ và âm thanh đều được tích hợp sẵn nên có thể mở và chơi ngay mà không cần cài thêm tài nguyên.

### Tính năng nổi bật
- **Đầy đủ luật cờ vua tiêu chuẩn:** Nhập thành, bắt tốt qua đường (*en passant*), phong cấp, chiếu, chiếu hết và các luật hòa (hết nước đi, lặp thế cờ 3 lần, quy tắc 50 nước, không đủ quân chiếu hết).
- **Đa dạng chế độ chơi:**
  - **Classic:** Đấu 2 người không giới hạn thời gian.
  - **Rapid (10 Min):** Cờ nhanh — 10 phút mỗi bên.
  - **Blitz (3 Min):** Cờ chớp — 3 phút mỗi bên.
  - **Bullet (1 Min):** Cờ siêu chớp — 1 phút mỗi bên.
  - **Play a Friend / Practice:** Chơi cùng bạn bè trên cùng thiết bị hoặc luyện tập tự do không tính giờ.
  - **Play vs AI:** Đấu với máy theo 5 mức độ khó (*Beginner* đến *Expert*).
  - **Ranked Arena:** Đấu xếp hạng cục bộ với AI để tích lũy điểm RP và thăng bậc (*Đồng* → *Chiến Tướng*).
  - **Puzzle Arena:** Giải các thế cờ chiến thuật có gợi ý (*Hint*) và giải thích đáp án.
- **Tiện ích đi kèm:** Thống kê hồ sơ người chơi lưu cục bộ (`~/.chess_team8/profile.properties`), xem lại biên bản ván đấu (SAN/PGN), tùy chỉnh nhiều giao diện bàn cờ (*Board Theme*), hiệu ứng hạt sáng và âm thanh sống động.

---

## 2. Yêu cầu hệ thống

- **Java Development Kit (JDK) 17** trở lên (khuyến nghị JDK 17 hoặc JDK 21).
- Kiểm tra nhanh bằng Terminal / Command Prompt:
  ```bash
  java -version
  javac -version
  ```

---

## 3. Cách cài đặt và mở ứng dụng

Tải source code về máy (hoặc giải nén thư mục dự án), sau đó chọn **một trong hai cách** dưới đây để mở ứng dụng:

### Cách 1: Mở nhanh không cần IDE (Khuyến nghị)

- **Trên Windows:**
  Nhấp đúp vào file `run.bat` trong thư mục gốc của dự án, hoặc mở Command Prompt / PowerShell tại thư mục dự án và chạy:
  ```bat
  .\run.bat
  ```

- **Trên macOS / Linux:**
  Mở Terminal tại thư mục dự án và chạy:
  ```bash
  chmod +x run.sh
  ./run.sh
  ```

Script sẽ tự động biên dịch mã nguồn trong `src/` và khởi chạy ngay cửa sổ trò chơi.

### Cách 2: Mở bằng IntelliJ IDEA

1. Mở **IntelliJ IDEA**, chọn **File → Open...** và trỏ tới thư mục gốc của dự án (chứa file `Chess_Team8.iml`).
2. Vào **File → Project Structure → Project**, kiểm tra **SDK** đã chọn **JDK 17+** và **Language level = 17**.
3. Đảm bảo thư mục `src` được đánh dấu là **Sources Root** (và `resources` là **Resources Root**).
4. Mở file `src/main/Main.java` và nhấn nút **Run (▶)** cạnh hàm `main` (hoặc nhấn `Shift + F10`) để khởi động ứng dụng.

---

## 4. Thao tác & Phím tắt cơ bản

| Thao tác | Cách thực hiện |
|---|---|
| **Đi quân** | Click chọn quân rồi click ô đích, hoặc kéo-thả trực tiếp |
| **Bỏ chọn quân** | Click lại quân đang chọn, chuột phải hoặc nhấn `Esc` |
| **Hoàn tác (Undo)** | Nút **Undo**, `Ctrl + Z` hoặc phím mũi tên `←` |
| **Ván mới / Chơi lại** | `Ctrl + N` (New Game) / `Ctrl + R` (Restart) |
| **Quay về Menu chính** | Nút **← Menu** hoặc `Ctrl + H` |
| **Lật bàn cờ / Bật tắt âm** | Phím `F` / Phím `M` |
