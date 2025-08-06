<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>
<main class="write-container">
    <div class="write-box">
        <h2>새 여행 후기 작성</h2>
        <form action="/post/write" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label for="title">제목</label>
                <input type="text" id="title" name="title" placeholder="게시글 제목을 입력하세요" required>
            </div>
            <div class="form-group">
                <label for="country">여행 국가</label>
                <input type="text" id="country" name="country" placeholder="예: Paris, Tokyo" required>
            </div>
            <div class="form-group">
                <label for="date">여행 일자</label>
                <input type="date" id="travelDate" name="travelDate" required>
            </div>
            <div class="form-group">
                <label for="content">내용</label>
                <textarea id="content" name="content" rows="10" placeholder="여행 경험을 자세히 작성해주세요." required></textarea>
            </div>
            <div class="form-group">
                <label for="media">사진 또는 동영상</label>
				<input type="file" id="media" name="mediaFiles" accept="image/*,video/*" multiple>
<!--                <input type="file" id="media" name="media" accept="image/*,video/*" multiple>-->
            </div>
            <button type="submit" class="submit-btn">작성 완료</button>
        </form>
    </div>
</main>
<%@ include file="../common/footer.jsp" %>