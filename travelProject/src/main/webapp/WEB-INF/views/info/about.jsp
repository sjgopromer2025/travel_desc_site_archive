<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>

<link rel="stylesheet" href="/resources/css/style.css" />

<div class="write-container">
    <div class="write-box">
        <h2>여행 커뮤니티 소개</h2>
        <p style="text-align: center; font-size: 1.1rem; line-height: 1.8; margin-bottom: 2rem;">
            <strong>여행 커뮤니티</strong>는 전 세계의 여행자들이 <strong>자신의 여행 사진</strong>이나 
            <strong>동영상</strong>을 공유하고,<br />
            직접 겪은 <strong>여행 스토리</strong>를 자유롭게 나눌 수 있는 공간입니다.
        </p>

        <p style="text-align: center; font-size: 1.05rem; color: #555;">
            혼자 다녀온 여행도, 친구와의 추억도, 가족과의 행복한 순간도<br />
            누구나 쉽게 등록하고 다른 사람들과 공감할 수 있습니다.
        </p>

        <p style="text-align: center; font-style: italic; margin: 2.5rem 0; font-size: 1.15rem; color: #666;">
            여행은 기록될 때, 추억이 됩니다 ✈
        </p>

        <div style="text-align: center; margin-top: 2rem;">
            <a href="/post/list" class="write-post-btn" style="margin-right: 1rem;">여행 후기 보러가기</a>
            <a href="/user/register" class="signup-btn">회원가입하기</a>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
