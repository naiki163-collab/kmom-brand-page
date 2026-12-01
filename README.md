# 케이맘 브랜드 페이지

아이와 함께 가볼 만한 곳을 정리하는 케이맘(kmom_travel)의 개인 브랜드 페이지입니다.

## 구성
- `index.html`: 페이지 전체 (HTML, CSS, JS 포함, 빌드 과정 없음)
- `schema.sql`: 문의 저장 테이블과 보안 정책

## 문의 저장 설정 (Supabase)
1. Supabase에서 프로젝트를 만듭니다.
2. SQL Editor에서 `supabase/schema.sql` 내용을 실행합니다.
3. Project Settings > API에서 Project URL과 anon public key를 복사합니다.
4. `index.html` 아래쪽 script의 `SUPABASE_URL`, `SUPABASE_ANON_KEY` 값을 바꿉니다.

Supabase 값이 없으면 문의 버튼이 메일 앱을 열도록 자동으로 전환됩니다.

## 배포
- GitHub에 올린 뒤 Vercel에서 Import 하면 static 사이트로 바로 배포됩니다. 빌드 명령은 필요 없습니다.

## 연락처
- 이메일: kmomtravel@naver.com
- 인스타그램: https://www.instagram.com/kmom_travel
- 스레드: https://www.threads.net/@kmom_travel
- 블로그: https://m.blog.naver.com/kmomtravel
