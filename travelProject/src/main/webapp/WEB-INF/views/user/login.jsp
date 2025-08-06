<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<!-- 사용자 정의 CSS -->
<link rel="stylesheet" href="/resources/css/style.css" />

<div class="auth-container">
    <div class="auth-box">
        <h2>로그인</h2>
        <form method="post" action="/user/login">
            <div class="form-group">
                <label for="userId">아이디</label>
                <input type="text" id="userId" name="userId" />
            </div>
            <div class="form-group">
                <label for="userPw">비밀번호</label>
                <input type="password" id="userPw" name="userPw" />
            </div>
            <button type="submit" class="submit-btn">로그인</button>
        </form>
        <c:if test="${not empty error}">
            <p style="color:red;">${error}</p>
        </c:if>
        <p>계정이 없으신가요? <a href="/user/register">회원가입</a></p>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
