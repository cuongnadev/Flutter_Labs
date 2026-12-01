# Flutter Labs — Tổng hợp 9 bài thực hành Phát triển ứng dụng Đa nền tảng

Ứng dụng Flutter hợp nhất đầy đủ **9 bài thực hành (Lab 01 – Lab 09)** từ bố cục widget cơ bản, quản lý trạng thái tương tác, phát âm thanh đa phương tiện, mô hình dữ liệu & lập trình hướng đối tượng (OOP), kiến trúc component & điều hướng đa màn hình đến kết nối REST API (OpenWeatherMap), giải mã JSON và định vị GPS.

---

## Thông tin sinh viên & học phần

| Mục | Thông tin |
| :--- | :--- |
| **Sinh viên thực hiện** | Nguyễn Anh Cường |
| **Mã sinh viên** | `23IT.EB015` |
| **Lớp học phần** | Phát triển ứng dụng đa nền tảng (7) |
| **Giảng viên hướng dẫn** | Ngô Lê Quân |
| **Công nghệ & SDK** | Flutter 3.50.1 (Material 3) • Dart `^3.10.4` |

---

## Liên kết Demo & Hồ sơ nộp bài (Google Drive)

- **Thư mục Google Drive tổng hợp:** [Mở thư mục Google Drive](https://drive.google.com/drive/folders/1x8IDFmD50zNkjcLEeC2zTySCyxtGpVqm?usp=sharing)
- **Video Demo 9 Labs (Full HD 720p, có âm thanh Xylophone & Live Weather):** [Xem Video Demo (.mp4)](https://drive.google.com/file/d/1MSS0OeaSTkF3Ye_RGLjvTcOVCgaLLYoM/view?usp=sharing)
- **Báo cáo chi tiết 9 Labs (PDF kèm QR & liên kết):** [Xem Báo cáo PDF](https://drive.google.com/file/d/1mYnndNliMvg90o3QHuCmN7md28wMyf-f/view?usp=sharing)

---

## Cấu trúc dự án

```text
flutter_labs/
├── lib/
│   ├── main.dart                     # Nạp .env qua flutter_dotenv & khởi chạy FlutterLabsApp
│   ├── app/
│   │   └── app.dart                  # MaterialApp & màn hình chính LabsHomePage (ListView 9 Lab)
│   └── labs/
│       ├── lab_01_i_am_rich/         # StatelessWidget, LinearGradient, Image.asset
│       ├── lab_02_mi_card/           # CircleAvatar, SingleChildScrollView, _ContactCard
│       ├── lab_03_dice/              # StatefulWidget, setState, dart:math Random
│       ├── lab_04_magic_8_ball/      # Cập nhật ảnh ngẫu nhiên (1–5) qua setState
│       ├── lab_05_xylophone/         # Phát âm thanh .wav (audioplayers), List.generate, dispose
│       ├── lab_06_quizzler/          # Model Question, LinearProgressIndicator, Wrap scoreKeeper
│       ├── lab_07_destini/           # OOP với Story & StoryBrain, Stack + Positioned.fill
│       ├── lab_08_bmi/               # 4 component tái sử dụng, Slider, CalculatorBrain, Navigator
│       └── lab_09_clima/             # REST API OpenWeatherMap, JSON WeatherModel, GPS geolocator
├── assets/
│   ├── images/                       # Ảnh cho Lab 1, 2, 3, 4, 7
│   └── sounds/xylophone/             # note1.wav – note7.wav (Lab 5)
├── docs/screenshots/                 # Bộ 11 ảnh chụp màn hình kiểm thử thực tế
├── .env.example                      # Mẫu biến môi trường OPENWEATHER_API_KEY
└── pubspec.yaml                      # Khai báo assets & packages (audioplayers, geolocator, flutter_dotenv, http)
```

---

## Bảng tổng hợp 9 Lab

| Lab | Tên bài thực hành | Kiến thức & kỹ thuật trọng tâm | Mã nguồn chính |
| :---: | :--- | :--- | :--- |
| **01** | **I Am Rich** | `StatelessWidget`, `Scaffold`, AppBar trong suốt, `LinearGradient`, `Image.asset` | [`i_am_rich_page.dart`](lib/labs/lab_01_i_am_rich/i_am_rich_page.dart) |
| **02** | **MiCard** | `CircleAvatar`, `SingleChildScrollView`, tách widget `_ContactCard` | [`mi_card_page.dart`](lib/labs/lab_02_mi_card/mi_card_page.dart) |
| **03** | **Dice** | `StatefulWidget`, `setState()`, `Random().nextInt(6) + 1`, tính tổng 2 xúc xắc | [`dice_page.dart`](lib/labs/lab_03_dice/dice_page.dart) |
| **04** | **Magic 8 Ball** | Cập nhật ảnh ngẫu nhiên (1–5) qua `setState()`, nút `ElevatedButton.icon` | [`magic_8_ball_page.dart`](lib/labs/lab_04_magic_8_ball/magic_8_ball_page.dart) |
| **05** | **Xylophone** | Phát âm thanh `.wav` với `AudioPlayer`, `List.generate`, giải phóng `dispose()` | [`xylophone_page.dart`](lib/labs/lab_05_xylophone/xylophone_page.dart) |
| **06** | **Quizzler** | Model `Question`, `LinearProgressIndicator`, theo dõi điểm `Wrap` | [`quizzler_page.dart`](lib/labs/lab_06_quizzler/quizzler_page.dart) |
| **07** | **Destini** | OOP với `Story` & `StoryBrain`, cây truyện 6 nút / 3 kết thúc, nền `Stack` | [`destini_page.dart`](lib/labs/lab_07_destini/destini_page.dart) |
| **08** | **BMI Calculator** | 4 component tái sử dụng, `Slider`, `CalculatorBrain`, điều hướng 2 màn hình | [`bmi_input_page.dart`](lib/labs/lab_08_bmi/bmi_input_page.dart) |
| **09** | **Clima** | REST API OpenWeather, JSON `WeatherModel`, GPS `geolocator`, `.env`, xử lý lỗi | [`clima_page.dart`](lib/labs/lab_09_clima/clima_page.dart) |

---

## Ảnh chụp màn hình thực tế

| Trang chủ | Lab 1 — I Am Rich | Lab 2 — MiCard | Lab 3 — Dice |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/00_home.png" width="180" alt="Home"> | <img src="docs/screenshots/01_lab1_i_am_rich.png" width="180" alt="Lab 1"> | <img src="docs/screenshots/02_lab2_mi_card.png" width="180" alt="Lab 2"> | <img src="docs/screenshots/03_lab3_dice.png" width="180" alt="Lab 3"> |

| Lab 4 — Magic 8 Ball | Lab 5 — Xylophone | Lab 6 — Quizzler | Lab 7 — Destini |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/04_lab4_magic_8_ball.png" width="180" alt="Lab 4"> | <img src="docs/screenshots/05_lab5_xylophone.png" width="180" alt="Lab 5"> | <img src="docs/screenshots/06_lab6_quizzler.png" width="180" alt="Lab 6"> | <img src="docs/screenshots/07_lab7_destini.png" width="180" alt="Lab 7"> |

| Lab 8 — BMI Input | Lab 8 — BMI Result | Lab 9 — Clima (Đà Nẵng) |
| :---: | :---: | :---: |
| <img src="docs/screenshots/08a_lab8_bmi_input.png" width="180" alt="Lab 8 Input"> | <img src="docs/screenshots/08b_lab8_bmi_result.png" width="180" alt="Lab 8 Result"> | <img src="docs/screenshots/09_lab9_clima.png" width="180" alt="Lab 9 Clima"> |

---

## Hướng dẫn cài đặt & chạy dự án

1. **Clone kho mã nguồn & cài đặt thư viện:**
   ```bash
   git clone https://github.com/cuongnadev/Flutter_Labs.git
   cd Flutter_Labs
   flutter pub get
   ```

2. **Cấu hình biến môi trường cho Lab 9 (Clima):**
   Tạo tệp `.env` từ mẫu `.env.example` ở thư mục gốc dự án và điền khóa API của bạn từ [OpenWeatherMap](https://openweathermap.org/api):
   ```bash
   cp .env.example .env
   ```
   Nội dung `.env`:
   ```env
   OPENWEATHER_API_KEY=your_openweather_api_key_here
   ```

3. **Chạy ứng dụng (Web / Windows / Android):**
   ```bash
   flutter run -d chrome
   # hoặc:
   flutter run -d windows
   ```
