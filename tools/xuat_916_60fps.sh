#!/usr/bin/env bash
# Xuất phim "Câu nói bị cấm" từ bản ghi OBS (Window Capture cửa sổ Studio, camera trong game đã lăn 90°)
# Dùng: ./xuat_916_60fps.sh input.mkv [output.mp4] [VX VY VH]
#   VX VY VH: góc trên-trái và chiều cao khung xem (viewport) trong bản ghi 1920x1080. Mặc định 4 189 800.
# 1) tìm màn đen đầu (>= 3 s) và màn đen cuối -> đoạn phim
# 2) cắt giữa viewport rộng VH*16/9, xoay về dọc, 1080x1920, 60 fps
# 3) bỏ các khung đen ngắn ở mỗi lần chuyển shot (FilmPlayer PREPOSE)
set -euo pipefail
IN="$1"; OUT="${2:-cau_noi_bi_cam_1080x1920_60fps.mp4}"
VX="${3:-4}"; VY="${4:-189}"; VH="${5:-800}"; VW=1912
CW=$(python3 -c "print(min($VW, int($VH*16/9))//2*2)")
CX=$(python3 -c "print($VX + ($VW-$CW)//2)")
VIEW="crop=${CW}:${VH}:${CX}:${VY}"
BL=$(ffmpeg -hide_banner -nostats -i "$IN" -an -vf "$VIEW,blackdetect=d=0.5:pix_th=0.08" -f null - 2>&1 | grep -o 'black_start:[0-9.]* black_end:[0-9.]*' || true)
read START END < <(echo "$BL" | python3 -c "
import sys,re
b=[tuple(map(float,re.findall(r'[0-9.]+',l))) for l in sys.stdin if l.strip()]
end=b[-1][0]                                   # màn đen cuối
start=max(e for s,e in b if e-s>=3 and e<end-10) # hết màn đen dài cuối cùng trước phim
print(start,end)")
echo "Phim: $START -> $END"
ffmpeg -hide_banner -y -ss "$START" -to "$END" -i "$IN" -an \
  -vf "$VIEW,blackframe=amount=0:threshold=24,metadata=select:key=lavfi.blackframe.pblack:value=97:function=less,setpts=N/(60*TB),transpose=2,scale=1080:1920:flags=lanczos,unsharp=5:5:0.35,fps=60" \
  -c:v libx264 -preset slow -crf 14 -profile:v high -pix_fmt yuv420p -movflags +faststart "$OUT"
ffprobe -v error -show_entries stream=width,height,r_frame_rate:format=duration -of default=nw=1 "$OUT"
