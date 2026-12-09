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

## Chạy và triển khai

Đọc [hướng dẫn cấu hình và cấp quyền](docs/HUONG_DAN_TRIEN_KHAI.md). Cần Node.js 22+.

```bash
npm ci
cp .env.example .env.local
# Điền biến trong editor, không commit secrets.
npm run migrate
npm test
npm run build
npm run dev
```

Trang điểm danh: `http://localhost:3000/`. Admin/quản lý nhóm: `http://localhost:3000/admin`.

Cần migrations 001–006. Bản đang nâng cấp cần chạy đủ `005_group_permissions.sql` và `006_location_permission.sql`; các quyền mới mặc định tắt. Admin mở **Tài khoản quản lý nhóm → Cấp quyền** để bật cho tài khoản hiện có. Không cần khóa mới cho việc cấp thêm quyền; `SUPABASE_SERVICE_ROLE_KEY` ở server dùng để tạo/cấp lại mật khẩu tài khoản.

## Dữ liệu và tương thích

- URL `?class=...`, mã/tên nhóm người dùng đã tạo, tài khoản và dữ liệu cũ được giữ. Không đổi tên bảng classes/students/class_viewers để đổi nhãn.
- Bảng tổng hợp lấy lần có mặt đầu tiên của từng người/phiên; giữ lịch sử lượt gửi. Retry cùng request ID không tạo thêm bản ghi.
- Nhập danh sách không âm thầm thay snapshot của phiên đã có lượt gửi. Người có quyền chọn đồng bộ để áp dụng cho đúng phiên. Snapshot rỗng được tự phục hồi; giữ tên nhập, giờ gửi, lý do và tình trạng duyệt.
- Ngày sinh không trả qua API công khai. File danh sách thật không nhúng vào mã nguồn/build; `.local/` bị loại khỏi Git.
- Cảnh báo thiết bị là dấu hiệu cần đối chiếu, không tự kết luận gian lận. GPS do trình duyệt cung cấp vẫn cần kiểm chứng theo quy trình thực tế.
- Chưa có bộ nhập tự động lịch sử Google Sheets cũ, thêm phiên thứ ba hoặc đo tải production. Kiểm thử PGlite/fixture cục bộ không thay thế đo tải PostgreSQL thật.
