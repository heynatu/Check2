# Tin Hoc — website thực hành Tin học Tiểu học

**Repository GitHub:** `TinHoc`  •  **Tên website:** Tin Học  •  **Phiên bản:** 1.0.0

Website React + Vite + TypeScript, hoạt động trên trình duyệt, dành cho học sinh lớp 3–5. Học sinh không cần đăng nhập; tiến độ được lưu vào `localStorage` của đúng máy và trình duyệt đó. Có nút đổi học sinh/xóa tiến độ dành cho phòng máy. Không có backend hoặc biến môi trường bắt buộc.

## Các module đã có

- **Lớp 3:** 5 kỹ năng chuột (hover/nháy trái/nháy đúp/nháy phải/kéo thả); luyện gõ 10 ngón theo 5 cấp, bàn phím QWERTY và SVG bàn tay đồng bộ.
- **Lớp 4:** luyện nhập tiếng Việt bằng quy tắc Telex/VNI trong môi trường thực hành; cửa sổ quản lý tệp mô phỏng; câu hỏi tình huống an toàn Internet.
- **Lớp 5:** soạn thảo định dạng; trò chơi phím tắt; robot vượt mê cung 5x5 bằng khối lệnh; tên lửa luyện gõ nhanh.
- Dùng SVG nội bộ cho các hình minh họa, âm thanh sinh bằng Web Audio API, sao/huy hiệu, nhắc nhở thân thiện, chế độ giảm chuyển động.

## Cài đặt ở máy tính (Windows/macOS/Linux)

Yêu cầu **Node.js 24.x**, npm và Git. Mở terminal **ngay trong thư mục chứa `package.json` và `src/`**:

```bash
node --version
npm ci
npm test
npm run build
npm run dev
```

Mở http://localhost:5173 . Bản production thử bằng `npm run preview` tại http://localhost:4173 .

> **Không** khởi tạo Vite mới bằng `npm create vite`, không di chuyển riêng các file cấu hình và không đưa file `.zip` nguyên vẹn lên GitHub. Bộ mã đã có `package-lock.json`, `src/`, `scripts/` và workflow CI.

## Kiểm tra trước khi push

```bash
npm run check:source
npm test
npm run build
```

Các lệnh phải kết thúc **exit code 0**. `npm run build` là bước xác thực thực sự cho production; kiểm thử logic không thay thế kiểm tra TypeScript và Vite.

## GitHub (tạo repository mới tên TinHoc)

1. Tạo repository **TinHoc** trên https://github.com/new (để trống, không khởi tạo README). Có thể tạo Private hoặc Public.
2. Giải nén ZIP và mở terminal trong đúng thư mục **TinHoc**.
3. Chạy các lệnh sau, thay `TEN_TAI_KHOAN`:

```bash
git init
git branch -M main
git add -A
git ls-files --error-unmatch src/main.tsx src/App.tsx scripts/check-source.mjs package.json package-lock.json
git commit -m "Initial release TinHoc"
git remote add origin https://github.com/TEN_TAI_KHOAN/TinHoc.git
git push -u origin main
```

**Sau khi push:** phải mở được `src/main.tsx` và `scripts/check-source.mjs` trên GitHub, cả hai nằm ngang cấp với `package.json` tính từ thư mục gốc. Xem tab **Actions** để xác nhận build xanh.

## Vercel

1. Vào https://vercel.com/new, kết nối GitHub và chọn đúng repository **TinHoc**.
2. Framework **Vite**; Root Directory **`./`**; Install **`npm ci`**; Build **`npm run build`**; Output **`dist`**.
3. Chọn Node **24.x** trong Settings nếu Vercel không tự nhận phiên bản từ `package.json`.
4. Deploy và xem log. Chỉ coi thành công nếu deployment là **Ready** và mở được các trang.
5. Thử trực tiếp `/lop/3/chuot`, `/lop/4/tieng-viet`, `/lop/5/lap-trinh`, tải lại trang để kiểm tra SPA rewrite.

Đã có `vercel.json` rewrite về `index.html` cho React Router. Không cần database hoặc environment variables.

## Lưu ý sư phạm và dữ liệu

- Bài luyện chữ có dấu là môi trường mô phỏng, không tự cài đặt/sửa bộ gõ tiếng Việt trong Windows; cần thử thêm UniKey/EVKey trên máy trường.
- Bàn phím ảo hướng dẫn vị trí phím; hệ thống không biết học sinh có thực sự đặt đúng ngón trên bàn phím vật lý hay không.
- Các bài tệp/thư mục chỉ thay đổi dữ liệu mô phỏng, không tác động đến tệp thật.
- Tiến độ ở trình duyệt hiện hành. Xóa dữ liệu trang web trong trình duyệt cũng sẽ xóa tiến độ; không đồng bộ giữa các máy.

Xem `docs/RELEASE_CHECKLIST.md` để nghiệm thu và `docs/TEST_REPORT.md` để xem giới hạn xác minh.
