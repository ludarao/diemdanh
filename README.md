# Điểm danh · PostgreSQL & trang quản trị

Phần mềm điểm danh chung cho lớp học, họp, tập huấn hoặc nhóm làm việc, nâng cấp từ repo `ludarao/diemdanh`. Đơn vị tổ chức là **nhóm điểm danh**, danh sách gồm **người tham gia**, mỗi khung thời gian là một **phiên điểm danh**. Trang điểm danh giữ cấu trúc và CSS gốc, cập nhật câu chữ chung; dashboard ở `/admin`.

## Chức năng

- PostgreSQL trên Supabase; Vercel phục vụ web và API Node.js. Luồng hoạt động mới không dùng Google Sheets.
- Admin đăng nhập Supabase Auth bằng email/mật khẩu, cookie HttpOnly. Cấp/giao/khóa tài khoản quản lý nhóm, cấp lại mật khẩu, quản lý toàn hệ thống.
- Người quản lý mặc định chỉ xem nhóm được giao. Admin cấp riêng **Nhập và đồng bộ danh sách**, **Chỉnh lịch ngày/khung giờ mặc định** và **Chỉnh vị trí điểm danh** cho từng nhóm. API kiểm tra quyền trước khi ghi; RLS giới hạn đọc theo nhóm và chặn ghi trực tiếp.
- Người quản lý không duyệt lý do, sửa/gán kết quả, ghi nhận thủ công, sửa từng người bằng tay, xuất CSV, quản lý tài khoản hoặc xóa nhóm/dữ liệu.
- Nhập Excel/CSV hoặc dán bảng theo mẫu `TT | Họ và tên | Ngày sinh | Đơn vị`; xem trước lỗi/tên trùng và phạm vi trước xác nhận nhập thêm/thay thế. Ngày sinh và Đơn vị trong danh sách có thể trống. Mẫu cũ vẫn được đọc.
- Dò tên có dấu, không phân biệt hoa/thường/khoảng trắng thừa; giữ tên sai/tên trùng để admin đối chiếu, không tự ghép gần giống.
- Mặc định sáng 07:00–08:00 và chiều 13:30–14:00 là đúng giờ. Sáng nhận muộn đến trước giờ mở chiều, chiều đến hết ngày; dùng giờ server Việt Nam.
- Lịch riêng từng ngày và bốn mốc giờ mặc định. Đổi mặc định chỉ ảnh hưởng phiên tự tạo sau đó; lịch riêng/phiên đã tạo được giữ. Đổi lịch có lượt gửi cần xác nhận và ghi nhật ký. Chỉ admin hủy/mở lại ngày không tổ chức điểm danh.
- Dashboard theo nhóm/ngày/phiên: vắng, có lý do, chưa điểm danh, trùng thiết bị, tên không khớp, ngoài phiên. Admin có xử lý/duyệt, xuất CSV và nhật ký.
- Admin hoặc người quản lý được cấp quyền chỉnh vị trí/bán kính/sai số GPS. Server kiểm tra lại GPS và giữ cấu hình đã áp dụng ở từng lượt gửi.
- Admin dùng Realtime khi được cấu hình, đối chiếu mỗi 60 giây hoặc dự phòng 15 giây. Quản lý nhóm dùng đối chiếu 15 giây. Dừng tự tải dashboard khi tab ẩn hoặc mở mục quản trị khác.
- **Quản lý dữ liệu**: xóa kết quả một nhóm, xóa nhóm hoặc toàn bộ dữ liệu; có xem trước, nhập câu xác nhận và transaction hoàn tác khi lỗi. Giữ tài khoản để tạo/giao nhóm lại.

## Chọn đúng phiên bản

Nhánh `codex/postgres-admin-dashboard` chứa bản web/API và trang quản trị được mô tả trong tài liệu này. Nhánh `main` tại thời điểm cập nhật vẫn chứa phiên bản Google Sheets cũ. Khi lấy mã hoặc chọn nhánh triển khai, dùng nhánh dashboard nếu muốn vận hành phiên bản này.

**Cơ sở dữ liệu:** bản mã nguồn này dùng PostgreSQL trên Supabase, kết nối bằng thư viện Node.js `pg`. Supabase Auth quản lý đăng nhập. Chưa có Prisma Client, Prisma schema hoặc Prisma migrations trong nhánh này; không chạy lệnh Prisma theo các hướng dẫn của dự án khác.

## Hướng dẫn cho học viên / người tham gia

1. Mở liên kết hoặc quét QR do người phụ trách cung cấp. Dùng đúng nhóm, ví dụ `https://diemdanh-gps.vercel.app/?class=MA-NHOM`; thay `MA-NHOM` bằng mã liên kết thực tế. Trang không có tham số nhóm dùng nhóm mặc định.
2. Mở bằng trình duyệt có hỗ trợ vị trí, bật định vị và cho phép website truy cập vị trí.
3. Chọn hình thức điểm danh. Với **Có mặt**, đứng tại địa điểm tổ chức và bấm **Quét lại** nếu vị trí chưa hợp lệ. Với **Vắng/Đi muộn**, điền lý do theo yêu cầu trên biểu mẫu.
4. Nhập họ tên đúng danh sách, kiểm tra đơn vị và ngày điểm danh. Tên cần đúng dấu và thứ tự từ; hệ thống không tự ghép tên gần giống.
5. Bấm gửi và chờ thông báo kết quả. Nếu kết nối lỗi, kiểm tra lại trước khi gửi tiếp; không coi việc vừa bấm nút là đã ghi nhận thành công.
6. Nếu đã báo đi muộn, khi đến nơi vẫn gửi **Có mặt**. Báo lý do không tự chuyển thành có mặt và chưa đồng nghĩa được duyệt phép.

Họ tên và đơn vị có thể được nhớ trên trình duyệt. Mã thiết bị là dấu hiệu hỗ trợ đối chiếu, không phải tài khoản học viên hay bằng chứng chắc chắn về danh tính.

### Khi gặp lỗi GPS hoặc không thấy kết quả

- **Chưa cấp quyền vị trí:** dùng liên kết hướng dẫn cấp lại quyền GPS ở cuối trang, cấp quyền cho đúng website rồi bấm **Quét lại**.
- **Không có tín hiệu / quá thời gian:** kiểm tra định vị, thử gần cửa sổ và quét lại.
- **Ngoài phạm vi / sai số lớn:** báo người phụ trách kiểm tra cấu hình; không tự sửa ngày hoặc tên để thử vượt điều kiện.
- **Vừa đổi vị trí lớp:** bấm **Quét lại** để tải cấu hình và lấy vị trí mới.
- **Đã gửi nhưng chưa được ghi có mặt:** nhờ người phụ trách kiểm tra đúng nhóm/ngày/phiên, tên không khớp hoặc lượt ngoài phiên.

## Hướng dẫn cho quản trị viên

### Chuẩn bị nhóm trước buổi học

1. Đăng nhập tại [trang quản trị](https://diemdanh-gps.vercel.app/admin). Với triển khai riêng, dùng đường dẫn `/admin` của website đó. Nếu chưa có tài khoản admin, làm theo [hướng dẫn triển khai và cấp quyền](docs/HUONG_DAN_TRIEN_KHAI.md).
2. Mở **Vị trí & cấu hình**, chọn hoặc tạo nhóm. Kiểm tra tên, mã liên kết, nhóm mặc định và tùy chọn tự tạo phiên mỗi ngày.
3. Cấu hình tọa độ, bán kính và sai số GPS phù hợp địa điểm. Có thể dùng **Lấy GPS tại vị trí đang đứng** khi thực sự ở nơi tổ chức.
4. Mở **Danh sách người tham gia**, tải mẫu CSV hoặc nhập Excel/CSV, hay dán bảng có tiêu đề: `TT | Họ và tên | Ngày sinh | Đơn vị`. Họ tên bắt buộc; ngày sinh và đơn vị trong danh sách có thể trống.
5. Xem trước lỗi/tên trùng, chọn nhập thêm hay thay thế và xác nhận đúng nhóm. Phiên đã có lượt gửi giữ danh sách lịch sử; muốn cập nhật phải chọn phiên rồi dùng **Đồng bộ danh sách vào phiên đang chọn**.
6. Mở **Lịch & phiên điểm danh** để kiểm tra ngày và giờ. Khung mặc định sáng 07:00–08:00, chiều 13:30–14:00; hệ thống dùng giờ máy chủ Việt Nam. Đổi mặc định chỉ ảnh hưởng phiên tạo sau, không thay lịch riêng hay phiên đã tạo.
7. Lấy liên kết nhóm từ cấu hình và tạo QR để chia sẻ. QR mở liên kết nhóm; không mặc nhiên là mã dùng một lần hay bằng chứng có mặt.

### Theo dõi và xử lý kết quả

Trong **Tổng quan phiên**, chọn đúng nhóm, ngày và phiên; dùng **Làm mới** khi cần.

| Mục | Cách đọc / xử lý |
| --- | --- |
| Chưa điểm danh | Người chưa gửi trong khung giờ đúng giờ. |
| Vắng | Kiểm tra người chưa có mặt/chưa được duyệt phép sau hạn đúng giờ. |
| Có lý do | Admin xem chi tiết, duyệt hoặc từ chối; yêu cầu gửi lên chưa tự được duyệt. |
| Tên không khớp | Đối chiếu tên sai hoặc tên trùng trước khi gán cho người trong danh sách. |
| Trùng thiết bị | Kiểm tra những tên dùng chung mã thiết bị, ghi chú xử lý; không tự kết luận gian lận. |
| Ngoài phiên | Đối chiếu lượt gửi trước giờ mở, ngày nghỉ hoặc không có lịch phù hợp. |
| Tất cả | Xem toàn bộ kết quả theo bộ lọc hiện tại. |

Nhận muộn sáng đến trước giờ mở chiều; nhận muộn chiều đến hết ngày. Thời điểm nhận trên máy chủ quyết định đúng giờ/muộn. Admin có thể ghi nhận thủ công, xử lý/gán kết quả và xuất CSV theo quyền của hệ thống; các thay đổi có nhật ký.

### Giao quyền cho người quản lý nhóm

Admin mở **Tài khoản quản lý nhóm**, cấp tài khoản và giao đúng nhóm. Người quản lý đăng nhập cùng đường dẫn `/admin`.

Mặc định người quản lý chỉ xem nhóm được giao. Admin có thể cấp độc lập ba quyền: **Nhập và đồng bộ danh sách**, **Chỉnh lịch ngày/khung giờ mặc định**, **Chỉnh vị trí điểm danh**. Các quyền này không mở quyền duyệt lý do, sửa/gán kết quả, xuất CSV, quản lý tài khoản hoặc xóa dữ liệu.

Khi đổi vị trí, mặc định cấu hình mới dùng cho phiên tạo sau. Muốn áp dụng cho phiên chưa kết thúc, chọn tùy chọn tương ứng trước khi lưu; người tham gia đang mở trang cần bấm **Quét lại**.

### Quản lý và sao lưu dữ liệu

Kết quả được quản lý ở `/admin` và lưu trong PostgreSQL, không ghi về Google Sheets. Dùng **Xuất CSV** để lấy báo cáo kết quả; CSV không thay thế bản sao lưu đầy đủ database.

**Quản lý dữ liệu** có ba phạm vi: xóa kết quả của nhóm, xóa cả nhóm, hoặc xóa toàn bộ dữ liệu ứng dụng. Đọc bảng xem trước và phạm vi giữ/xóa trước khi nhập câu xác nhận. Ứng dụng không có nút hoàn tác sau khi xóa thành công; sao lưu dữ liệu cần giữ trước khi thực hiện.

Các file `google_apps_script.js` và bản sao trong `downloads/` là tài liệu/mã cũ, không phải bước cấu hình của luồng PostgreSQL. Không cần tạo Google Sheet, triển khai Apps Script hoặc điền webhook Google để sử dụng bản này. Chưa có bộ nhập tự động lịch sử điểm danh từ Sheets; giữ bản xuất cũ để đối chiếu.

## Triển khai chi tiết từ đầu

Luồng triển khai: **GitHub → Vercel (web + API Node.js) → Supabase (PostgreSQL + Auth)**. Các bước dưới đây dành cho nhánh `codex/postgres-admin-dashboard`, không cần Google Sheets hay Prisma.

### Bước 1. Chuẩn bị và lấy đúng mã nguồn

Cần tài khoản GitHub có quyền đọc repository, tài khoản Supabase, Vercel và máy tính cài Git cùng Node.js 22.x (kèm npm). Hướng dẫn dòng lệnh dưới đây dùng terminal macOS/Linux hoặc Git Bash trên Windows.

Kiểm tra công cụ:

```bash
git --version
node --version
npm --version
```

Lấy bản dashboard và cài thư viện:

```bash
git clone --branch codex/postgres-admin-dashboard --single-branch https://github.com/ludarao/diemdanh.git
cd diemdanh
git branch --show-current
npm ci
cp .env.example .env.local
```

Kết quả lệnh kiểm tra nhánh phải là `codex/postgres-admin-dashboard`. Giữ nguyên `package-lock.json` để cài đúng phiên bản thư viện. Nếu đã có checkout, lưu thay đổi đang làm trước khi chuyển nhánh; không clone đè vào thư mục đang dùng.

### Bước 2. Tạo Supabase và lấy thông tin kết nối

1. Vào [Supabase Dashboard](https://supabase.com/dashboard), tạo project và chọn vùng phù hợp nơi sử dụng.
2. Đặt và lưu **mật khẩu database**. Đây là mật khẩu kết nối PostgreSQL, khác mật khẩu đăng nhập admin ứng dụng sẽ tạo ở bước 5.
3. Chờ project sẵn sàng, mở **Connect**, chọn **Transaction pooler**, sao chép URI PostgreSQL. Dùng đúng host, port và user Supabase cung cấp; user shared pooler thường dạng `postgres.PROJECT_REF`, port thường là `6543`.
4. Lấy **Project URL** và **publishable/anon key** của cùng project.
5. Lấy khóa server **service_role** hoặc secret key server tương ứng để điền `SUPABASE_SERVICE_ROLE_KEY`. Khóa này phục vụ tạo/cấp lại mật khẩu tài khoản người quản lý nhóm; không dùng publishable/anon key thay thế.
6. Chuẩn bị chứng chỉ CA nếu cần xác minh TLS theo cấu hình project.

Tham khảo cách chọn kết nối tại [tài liệu Supabase](https://supabase.com/docs/guides/database/connecting-to-postgres). Không tự đoán host hoặc dùng chuỗi kết nối của project khác.

### Bước 3. Điền biến môi trường trên máy

Mở `.env.local` bằng trình soạn thảo, thay mọi giá trị mẫu:

```dotenv
DATABASE_URL=postgresql://postgres.PROJECT_REF:MAT_KHAU_DA_URL_ENCODE@POOLER_HOST:6543/postgres
SUPABASE_URL=https://PROJECT_REF.supabase.co
SUPABASE_ANON_KEY=PUBLISHABLE_HOAC_ANON_KEY
SUPABASE_SERVICE_ROLE_KEY=SERVICE_ROLE_HOAC_SECRET_KEY_SERVER
APP_ORIGIN=http://localhost:3000
DATABASE_SSL=strict
PORT=3000
# Nếu cần CA riêng, điền nội dung PEM hợp lệ:
# DATABASE_CA_CERT=
```

| Biến | Cách điền / mục đích |
| --- | --- |
| `DATABASE_URL` | URI Transaction pooler từ Connect; thay mật khẩu database đã URL-encode. |
| `SUPABASE_URL` | Project URL HTTPS của đúng project chứa database và Auth. |
| `SUPABASE_ANON_KEY` | Publishable/anon key dùng cho luồng đăng nhập. |
| `SUPABASE_SERVICE_ROLE_KEY` | Khóa server cùng project, cần để cấp tài khoản/cấp lại mật khẩu quản lý nhóm. |
| `APP_ORIGIN` | Origin duy nhất được phép gửi yêu cầu ghi; local dùng `http://localhost:3000`. |
| `DATABASE_SSL` | Dùng `strict` để bật kiểm chứng chứng chỉ TLS. |
| `DATABASE_CA_CERT` | Nội dung chứng chỉ CA PEM nếu chuỗi chứng chỉ kết nối cần CA riêng. |
| `PORT` | Cổng server local; mặc định 3000, không cần đặt trên Vercel. |

Chỉ URL-encode **phần mật khẩu** trong URI, không encode toàn bộ URI. Ví dụ ký tự `@` trong mật khẩu phải thành `%40`. Không giữ nguyên dấu ngoặc hoặc chữ mẫu trong giá trị thực tế.

Bản `.env.example` đặt `DATABASE_SSL=require`; trong `lib/db.js`, chế độ này chỉ kiểm chứng chứng chỉ khi có `DATABASE_CA_CERT`. Hướng dẫn này dùng `strict` để yêu cầu kiểm chứng rõ ràng. Nếu lỗi chứng chỉ, cấu hình đúng CA thay vì tắt kiểm chứng. Bỏ tham số `sslmode` trong URI nếu nó ghi đè cấu hình TLS của ứng dụng.

Giữ `.env.local` ngoài Git. Không đưa URI có mật khẩu, service-role key hoặc CA private key vào frontend, README, ảnh chụp hay báo lỗi. `DATABASE_CA_CERT` chỉ nhận chứng chỉ CA công khai, không phải private key.

### Bước 4. Tạo bảng và phân quyền database

Từ thư mục dự án, sau khi điền `.env.local`, chạy:

```bash
npm run migrate
```

Script chạy các file theo thứ tự và ghi lịch sử vào `schema_migrations`:

| File | Nội dung |
| --- | --- |
| `001_core.sql` | Bảng dữ liệu, index và nhóm mặc định. |
| `002_supabase_security.sql` | RLS, quyền truy cập và đăng ký bảng Realtime. |
| `003_class_viewers.sql` | Vai trò admin/người quản lý và giao nhóm. |
| `004_class_viewers_security.sql` | Giới hạn đọc theo vai trò và nhóm. |
| `005_group_permissions.sql` | Quyền nhập danh sách và chỉnh lịch. |
| `006_location_permission.sql` | Quyền chỉnh vị trí điểm danh. |

Log thành công có `Applied:`; lần sau có thể có `Already applied:`. Kiểm tra trong Supabase SQL Editor:

```sql
SELECT version, applied_at
FROM public.schema_migrations
ORDER BY version;
```

Phải có đủ sáu phiên bản 001–006. Nếu không chạy được migration từ máy, có thể mở **SQL Editor** của Supabase và chạy toàn bộ từng file trong thư mục `migrations/`, theo đúng thứ tự trên. Không chỉ tạo bảng 001 rồi bỏ các bước phân quyền.

`npm run build` **không chạy migration**. Khi nâng cấp một database đã dùng, sao lưu trước rồi chạy `npm run migrate`; script bỏ qua phiên bản đã áp dụng.

### Bước 5. Tạo tài khoản admin đầu tiên

1. Trong Supabase mở **Authentication → Users**, tạo tài khoản email/mật khẩu. Hoàn thành xác nhận email theo luồng quản trị Supabase.
2. Sao chép **User UID** của tài khoản.
3. Mở **SQL Editor**, thay UID và email trong câu SQL sau bằng tài khoản thực tế rồi chạy:

```sql
INSERT INTO public.admin_users (user_id, email, role, enabled)
VALUES ('USER_UID_CUA_BAN', 'EMAIL_CUA_BAN', 'admin', true)
ON CONFLICT (user_id) DO UPDATE
SET email = excluded.email,
    role = 'admin',
    enabled = true;
```

4. Chỉ chạy SQL này cho tài khoản thực sự được giao quyền quản trị toàn hệ thống. Tài khoản có trong Authentication nhưng chưa được cấp quyền trong `admin_users` sẽ không vào được dashboard.
5. Nếu chỉ cấp tài khoản thủ công, tắt đăng ký công khai trong cấu hình Supabase Auth. Học viên điểm danh qua trang công khai không cần tài khoản Auth.

Ứng dụng không có email hay mật khẩu admin mặc định. Không dùng khóa API hoặc mật khẩu database để đăng nhập `/admin`.

### Bước 6. Kiểm tra trên máy trước khi deploy

```bash
npm test
npm run build
npm run dev
```

Mở:

- Trang điểm danh: [http://localhost:3000/](http://localhost:3000/).
- Trang quản trị: [http://localhost:3000/admin](http://localhost:3000/admin).

Đăng nhập admin, kiểm tra tải nhóm, danh sách và cấu hình. Nếu bạn mở bằng `127.0.0.1` thay vì `localhost`, origin sẽ khác; dùng đúng URL đã đặt trong `APP_ORIGIN`. Khi đổi `.env.local`, dừng server bằng `Ctrl+C` rồi chạy lại `npm run dev`.

Không dùng `npx serve .` cho bản này: hosting tĩnh không chạy API. Bộ test cục bộ cũng không thay thế kiểm tra kết nối Supabase thực tế hoặc đo tải production.

### Bước 7. Cấu hình project Vercel

1. Đăng nhập [Vercel](https://vercel.com), chọn **Add New → Project**, import repository `ludarao/diemdanh`. Nếu đã có project, dùng project hiện tại.
2. Trong cấu hình Git/môi trường Production của project, đặt **Production Branch** thành `codex/postgres-admin-dashboard`. Không để `main` khi nhánh đó còn là bản Google Sheets. Kiểm tra branch và commit của deployment trước khi đưa vào sử dụng.
3. Đặt **Root Directory** là thư mục gốc repository, nơi có `package.json`, `api/` và `vercel.json`; không chọn `downloads/` hay `dist/`.
4. Chọn **Framework Preset: Other** và Node.js **22.x**.
5. Kiểm tra cấu hình build:

| Thiết lập | Giá trị |
| --- | --- |
| Install Command | `npm ci` |
| Build Command | `npm run build` |
| Output Directory | `dist` |

`vercel.json` đã cấu hình build, output và rewrite cho `/api`, `/admin`. Giữ file này trong repository. Cần deploy toàn bộ dự án để Vercel tạo API Function, không chỉ tải thư mục `dist/` lên hosting tĩnh.

Tên/vị trí mục cài đặt có thể thay đổi theo giao diện Vercel; xem [tài liệu triển khai Git](https://vercel.com/docs/git).

### Bước 8. Thêm biến môi trường Production

Trong **Settings → Environment Variables**, tạo các biến sau cho **Production**:

```text
DATABASE_URL
SUPABASE_URL
SUPABASE_ANON_KEY
SUPABASE_SERVICE_ROLE_KEY
APP_ORIGIN
DATABASE_SSL
DATABASE_CA_CERT     (nếu cần CA riêng)
```

Điền cùng thông tin Supabase đã kiểm tra trên máy; `DATABASE_SSL=strict`. Với `DATABASE_CA_CERT`, dán nội dung PEM thực tế, giữ xuống dòng, không dán đường dẫn file.

Đặt `APP_ORIGIN` bằng đúng origin website chính thức, ví dụ:

```text
https://diemdanh-gps.vercel.app
```

Nếu triển khai project riêng, thay bằng domain của project đó. Không thêm `/admin`, query hoặc dấu `/` cuối. Nếu chưa biết domain trước lần deploy đầu, lấy URL sau lần deploy, cập nhật biến rồi redeploy trước khi thử đăng nhập/gửi dữ liệu.

Không cần tạo `PORT` trên Vercel. Không thêm tiền tố public cho các khóa server. File `.env.local` trên máy không tự thay thế biến Production của Vercel.

Với Preview, cấu hình biến riêng và database/Auth thử nghiệm riêng; `APP_ORIGIN` phải khớp URL preview được dùng. Không sao chép biến Production sang Preview để thử với dữ liệu học viên thật.

### Bước 9. Deploy và xác nhận hoạt động

1. Deploy từ đúng nhánh dashboard. Chờ trạng thái **Ready**.
2. Nếu vừa thay biến môi trường, vào **Deployments** và redeploy bản mới nhất của đúng nhánh. Biến mới chỉ có hiệu lực với deployment mới theo [tài liệu Vercel](https://vercel.com/docs/environment-variables).
3. Mở domain chính thức, kiểm tra trang điểm danh và `/admin`.
4. Đăng nhập admin và kiểm tra **Vị trí & cấu hình**. Chọn tọa độ thực tế, bán kính, sai số GPS và giờ điểm danh; không dùng nguyên tọa độ mẫu nếu khác nơi tổ chức.
5. Nhập danh sách thử, mở một phiên thử, lấy liên kết `/?class=ma-nhom` để thử đúng nhóm.
6. Gửi có mặt hợp lệ, gửi tên sai, báo lý do và thử tọa độ ngoài bán kính. Xác nhận dữ liệu xuất hiện đúng trên dashboard; tên sai phải cần đối chiếu, GPS ngoài phạm vi phải bị từ chối cho có mặt.
7. Kiểm tra cấp tài khoản quản lý nhóm và quyền của từng nhóm. Có thể dùng **Kiểm tra kết nối Supabase** trước khi cấp tài khoản.
8. Thử xuất CSV và kiểm tra nhật ký. Chỉ chia sẻ QR chính thức khi nhóm thử hoạt động đúng.

Để kiểm tra Realtime, mở dashboard ở hai cửa sổ và gửi lượt thử. Migration 002 đăng ký các bảng liên quan vào publication khi có `supabase_realtime`. Nếu Realtime chưa kết nối, dashboard vẫn có cơ chế tải lại dự phòng; không coi thiếu Realtime là mất dữ liệu nếu bấm **Làm mới** vẫn thấy lượt gửi.

### Bước 10. Dùng domain riêng và cập nhật phiên bản

- Thêm domain trong cấu hình Vercel, hoàn thành DNS và đợi HTTPS hoạt động.
- Đổi `APP_ORIGIN` sang origin domain chính thức rồi redeploy. Chia sẻ lại đúng domain đó; URL alias khác có thể xem trang nhưng yêu cầu ghi bị chặn nếu origin không khớp.
- Khi cập nhật mã, lấy thay đổi của nhánh dashboard, chạy kiểm tra, sao lưu và áp dụng migration mới nếu có, rồi deploy. Không chạy lệnh xóa dữ liệu để sửa lỗi migration.
- Rollback mã trên Vercel không tự rollback database. Kiểm tra tương thích schema trước khi quay về bản cũ.
- Giữ bản sao lưu database ngoài bản xuất CSV; lịch sử Google Sheets cũ cần được giữ riêng vì app chưa có bộ nhập tự động lịch sử đó.

### Xử lý lỗi triển khai

| Biểu hiện | Cách kiểm tra |
| --- | --- |
| Website vẫn hiện bản Google Sheets | Kiểm tra Production Branch, commit deployment và domain đang trỏ tới; phải là nhánh dashboard. |
| `npm ci` hoặc build lỗi | Dùng Node.js 22.x, giữ lockfile, kiểm tra Root Directory và log build. |
| `/admin` hoặc `/api` trả 404 | Deploy toàn bộ repo, giữ `vercel.json`; không chỉ upload `dist/`. |
| Chưa cấu hình database/Auth | Kiểm tra tên biến, phạm vi Production/Preview rồi redeploy. |
| Database không kết nối | Kiểm tra project đang hoạt động, URI pooler, user, mật khẩu URL-encode, TLS/CA và network restrictions. |
| Lỗi chứng chỉ TLS | Kiểm tra CA và hostname đúng; không đổi sang `no-verify` để che lỗi. |
| Không thấy bảng / cột quyền | Kiểm tra `schema_migrations` có đủ 001–006 và ứng dụng kết nối đúng database. |
| Email/mật khẩu không đúng | Kiểm tra tài khoản Auth, xác nhận email, mật khẩu và project của `SUPABASE_URL`. |
| Tài khoản chưa có quyền truy cập | Kiểm tra UID trong `admin_users`, `enabled=true`, vai trò `admin`. |
| Yêu cầu không đến từ ứng dụng này | So URL đang mở với `APP_ORIGIN`; sửa đúng môi trường rồi redeploy. |
| Không cấp được tài khoản quản lý | Kiểm tra service-role/secret key đúng project, migration đủ và nút kiểm tra kết nối Supabase. |
| GPS không hoạt động trên điện thoại | Dùng HTTPS, bật định vị và quyền vị trí cho đúng website, sau đó Quét lại. |
| Dữ liệu chưa tự hiện | Bấm Làm mới, kiểm tra đúng nhóm/ngày/phiên; xem trạng thái Realtime hoặc polling. |

Khi cần chẩn đoán thêm, xem **Build Logs** hoặc log API Function trong Vercel và Auth/database logs trong Supabase. Chỉ chia sẻ mã lỗi và nội dung đã che khóa, mật khẩu, thông tin học viên. Hướng dẫn chuyên sâu: [cấu hình và cấp quyền](docs/HUONG_DAN_TRIEN_KHAI.md).

## Dữ liệu và tương thích

- URL `?class=...`, mã/tên nhóm người dùng đã tạo, tài khoản và dữ liệu cũ được giữ. Không đổi tên bảng classes/students/class_viewers để đổi nhãn.
- Bảng tổng hợp lấy lần có mặt đầu tiên của từng người/phiên; giữ lịch sử lượt gửi. Retry cùng request ID không tạo thêm bản ghi.
- Nhập danh sách không âm thầm thay snapshot của phiên đã có lượt gửi. Người có quyền chọn đồng bộ để áp dụng cho đúng phiên. Snapshot rỗng được tự phục hồi; giữ tên nhập, giờ gửi, lý do và tình trạng duyệt.
- Ngày sinh không trả qua API công khai. File danh sách thật không nhúng vào mã nguồn/build; `.local/` bị loại khỏi Git.
- Cảnh báo thiết bị là dấu hiệu cần đối chiếu, không tự kết luận gian lận. GPS do trình duyệt cung cấp vẫn cần kiểm chứng theo quy trình thực tế.
- Chưa có bộ nhập tự động lịch sử Google Sheets cũ, thêm phiên thứ ba hoặc đo tải production. Kiểm thử PGlite/fixture cục bộ không thay thế đo tải PostgreSQL thật.
