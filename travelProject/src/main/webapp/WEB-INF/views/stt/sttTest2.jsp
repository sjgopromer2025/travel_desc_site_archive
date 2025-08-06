<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>
<main class="write-container">
    <div class="write-box">
        <h2>Speech to Text</h2>
        <form action="/stt" method="post" enctype="multipart/form-data">
           
            <div class="form-group">
                <label for="media">사진 또는 동영상</label>
<!--				<input type="file" id="media" name="mediaFiles" accept="image/*,video/*,audio/*" multiple>-->

                <input type="file" id="media" name="media" accept="image/*,video/*,audio/*" multiple>
            </div>
            <button type="submit" class="submit-btn">작성 완료</button>
        </form>
    </div>
</main>
<%@ include file="../common/footer.jsp" %>