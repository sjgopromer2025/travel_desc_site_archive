<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<!-- 사용자 정의 CSS -->
<link rel="stylesheet" href="/resources/css/style.css" />

<div class="post-detail-container">
    <div class="post-detail-box">
        <!-- 제목 -->
        <h2>제주도 힐링 여행</h2>

        <!-- 작성 정보 -->
        <div class="post-meta">
            작성자 ID: 1 | 여행 국가: 대한민국 | 여행 날짜: 2024-05-12
        </div>

        <!-- 미디어 영역 -->
        <div class="post-media">
            <!-- 이미지 미디어 -->
            <img src="/resources/uploads/sample1.jpg" alt="여행 이미지 1" />

            <!-- 동영상 미디어 -->
            <video controls>
                <source src="/resources/uploads/sample1.mp4" type="video/mp4" />
                브라우저에서 비디오를 지원하지 않습니다.
            </video>

            <!-- 이미지 2개 이상도 가능 -->
            <img src="/resources/uploads/sample2.jpg" alt="여행 이미지 2" />
        </div>

        <!-- 내용 -->
        <div class="post-content">
            <p>
                이번 제주도 여행은 정말 힐링 그 자체였습니다.<br/>
                한라산 등반, 우도 자전거 여행, 흑돼지 맛집 탐방까지 완벽한 여행이었어요.
            </p>
        </div>

        <!-- 돌아가기 버튼 -->
        <div class="text-center" style="text-align: center; margin-top: 2rem;">
            <a class="write-post-btn" href="/post/list">목록으로 돌아가기</a>
        </div>
    </div>
</div>


<!-- 댓글 공간 -->
<section class="comment-box">
    <div class="post-detail-box">

        <h3>댓글 작성</h3>
        <form action="/comment/save" method="post">
            <input type="hidden" name="postIdx" value="${post.idx}" />

            <div class="form-group">
                <label for="commentUser">작성자</label>
                <input type="text" id="commentUser" name="userId" placeholder="작성자 이름" required />
            </div>

            <div class="form-group">
                <label for="commentContent">내용</label>
                <textarea id="commentContent" name="content" rows="4" placeholder="댓글을 입력하세요" required></textarea>
            </div>

            <button type="submit" class="submit-btn">댓글 등록</button>
        </form>

        <hr/>

        <h3>댓글 목록</h3>
        <ul class="custom-list">
            <!-- ✅ 더미 댓글 -->
            <li>
                <strong>tester01</strong> (2025-07-06)<br/>
                와 진짜 가보고 싶네요! 사진 너무 예뻐요 👍
            </li>
        </ul>

    </div>
</section>

<%@ include file="../common/footer.jsp" %>
