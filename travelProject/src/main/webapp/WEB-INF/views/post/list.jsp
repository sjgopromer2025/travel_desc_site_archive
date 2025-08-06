<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<link rel="stylesheet" href="/resources/css/style.css" />

<div class="destinations">
    <h2 class="page-title">여행 후기 목록</h2>

    <c:choose>
        <c:when test="${empty posts}">
            <p class="empty-message">아직 작성된 여행 후기가 없습니다.</p>
        </c:when>
        <c:otherwise>
            <div class="grid">
                <c:forEach var="post" items="${posts}">
                    <div class="card">
                        <div class="card-img">
                            <a href="/post/detail?idx=${post.idx}">
							    <img src="/uploads/postMedia/thumb_${post.thumbnail}" alt="썸네일" />
							</a>
                        </div>
                        <h3>
                            <a href="/post/detail?idx=${post.idx}" class="text-decoration-none">
                                <c:out value="${post.title}" />
                            </a>
                        </h3>
                        <p><c:out value="${post.country}" /></p>
                        <p class="date">${post.travelDate}</p>
                        <p class="author">작성자 ID: ${post.userId}</p>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<%@ include file="../common/footer.jsp" %>
