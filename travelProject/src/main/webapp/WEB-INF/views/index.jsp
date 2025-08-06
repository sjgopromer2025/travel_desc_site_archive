<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="common/header.jsp" %>
        <section class="hero">
            <h1>당신의 다음 여행지를 찾아보세요</h1>
            <p>다른 여행자들의 생생한 경험을 확인하고 당신의 다음 여행을 계획해보세요.</p>
            
			<form method="get" action="<c:url value='/post/search/list'/>">
				<div class="search-bar">
	                <input type="text" name="keyWord" placeholder="여행 후기를 검색해보세요...">
	                <button type="submit">검색</button>
	            </div>
			</form>
        </section>

        <section class="destinations" style="height:350px;">
            <h2>인기 여행 후기</h2>
            <div class="grid">
                <!-- 여행 후기 목록 출력 영역 -->
            </div>
        </section>
<%@ include file="common/footer.jsp" %>