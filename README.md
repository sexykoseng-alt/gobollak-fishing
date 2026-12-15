# 고볼락의 AI 낚시 리서치

경남권(마산·진해·고성·가덕·거제·통영) 실시간 기상·물때·조황·채비 관제센터 &amp; 낚시 소통방.

- 사이트: <https://sexykoseng-alt.github.io/gobollak-fishing/>
- 관제 데이터: `data.json` (피클 앱의 고볼락 관제 데이터를 내려받아 커밋)
- 지도 이미지: `office-map.png` (관제센터 아이소메트릭 맵, 카톡 공유 미리보기 이미지로도 사용)
- 실시간 기상·풍속·기온: 브라우저에서 Open-Meteo API 직접 조회 (CORS 공개 API)
- 방문자가 쓴 글·댓글: 브라우저 `localStorage`에 저장 (서버 없음)

## 파일

| 파일 | 설명 |
| --- | --- |
| `index.html` | 대시보드 한 장 (6 Rooms 관제센터, 6대 권역, 타임라인, 1:1 AI 판독, 소통방, 도구함) |
| `data.json` | 권역·물때·조황·소통방 글 데이터. 갱신 시 이 파일만 바꿔 커밋하면 사이트에 바로 반영 |
| `office-map.png` | 관제센터 지도 이미지 |
| `scripts/update-data.sh` | 피클 앱에서 최신 데이터를 받아 `data.json` 갱신 후 커밋·푸시 |

## 배포

GitHub Pages (branch `main`, path `/`). `index.html`이 루트에 있으므로 빌드 없이 그대로 서비스됩니다.

```bash
git add . && git commit -m "update" && git push
```
