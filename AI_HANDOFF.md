# Hướng dẫn tiếp quản cho AI

## Người dùng và mục tiêu
- Người dùng làm kênh video Roblox Shorts dọc, kể chuyện có plot twist, **phù hợp trẻ em**. Trao đổi bằng **tiếng Việt**.
- Quy trình mỗi phim: viết kịch bản → người dùng duyệt → dựng nhân vật, map, đạo cụ trong Roblox Studio → animation + script quay → quay từng đoạn → xuất 1080×1920.

## Quy tắc bắt buộc (người dùng đã đặt)
1. **Nhân vật chính luôn là Na.** Tóc `114299185303842`, kính `97474105524970` cố định. Quần áo, phụ kiện khác đổi theo kịch bản. Xem `docs/quy-uoc/quy-uoc-nhan-vat-chinh.md`.
2. **Nhân vật phụ không được trông giống Na.** (Ví dụ mẹ Na chỉ chung cặp kính tròn.)
3. **Kịch bản theo nhịp dồn dập**: lời đọc liên tục, KHÔNG có dòng "(im lặng)", không dừng nhạc, shot 3–5 giây. Xem `docs/quy-uoc/quy-uoc-nhip-kich-ban.md`.
4. **Viết kịch bản theo mẫu đã duyệt** (`docs/quy-uoc/cach-lam-kich-ban-mau.md`, mẫu là "Câu nói bị cấm" v2): dựng chuỗi logic trước, mọi chi tiết đầu phim phải có đáp án cuối phim, lời kể nối bằng nguyên nhân – kết quả, mọi hành động nhân vật phải có lý do.
5. **Trang phục dùng quần áo/phụ kiện thật từ kho Roblox (Creator Store, miễn phí)**, không ghép khối màu. Nhà cửa phải có mái kín, đẹp.
6. Biểu cảm chỉ dùng gói mặt `134181482371523`, không biểu cảm kinh dị/lố. Không Bloom/SunRays/DOF/Atmosphere chói, không Neon. Không phụ đề/bong bóng thoại/nhạc trong cảnh quay (thêm ở khâu dựng).
7. Không dùng đồ trả phí. Xóa mọi script và Sound trong asset tải về.
8. Luôn **chụp ảnh kiểm tra** trong Studio trước khi báo xong; sửa đến khi nhìn đúng.
9. **Cập nhật `PROGRESS.md` lên GitHub thường xuyên** (sau mỗi mốc việc) để AI khác tiếp tục được.

## Công cụ cần có
- Kết nối **Roblox Studio MCP** (execute_luau, screen_capture, insert_asset, search_asset, start_stop_play, get_console_output). Studio chạy trên máy người dùng, place **"cam tạm biệt"** (placeId 116759327484351).
- Quyền ghi kho GitHub này.

## Bẫy kỹ thuật đã gặp (đọc kỹ)
- Trong **Edit mode** không có vật lý: phụ kiện (tóc, kính, mũ) không tự bám theo khi PivotTo/ScaleTo → gọi `CastBuilder.Snap(rig)`.
- Edit mode **không vẽ `Motor6D.Transform`** → để xem tư thế dùng `Anims.Bake` trên bản sao (`ServerStorage.EditPreview`).
- Phụ kiện lấy từ gói NPC có thể mang **mối hàn cũ** nối vào đầu nhân vật gốc → nối lại vào Head của diễn viên.
- Tóc của Na có lớp vỏ màu da che mặt: đã chỉnh vị trí tóc/kính (Head-relative), kính đặt Transparency 0.02.
- Quần áo: dùng **ID ảnh** (Decal.Texture) làm ShirtTemplate/PantsTemplate; ID catalog cũ không hiện.
- Phông viết tay PatrickHand thiếu dấu tiếng Việt → dùng `ComicNeueAngular` Bold.
- SurfaceGui trên Part quá mỏng không hiện: độ dày ≥ 0.1, MaxDistance = 0.
- `Lighting.Technology = Future` phải người dùng tự đặt.
- `InsertService:LoadAsset` có thể bị từ chối; khi đó dùng công cụ `insert_asset`.
- Luôn nhắc người dùng **lưu place** (Ctrl+S / Publish) — đã từng mất dữ liệu vì đóng Studio khi chưa lưu.

## Cách cập nhật tiến độ
Sau mỗi mốc: sửa `PROGRESS.md` (mục "Đang làm", "Việc tiếp theo", "Nhật ký"), đẩy cùng các tài liệu/script đã thay đổi trong một commit.
