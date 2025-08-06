<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>

<!-- 사용자 정의 CSS -->
<link rel="stylesheet" href="/resources/css/style.css" />

<style>
/* 카드 이미지 고정 크기 설정 */
.card-img {
    width: 100%;
    height: 200px;
    object-fit: cover;
    background-color: #ddd;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #888;
    font-size: 1rem;
    font-style: italic;
}
</style>

<div class="destinations">
    <h2 style="text-align: center; margin-bottom: 2rem;">여행 후기 목록</h2>

    <div class="grid">
        <!-- 🔁 게시글 카드 반복 시작 -->

        <div class="card">
            <div class="card-img">
                <img src="/resources/uploads/sample1.jpg" alt="제주도 여행" style="width: 100%; height: 100%; object-fit: cover;">
            </div>
            <h3><a href="/post/detail?id=1">제주도 힐링 여행</a></h3>
            <p>대한민국</p>
            <p class="date">2024-05-12</p>
            <p class="author">작성자 ID: 1</p>
        </div>

        <div class="card">
            <div class="card-img">
                <img src="/resources/uploads/sample2.jpg" alt="파리 여행" style="width: 100%; height: 100%; object-fit: cover;">
            </div>
            <h3><a href="/post/detail?id=2">파리 야경 투어</a></h3>
            <p>프랑스</p>
            <p class="date">2024-03-18</p>
            <p class="author">작성자 ID: 2</p>
        </div>

        <div class="card">
            <div class="card-img">
                <!-- 이미지 없는 경우: 대체 영역 -->
                <span>이미지 없음</span>
            </div>
            <h3><a href="/post/detail?id=3">도쿄 먹방 투어</a></h3>
            <p>일본</p>
            <p class="date">2023-11-25</p>
            <p class="author">작성자 ID: 3</p>
        </div>

        <!-- 🔁 게시글 카드 반복 끝 -->
    </div>

    <div style="text-align: center; margin-top: 2rem;">
        <a href="/post/write" class="write-post-btn">글 작성하기</a>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
