<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>여행 커뮤니티</title>
    <link rel="stylesheet" href="/resources/css/style.css">
    <script src="/resources/js/jquery-3.7.1.min.js"></script>
</head>
<!-- 로그인 상태를 JavaScript에 전달 -->
<body data-login="${sessionScope.loginUser != null}">
    <header>
        <nav>
            <div class="logo">여행 커뮤니티</div>
            <ul>
                <li><a href="/">홈</a></li>
                <li><a href="/post/list">여행글</a></li>
                <li><a href="/about">소개</a></li>
                <li><a href="/plan">향후 개발 계획</a></li>
				<li>
			      <button class="write-post-btn">글쓰기</button>
			  	</li>
            </ul>

			<div class="auth-buttons">
			    <c:choose>
			        <c:when test="${not empty sessionScope.loginUser}">
			            <button class="logout-btn">로그아웃</button>
			        </c:when>
			        <c:otherwise>
			            <button class="login-btn">로그인</button>
			            <button class="signup-btn">회원가입</button>
			        </c:otherwise>
			    </c:choose>
			</div>
        </nav>
    </header>
    <main>