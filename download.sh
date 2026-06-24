#!/bin/bash

mkdir -p pages

ENTRIES=(
  "01-tap-hop|https://vuihoc.vn/tin/thcs-tap-hop-toan-6-chuong-trinh-moi-4337.html"
  "02-tap-hop-so-tu-nhien|https://vuihoc.vn/tin/thcs-li-thuyet-tap-hop-so-tu-nhien-va-cach-ghi-so-tu-nhien-toan-6-4338.html"
  "03-cac-phep-tinh-so-tu-nhien|https://vuihoc.vn/tin/thcs-cac-phep-tinh-trong-tap-hop-so-tu-nhien-toan-6-4339.html"
  "04-luy-thua-so-mu-tu-nhien|https://vuihoc.vn/tin/thcs-li-thuyet-luy-thua-voi-so-mu-tu-nhien-toan-6-4341.html"
  "05-thu-tu-thuc-hien-phep-tinh|https://vuihoc.vn/tin/thcs-thu-tu-thuc-hien-cac-phep-tinh-toan-6-4342.html"
  "06-quan-he-chia-het|https://vuihoc.vn/tin/thcs-li-thuyet-quan-he-chia-het-va-tnh-chat-chia-het-toan-6-4343.html"
  "07-dau-hieu-chia-het|https://vuihoc.vn/tin/thcs-dau-hieu-chia-het-2359-toan-6-4344.html"
  "08-so-nguyen-to|https://vuihoc.vn/tin/thcs-tong-hop-kien-thuc-so-nguyen-to-toan-6-4373.html"
  "09-uoc-chung-ucln|https://vuihoc.vn/tin/thcs-ly-thuyet-uoc-chung-va-uoc-chung-lon-nhat-toan-6-4379.html"
  "10-boi-chung-bcnn|https://vuihoc.vn/tin/thcs-ly-thuyet-boi-chung-va-boi-chung-nho-nhat-toan-6-4380.html"
  "11-tap-hop-so-nguyen|https://vuihoc.vn/tin/thcs-ly-thuyet-tap-hop-cac-so-nguyen-toan-6-4382.html"
  "12-cong-tru-so-nguyen|https://vuihoc.vn/tin/thcs-ly-thuyet-phep-cong-va-phep-tru-so-nguyen-toan-6-4383.html"
  "13-nhan-chia-so-nguyen|https://vuihoc.vn/tin/thcs-ly-thuyet-phep-nhan-va-phep-chia-so-nguyen-toan-6-4384.html"
  "14-hinh-tam-giac-vuong-luc-giac|https://vuihoc.vn/tin/thcs-hinh-tam-giac-deu-hinh-vuong-va-hinh-luc-giac-deu-toan-6-4385.html"
  "15-hinh-chu-nhat-thoi-binh-hanh|https://vuihoc.vn/tin/thcs-hinh-chu-nhat-hinh-thoi-hinh-binh-hanh-va-hinh-thang-can-lop-6-4386.html"
  "16-chu-vi-dien-tich-tu-giac|https://vuihoc.vn/tin/thcs-cach-tinh-chu-vi-va-dien-tich-cua-mot-so-hinh-chuong-trinh-toan-6-4407.html"
  "17-hinh-co-truc-doi-xung|https://vuihoc.vn/tin/thcs-hinh-co-truc-doi-xung-toan-6-chuong-trinh-moi-4408.html"
  "18-hinh-co-tam-doi-xung|https://vuihoc.vn/tin/thcs-hinh-co-tam-doi-xung-toan-6-chuong-trinh-moi-4410.html"
  "19-phan-so|https://vuihoc.vn/tin/thcs-phan-so-toan-6-chuong-trinh-moi-4422.html"
  "20-cong-tru-phan-so|https://vuihoc.vn/tin/thcs-phep-cong-va-phep-tru-phan-so-toan-6-4423.html"
  "21-nhan-chia-phan-so|https://vuihoc.vn/tin/thcs-phep-nhan-va-phep-chia-phan-so-toan-6-4441.html"
  "22-bai-toan-phan-so|https://vuihoc.vn/tin/thcs-mot-so-bai-toan-ve-phan-so-toan-6-va-huong-dan-giai-chi-tiet-4442.html"
  "23-so-thap-phan|https://vuihoc.vn/tin/thcs-so-thap-phan-la-gi-giai-bai-tap-so-thap-phan-toan-6-4443.html"
  "24-phep-tinh-so-thap-phan|https://vuihoc.vn/tin/thcs-cac-phep-tinh-voi-so-thap-phan-toan-6-chuong-trinh-moi-4444.html"
  "25-uoc-luong-lam-tron|https://vuihoc.vn/tin/thcs-cach-uoc-luong-va-lam-tron-so-thap-phan-toan-6-chuong-trinh-moi-4445.html"
  "26-ti-so-phan-tram|https://vuihoc.vn/tin/thcs-mot-so-bai-toan-ve-ti-so-va-ti-so-phan-tram-toan-6-4446.html"
  "27-diem-duong-thang|https://vuihoc.vn/tin/ly-thuyet-diem-va-duong-thang-toan-6-chuong-trinh-moi-4472.html"
  "28-doan-thang-do-dai|https://vuihoc.vn/tin/ly-thuyet-doan-thang-va-do-dai-doan-thang-toan-6-4473.html"
  "29-goc-so-do-goc|https://vuihoc.vn/tin/thcs-ly-thuyet-goc-va-so-do-goc-toan-6-4479.html"
  "30-thong-ke-xac-suat|https://vuihoc.vn/tin/thcs-ly-thuyet-thong-ke-va-xac-suat-toan-6-4480.html"
)

SUCCESS=0
FAILED=0

for ENTRY in "${ENTRIES[@]}"; do
  NAME="${ENTRY%%|*}"
  URL="${ENTRY##*|}"
  OUTFILE="pages/${NAME}.html"
  printf "Downloading %-40s " "${NAME}..."
  HTTP_CODE=$(curl -s -o "$OUTFILE" -w "%{http_code}" \
    -A "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36" \
    -H "Accept: text/html,application/xhtml+xml" \
    -H "Accept-Language: vi-VN,vi;q=0.9" \
    --max-time 30 \
    "$URL")
  if [ "$HTTP_CODE" = "200" ]; then
    SIZE=$(wc -c < "$OUTFILE")
    echo "OK (${SIZE} bytes)"
    SUCCESS=$((SUCCESS + 1))
  else
    echo "FAILED (HTTP ${HTTP_CODE})"
    FAILED=$((FAILED + 1))
  fi
  sleep 0.5
done

echo ""
echo "Done: ${SUCCESS} succeeded, ${FAILED} failed"
echo "Files saved in: $(pwd)/pages/"
