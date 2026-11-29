#!/usr/bin/env bash
# Xuất phim "Câu nói bị cấm" từ bản ghi OBS (khung xem Studio nằm ngang, camera đã lăn 90°)
# Dùng: ./xuat_916_60fps.sh input.mkv output.mp4
set -euo pipefail
IN="$1"; OUT="${2:-cau_noi_bi_cam_1080x1920_60fps.mp4}"
FILM=163   # tổng thời lượng phim (giây)

# 1) Tìm điểm hết màn đen đầu (phim bắt đầu)
START=$(ffmpeg -hide_banner -i "$IN" -vf "blackdetect=d=3:pix_th=0.08" -an -f null - 2>&1 \
  | grep -o 'black_end:[0-9.]*' | head -1 | cut -d: -f2)
START=${START_OVERRIDE:-$START}
echo "Phim bắt đầu ở giây $START"

# 2) Kích thước khung xem: chiều cao H (= chiều ngang video dọc), giữ H*16/9 giữa chiều rộng
IFS=, read W H < <(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$IN")
CW=$(python3 -c "print(min($W, int($H*16/9))//2*2)")
echo "Khung gốc ${W}x${H} -> cắt ${CW}x${H} -> xoay -> 1080x1920"

# 3) Cắt, xoay về dọc, phóng 1080x1920, 60fps, chất lượng cao
ffmpeg -hide_banner -y -ss "$START" -t "$FILM" -i "$IN" -an \
  -vf "crop=${CW}:${H}:(iw-${CW})/2:0,transpose=2,scale=1080:1920:flags=lanczos,unsharp=5:5:0.35,fps=60" \
  -c:v libx264 -preset slow -crf 14 -profile:v high -pix_fmt yuv420p -movflags +faststart "$OUT"
ffprobe -v error -show_entries stream=width,height,r_frame_rate:format=duration -of default=nw=1 "$OUT"
