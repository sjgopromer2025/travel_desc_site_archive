# travel_desc_site

**Spring Boot 기반의 여행지 소개 웹사이트**

사용자는 여행지를 조회하고 게시판에 글을 작성할 수 있으며, 간단한 회원가입과 로그인 기능을 제공합니다. 향후에는 AI 기술(Large Language Model, Speech-to-Text, Veo 등)을 활용하여 사용자의 여행 스토리를 영상으로 변환하는 기능도 고려하고 있습니다.

---

## 주요 기능

- 회원가입 / 로그인 (Session 기반)
- 여행 후기 게시판 (글 작성, 목록, 상세 조회)
- JSP + JSTL 기반 템플릿
- MySQL + MyBatis 연동
- jQuery 기반 인터랙션

---

## 🛠 기술 스택

| 구분            | 기술                     |
| --------------- | ------------------------ |
| Language        | Java 21                  |
| Framework       | Spring Boot (WAR 패키징) |
| Template Engine | JSP, JSTL                |
| DB 연동         | MyBatis, MySQL           |
| Front-End       | jQuery, HTML/CSS         |
| Build Tool      | Maven                    |
| 배포 방식       | WAR + 외부 Tomcat        |

---

## ▶ 실행 방법

1. **포트 확인 및 설정**

   - 기본 포트는 `8081`입니다.
   - `application.properties`에 설정:

     ```
     server.port=8081
     ```

2. **DB 설정**

   - MySQL에서 `travel_db` 생성 후, `database/travel_schema.sql` 실행

3. **실행**

   - IDE(STS 또는 IntelliJ)에서 `main()` 실행
   - 또는 WAR 파일로 패키징 후 외부 Tomcat에 배포

4. **접속 URL**

   - 기본: `http://localhost:8081`

---

## 🌐 주요 URL

| URL               | 설명             | JSP 화면            |
| ----------------- | ---------------- | ------------------- |
| `/posts`          | 게시글 목록      | `post/list.jsp`     |
| `/posts/{id}`     | 게시글 상세 보기 | `post/detail.jsp`   |
| `/posts/new`      | 게시글 작성 폼   | `post/form.jsp`     |
| `/users/login`    | 로그인           | `user/login.jsp`    |
| `/users/register` | 회원가입         | `user/register.jsp` |

---

## 📌 향후 개발 계획

- 댓글 기능, 좋아요, 태그 추가
- 검색 및 정렬 기능
- AI 기능 연동:

  - GPT / Gemini 기반 요약 및 스토리 생성
  - 음성 입력 (Speech-to-Text)으로 여행기 작성
  - Veo 기반 자동 영상 생성 기능 (스토리 기반 영상)

---

## 💬 참고사항

- JSP 경로는 `/WEB-INF/views/` 하위에 위치하며, 직접 접근이 불가능하고 Controller를 통해 렌더링됩니다.
- 정적 리소스(jQuery, CSS)는 `/src/main/webapp/resources` 경로에 위치하며
- WAR 패키징을 통해 외부 Tomcat에서 배포 가능하도록 설정되었습니다.
