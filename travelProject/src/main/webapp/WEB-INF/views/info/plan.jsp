<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>

<link rel="stylesheet" href="/resources/css/style.css" />

<div class="write-container">
    <div class="write-box">
        <h2>향후 개발 계획</h2>

        <p style="line-height: 1.8; font-size: 1.05rem;">
            본 프로젝트는 <strong>실제 서비스 목적이 아닌, 학습 및 포트폴리오</strong>를 위한 <strong>Spring Boot 기반 웹사이트 개발 연습</strong>입니다.<br/>
            따라서 전 기능 구현보다는 <strong>핵심 흐름 중심의 구조 설계</strong>에 초점을 두고 개발되었습니다.
        </p>

        <h3>🧩 현재 구현된 주요 기능</h3>
        <ul class="custom-list">
            <li>회원가입, 로그인, 로그아웃</li>
            <li>게시글 작성 (사진·동영상 업로드 포함)</li>
            <li>여행 후기 리스트 및 상세 조회</li>
            <li>썸네일 자동 생성 및 미디어 파일 관리</li>
            <li>세션 기반 사용자 인증 처리</li>
        </ul>

        <h3>📌 향후 고려 기능 및 개발 계획</h3>
        <table class="custom-table">
            <thead>
                <tr>
                    <th>기능 영역</th>
                    <th>계획 또는 생략 이유</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>게시글 검색/필터</td>
                    <td>DB 조건 처리 연습 시 추가 고려</td>
                </tr>
                <tr>
                    <td>카테고리/태그</td>
                    <td>DB 정규화 구조 확장 시 적용 가능</td>
                </tr>
                <tr>
                    <td>댓글 및 좋아요</td>
                    <td>UI/DB 관계 연습 필요 시 선택 구현</td>
                </tr>
                <tr>
                    <td>게시글 수정/삭제</td>
                    <td>인증/권한 기능 연동 후 확장 가능</td>
                </tr>
                <tr>
                    <td>REST API 연동</td>
                    <td>프론트엔드 분리 또는 모바일 연동 시 고려</td>
                </tr>
                <tr>
                    <td>AI 기반 콘텐츠 생성</td>
                    <td>
                        GPT, Gemini를 통한 스토리 자동화 및<br/>
                        Speech-to-Text를 활용한 음성 후기 텍스트화,<br/>
                        <strong>Veo를 활용한 영상 생성 기능</strong>까지 확장 계획<br/>
                        (사진 + 스토리 → 자동 영상 콘텐츠)
                    </td>
                </tr>
            </tbody>
        </table>

        <p style="margin-top: 2rem; font-size: 1.05rem; line-height: 1.7;">
            이 프로젝트는 전반적인 웹 아키텍처 흐름과 <strong>Spring Boot + JSP + MyBatis + 세션 인증</strong>에 대한 감각을 키우기 위한 목적이며,<br/>
            이후 필요 시 기능별로 선택적 확장이 가능하도록 설계되었습니다.
        </p>

        <div style="text-align: center; margin-top: 2rem;">
            <a href="/" class="write-post-btn">홈으로 돌아가기</a>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
