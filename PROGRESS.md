# Tiến độ dự án

_Cập nhật: 29/11/2026 (03:40)_

## Phim đang làm: "Câu nói bị cấm"
Kịch bản đã duyệt: `docs/phim/cau-noi-bi-cam/kich-ban-cau-noi-bi-cam-v2.md` (2:43, 42 shot).

| Hạng mục | Trạng thái |
|---|---|
| Kịch bản v2 | ✅ Đã duyệt |
| Dàn 11 nhân vật (quần áo thật từ Roblox) | ✅ Xong, đã chụp kiểm tra |
| Map (cổng + bảng 3 dòng, phố, 10 nhà mái kín, quầy kem, trường, cây đa, bến xe, nhà Na, nhà Bo) | ✅ Xong |
| Đạo cụ twist 3 (khung ảnh mẹ, bức vẽ bút sáp) | ✅ Xong |
| Bộ animation R6 (≈66 động tác) | ✅ Xong |
| Stage (42 shot) + FilmPlayer + EditPreview | ✅ Xong, chạy thử trọn phim trong Play: SHOT 1..42 + DONE, không lỗi (29/11) |
| Ngoại hình mẹ Na (người dùng tự tạo trong Studio) | ✅ Bản chuẩn `Workspace.Cast.MeNa`; đã chép sang `ServerStorage.Characters.MeNa` và ảnh `AnhMeNa` trong khung (29/11). Bản cũ ở `ServerStorage.Backup_MeNa_NgoaiHinhCu` |
| Kiểm tra bằng ảnh từng shot | ✅ Đã kiểm đủ 42 shot trong khung 9:16 (29/11) |
| Quay + xuất video | ⬜ Chưa làm |

## Việc tiếp theo
0. ~~Chạy thử trọn phim trong Play~~ ✅ 29/11 xong (gấu bông theo người OK). Lưu ý: nhớ xóa thuộc tính Workspace `PreviewShot`/`CamFreeze` sau khi xem thử 1 shot, nếu không Play chỉ chạy 1 shot.
   Cũ: (log `SHOT 1..42`, `DONE`), xem lại các shot đã đổi góc 29/11: 3, 10, 11, 13, 15, 16, 18, 19, 21, 22, 23, 24, 26, 36, 38, 39, 40, 41. Kiểm tra gấu bông của Na5Tuoi theo người trong shot 33–35.
1. Mở lại place "cam tạm biệt" trong Roblox Studio. **Kiểm tra các chỉnh sửa cuối phiên (28–29/11) còn hay mất** (nếu người dùng chưa lưu trước khi đóng Studio):
   - Tóc/kính của Na và Na5Tuoi đã chỉnh để lộ mặt; kính Transparency 0.02.
   - Ba lô đỏ mới (94969178781492) cho Na; mũ đầu bếp nối lại vào Head.
   - Phông bức vẽ đổi sang ComicNeueAngular; vị trí bức vẽ dưới sàn `(-70.2, 0.47, 38.7)`.
   - Stage: chỉnh bố cục các shot 2, 4, 5, 6, 7, 9, 32, 33, 40–42; animation mới Point_Side, Wave_Soft_L, Hold_Hands_R2/L2.
2. Xuất mã nguồn các script trong Studio vào thư mục `roblox/` của kho này (CastBuilder, HouseBuilder, EditPreview, CNBC.Anims, CNBC.Faces, CNBC.Stage, FilmPlayer).
3. Kiểm tra bằng ảnh các shot còn lại (đặc biệt 10–13, 15–27, 29–30, 33–41) bằng `require(ServerStorage.EditPreview).Show(n, 0..1)`.
4. Chạy thử trọn phim trong Play (log `SHOT 1..42`, `DONE`).
5. Quay theo đoạn ~20–30 giây, xuất theo `docs/quy-uoc/quy-trinh-mau-goc-quay-render.md`.

## Ngoại hình mẹ Na (ĐÃ CHỐT, KHÔNG được thay)
Người dùng tự tạo trong Roblox Studio, bản chuẩn là `Workspace.Cast.MeNa` (và `Workspace.CastLineup.MeNa`):
- Tóc búi nâu `MeNa_Hair` (lớp **Hat**, mesh `rbxassetid://851841856`).
- Áo `http://www.roblox.com/asset/?id=126444440` (áo xám, cổ trắng, cà vạt đen), quần `http://www.roblox.com/asset/?id=5230807754` (xanh nhạt họa tiết sao).
- Kính tròn `MeNa_Kinh` (mesh 79181777882325), riêng bản trong Cast.
- `ServerStorage.Characters.MeNa` và ảnh `KhungAnh.AnhMeNa` (scale 0.36) đã chép từ bản này. Riêng trong ảnh, tóc và kính đặt Transparency 0 vì nằm sau tấm kính `MatKinh` (trong suốt) thì phụ kiện hơi trong suốt bị Roblox không vẽ.
- Nếu sửa ngoại hình mẹ, sửa ở Cast rồi chép lại sang hai chỗ trên. Khi so sánh ngoại hình nhớ tính cả `Hat`, không chỉ `Accessory`.

## Bẫy mới phát hiện (29/11)
- **Humanoid dựng lại AccessoryWeld** khi model được đưa vào Workspace (theo Attachment) → chỉnh `AccessoryWeld.C1` sẽ bị mất. Muốn dời tóc/kính phải sửa **Attachment trong Handle**. Đã làm vậy cho tóc/kính Na và Na5Tuoi (SS, Cast, CastLineup); giá trị cũ lưu ở thuộc tính `CFrame_Cu` / `C1_Cu`.
- Phụ kiện hơi trong suốt (0.001–0.02) nằm sau mặt kính `MatKinh` thì không được vẽ → trong ảnh mẹ đặt Transparency 0.
- `screen_capture` đôi khi chụp lúc texture/cỏ chưa tải → đợi ~2 giây sau `EditPreview.Show` rồi mới chụp. Studio thu nhỏ thì ảnh chụp trống → nhắc người dùng mở cửa sổ Studio.
- Ảnh chụp Studio là khung ngang; video là 9:16 → chỉ phần giữa (rộng = cao×9/16) được tính. Nên đặt `CurrentCamera.FieldOfView` = `fov0` của shot trước khi chụp, và kiểm tra bằng phép chiếu đầu nhân vật (|x| ≤ 1 theo khung 9:16).
- EditPreview giờ cho các phần gắn WeldConstraint vào Torso (vd gấu bông của Na5Tuoi) đi theo tư thế (đánh dấu `WELDFOLLOW`). Trong Play vật lý tự lo.

## Sửa lỗi người dùng báo (29/11, 04:2x)
- **Mất mái nhà Na:** các shot trong nhà Na (5, 17, 18, 19, 28–31, 38, 39) có `hide={"09_NhaNa"}` → ẩn cả mái, trần, tường trước. Đã bỏ hide ở các shot này (máy quay đều nằm trong nhà nên không cần ẩn). KHÔNG thêm lại `hide` cho nhà Na. Cảnh đêm: đèn trong nhà tự giảm còn 0.18 khi giờ > 19 hoặc < 6 (`NIGHTDIM` trong FilmPlayer + EditPreview).
- **Đường bị chèn (z-fighting):** `00_Ground.DuongPho` (đá, dài 300) chồng lên `DuongBenXe` (nhựa, x 60..150) cùng độ cao. Đã cắt DuongPho còn x −150..60. Nâng `BacTam` các nhà 0.01 để khỏi chồng `Mong`.
- **Bo lơ lửng (shot 24):** xe tải chạy theo `ease`, Bo chạy tuyến tính → lệch tới 3.5 stud. Đã thêm `moveEase=true` cho Bo (FilmPlayer đã hỗ trợ; EditPreview vừa thêm hỗ trợ).

## Sửa lỗi người dùng báo (29/11, 14:2x)
- **Mất mái/trần nhà (shot 14 nhà Bo; trước đó nhà Na):** mái, trần, đầu hồi, ống khói của 09_NhaNa và 10_NhaBo đã bỏ hậu tố `_HideForCam` → không bao giờ bị ẩn. Chỉ tường trước/cửa sổ/chậu hoa còn được ẩn khi cần.
- **Nhà phố nhấp nháy (shot 4…):** 288 cặp mặt trùng (z-fighting), lớn nhất là `NepChan` dày bằng `Tuong`. Đã nới nẹp/khung ra 0.03–0.04 và thụt kính/sàn/cửa vào; kích thước cũ lưu ở thuộc tính `SizeCu`. Còn 10 cặp mặt đáy khung cửa trùng đáy tường (quay xuống đất, không thấy).
- **Động tác:** mẹ Bo shot 23 dùng `Bow_Goodbye` (chắp tay cúi chào → đứng lên vẫy 2 nhịp → hạ tay; bù góc hông để chân thẳng). `Wave_Soft_L` (Na cuối phim) và `Wave_Teddy` (Na 5 tuổi) viết lại mềm hơn. Anims hỗ trợ `smooth=true` (spline Catmull-Rom).
- **Khung dọc 9:16:** `Workspace.Vertical=false` còn sót làm phim ra 16:9 → đã xóa (mặc định dọc, camera lăn 90°). Sửa `wideFov`: `tan(c/2)=tan(fov/2)*9/16` để khớp bố cục 9:16 đã kiểm. Khung an toàn (dải tối 2 bên) mặc định TẮT vì người dùng thấy như lỗi; bật bằng `Workspace.SafeFrame=true` khi cần căn khung. Xuất: `transpose=2,crop=H:H*16/9`, scale 1080×1920.
- Lưu ý: khung xem Studio hiện chỉ cao ~643 px → video gốc 643×1143 rồi phóng lên 1080×1920. Muốn nét hơn: phóng to cửa sổ, đóng các bảng, bật DSR/VSR.

## Sửa lỗi người dùng báo (29/11, 14:4x)
- **Na bay lên khi vào nhà Bo (shot 14):** tia dò mặt đất phóng từ y=6.5 chạm `KhungCuaTren` → nhấc nhân vật lên 6.5. Đã hạ điểm phóng xuống y=3.5 (FilmPlayer + EditPreview). Đã quét: không còn vị trí nào khác bị ảnh hưởng.
- **Cảnh đầu phim quá gần:** đo % chiều cao khung 9:16 mỗi nhân vật chiếm; lùi máy theo hướng nhìn cũ cho shot 2, 5, 7, 10, 14, 16 (nhắm 45–60%). Shot 7: giảm dolly, Na/Bo đứng sát quầy kem hơn. Shot 13 (zoom cận cố ý) giữ nguyên.
- **Na chồng vào tay ông khi dắt đi (shot 27, cả shot 4):** tâm hai người cách 1.7 stud < tổng nửa bề ngang thân. Đã giãn ra 3.2 stud; `Walk_Hold_L/R` tay nắm dang ra 4° (trước là −12° khép vào người). Kiểm bằng GetPartsInPart: không còn chồng (trừ tay chạm tay), hai bàn tay cách ~0.5 stud.

## Sửa lỗi người dùng báo (29/11, 14:5x)
- **Xe tải biến mất, Bo ngồi giữa không (shot 21–24):** sau khi dừng Play (Team Create), Studio giữ lại vị trí xe đã bị FilmPlayer giấu xuống −300; FilmPlayer lại lấy vị trí gốc = vị trí hiện tại → xe luôn ở dưới đất. Đã lưu thuộc tính `PivotGoc` cho `XeTaiThung` và `XeBuytVang`; FilmPlayer và EditPreview dùng `PivotGoc`. Lưu ý: sau mỗi lần Play, xe trong Edit có thể lại nằm dưới đất — vô hại cho phim, EditPreview tự đưa về.
- **Tường nhà Bo bị xóa khi Na đi vào (shot 14):** bỏ `hide`. Máy quay đi thẳng trục khung cửa (x = −31), cao 5.2→5.6 nhìn chéo xuống qua đầu Na thấy phòng trống; Na dừng ở ngưỡng cửa (z = 21). Cửa chính đã mở sẵn.

## Sửa lỗi người dùng báo (29/11, 15:0x)
- **Shot 20 (Na chạy ra bến xe) máy không bắt Na:** camera cũ đi tuyến tính 14 stud trong khi Na chạy 20 stud → Na trôi khỏi khung. Giờ camera bám theo Na: cùng độ lệch (−5.5, 3.3, −5.5) đầu/cuối, Na `moveEase=true` khớp nhịp camera; Na luôn ở x≈0.3 trong khung 9:16.
- **Ông lún sàn khi quỳ (shot 38, 39):** `Kneel`/`Hug_Kneel` chỉ gập chân phải, chân trái thẳng đứng nên cắm xuống sàn 0.75 stud. Thêm gập chân trái (LL −74/−70) và hạ thân ít hơn (0.85/0.95). Điểm thấp nhất giờ 0.48/0.42 (sàn 0.36).

## Quay & xuất (29/11, 15:1x)
- Công cụ `video_capture` của Studio MCP chỉ ~10–15 fps (thử đoạn 40–42: 225 khung/22 s, rớt 112) → không đạt 60 fps. Người dùng chọn **ghi bằng OBS 60 fps**, sau đó chạy `tools/xuat_916_60fps.sh input output` (tìm hết màn đen đầu ≥3 s, cắt giữa H×16/9, xoay `transpose=2`, 1080×1920, 60 fps, x264 crf 14).
- FilmPlayer ẩn thanh menu Roblox khi chạy (`HIDECORE`). Đã xóa FilmFrom/FilmTo → bấm Play là chạy cả phim 2:43 (4 s màn đen đầu, màn đen khi hết).

## Animation & biểu cảm sống động hơn (29/11, 15:4x)
- `CNBC.Anims`: thêm lớp `A.Life` cộng vào mọi animation (thở, đầu đảo nhẹ, tay đung đưa, dồn trọng tâm; đi/chạy có nhún, xoay thân, đầu bù; nói có gật). Tay đang nắm/ôm/bế không bị lắc. Mọi animation lặp ≥3 khung tự dùng spline mềm. Chuyển động tác 0.2 s → 0.4 s có ease.
- `CNBC.Faces`: thêm `F.Tick` — chớp mắt (mắt Bored + ẩn mắt 0.15 s, chu kỳ 2.8–4.6 s theo nhân vật, có lúc chớp đôi) và nhép miệng theo khẩu hình trong gói 134181482371523 (Extra Mouths 3: A/I, E, O/U, C-S-T, F-V, L, cười nói) khi thoại.
- `Stage`: thêm `talk={{t0,t1}}` cho người nói ở shot 7, 11, 12, 13, 21, 22, 23, 26, 27, 38, 42.
- Bản cũ: `ServerStorage.Anims_Backup_2911`, `Faces_Backup_2911`, `Stage_Backup_2911`.
- Cần quay lại bằng OBS rồi chạy `tools/xuat_916_60fps.sh` (viewport bản ghi trước: crop 1422×800 tại x=249, y=189).

## Sửa (29/11, 15:5x)
- **Hở khớp tay/chân/cổ:** C0/C1 của vai, hông, cổ ở mọi nhân vật lệch ~5% so với kích thước thật (đẩy tay/chân/đầu ra 0.05–0.1 stud). Đã đặt lại theo kích thước part (giữ hướng xoay) cho Cast, CastLineup, ServerStorage.Characters, ảnh mẹ. Giá trị cũ ở thuộc tính `C0Cu`/`C1Cu` của Motor6D. Nếu dựng nhân vật mới bằng ScaleTo, kiểm tra lại khớp.
- **Nhân vật bị nháy:** `F.Tick` gán lại Texture mỗi khung hình → Roblox tải lại decal → nháy. Giờ chỉ gán khi đổi. Chớp mắt không đổi ảnh nữa mà ẩn mắt + hiện mi khép.
- **Mắt nhắm:** gói mặt không có mắt nhắm → `F.Closed(head)` vẽ 2 đường mi cong bằng SurfaceGui trên tấm trong suốt `MiMat` hàn trước mặt (SurfaceGui gắn thẳng lên Head bị lưới đầu che). Mặt `face="sleep"`: ông ngủ (shot 17), Na 5 tuổi ngủ gục khi được bế (shot 35). FilmPlayer tạo sẵn mi cho mọi nhân vật (`PRECLOSE`).

## Sửa tóc cô giáo chớp trắng (29/11, 16:0x)
- Tóc `CoGiao_TocDenDai` là SpecialMesh có ảnh tải riêng; khi cô từ chỗ giấu vào shot 40, ảnh tải chậm 1 khung → lộ màu nền xám trắng. Đã: (1) FilmPlayer `PRELOAD` — ContentProvider:PreloadAsync(cast, map, CNBC) trong màn đen đầu (~4.4 s, màn đen đầu giờ ~8.4 s); (2) đổi màu nền tóc cô giáo sang tối (25,22,22), màu cũ ở thuộc tính `ColorCu`. KHÔNG đổi tóc các nhân vật khác (mẹ Na đã chốt).

## Sửa chớp 1 khung khi chuyển shot + mặt nhòe khi đổi cảm xúc (29/11, 16:1x)
- Phân tích bản OBS 15-21-51: chớp 1 khung ngay đầu mỗi shot (vd 0:23, 2:23): khung đầu diễn viên đã dời chỗ nhưng tư thế chưa áp, phụ kiện (mũ, tóc) chưa bám → ông mất mũ/đứng thẳng, tóc cô giáo "chớp trắng".
- FilmPlayer `PREPOSE`: mỗi lần chuyển shot hiện màn đen 3 khung, áp tư thế, rồi mới hiện; đã kiểm trong Play: tư thế + mũ đúng từ khung đen thứ 2. `tools/xuat_916_60fps.sh` tự bỏ khung đen (blackframe pblack ≥ 97 %; cảnh tối nhất phim chỉ ~39 %).
- `PRELOAD` thêm toàn bộ ảnh biểu cảm (Brows/Eyes/EyeCol/Mouth/khẩu hình) + giữ "nóng" bằng decal ẩn `FaceWarm` → đổi cảm xúc không bị nhòe.
- Script xuất mới tự tìm đoạn phim: hết màn đen dài (≥3 s) cuối cùng trước phim → đầu màn đen cuối.

## Nhật ký
- 28/11: Viết kịch bản "Câu nói bị cấm" (bản 1 bị chê khó hiểu → viết lại v2 với chuỗi logic rõ, người dùng duyệt). Đặt quy ước Na, nhịp dồn dập, cách làm kịch bản mẫu.
- 28/11: Dựng nhân vật, map; người dùng yêu cầu nhà có mái kín, quần áo thật, sửa bánh xe → đã làm. Sửa đầu ông nội (bỏ tóc chèn mũ), đổi ngoại hình mẹ Na (tóc nâu búi, chỉ chung kính).
- 28–29/11: Bộ animation, Stage 42 shot, FilmPlayer, EditPreview; kiểm tra và chỉnh nhiều shot.
- 29/11: Tạo kho GitHub để bàn giao.
- 29/11: Đẩy kịch bản v2 vào `docs/phim/cau-noi-bi-cam/kich-ban-cau-noi-bi-cam-v2.md` (lấy từ dự án NGỌC NGUYÊN).
- 29/11: Đồng bộ ngoại hình mẹ Na (bản người dùng sửa) vào `Workspace.Cast.MeNa` và `CastLineup.MeNa`; chụp kiểm tra hàng diễn viên và shot 32 OK; lưu place (version 19).
- 29/11: Lỡ thay mẹ Na trong Cast bằng bản ServerStorage (cũ); đã khôi phục nguyên bản người dùng tạo, lưu place.
- 29/11: Chép mẹ Na (bản người dùng tạo) sang ServerStorage.Characters và ảnh trong khung; chụp kiểm tra shot 29 OK (tóc búi + kính hiện rõ); lưu place (version 22).
- 29/11: Đổi nền ảnh mẹ (NenAnh) sang xám xanh (72,88,104) cho mẹ nổi.
- 29/11: Kiểm tra & sửa shot: 3 (dời bác đưa thư khỏi ống kính), 10 (góc chéo thấy hốc cây), 12–13 (giờ hoàng hôn 17.6→17.8; shot 13 nâng máy quay lên ngang mặt Na), 15 (góc mới thấy Na + 2 bà + ông kem), 16 (góc chéo + cờ `ev.hocTrong` ẩn KhoBau_* trong FilmPlayer và EditPreview). Sửa tóc/kính Na, Na5Tuoi lộ mặt trong Cast. Lưu place (version 26).
- 29/11 (đợt 2): Kiểm đủ 42 shot theo khung 9:16. Đổi góc/bố cục: 11, 18, 19 (lên ngang mặt Na), 21 (dời Thung10 trên xe tải để thấy Bo), 22 + 26 (Na nấp sau vách mái chờ, ông/mẹ Bo không bị che; dời MeBo sang (89.4,-4.3) ở 21–23), 23 (góc đối thoại), 24, 36 (cả phố đứng gọn sau lưng, máy cao thấy rõ bảng + ông kem), 38 (cận mặt ông qua vai Na), 39 (góc nghiêng thấy Na ôm ông), 40 (cảnh rộng có cả phố), 41 (chính diện ông + Na vẫy). Sửa EditPreview cho gấu bông theo người. Lưu place (version 32).
- 29/11: Chạy trọn phim trong Play → SHOT 1..42, DONE, không lỗi. Đã gỡ PreviewShot=7/CamFreeze=0.6 còn sót. Kiểm gấu bông Na5Tuoi theo torso trong Play.
- 29/11: Sửa mất mái nhà Na, đường chồng lấn, Bo lơ lửng shot 24. Lưu place (version 35).
- 29/11 chiều: Sửa mái nhà Bo/Na, z-fighting nhà phố, động tác chào mẹ Bo + vẫy của Na, khung dọc 9:16. Lưu place (version 40).
- 29/11 chiều (2): Bỏ viền đen, sửa Na bay lên ở nhà Bo, lùi máy cảnh đầu phim, sửa Na chồng tay ông (shot 4, 27). Lưu place (version 42).
- 29/11 chiều (3): Sửa xe tải biến mất (PivotGoc), shot 14 quay qua khung cửa thay vì xóa tường. Lưu place (version 44).
- 29/11 chiều (4): Sửa shot 20 camera bám Na, ông quỳ không lún sàn (38, 39). Lưu place (version 45).
- 29/11 chiều: Xuất bản 1 (1080×1920 60fps) từ OBS. Làm lại chuyển động phụ, chớp mắt, nhép miệng. Lưu place (version 49).
- 29/11 chiều: Sửa hở khớp, nháy mặt, ông ngủ nhắm mắt. Lưu place (version 51). Chờ quay OBS lại.
