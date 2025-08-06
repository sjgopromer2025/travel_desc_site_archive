<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="../common/header.jsp" %>
<style>
	.post-media img {
	    max-width: 600px;
	    height: auto;
	    margin-bottom: 1rem;
	    border-radius: 5px;
	    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
	}
	.post-media video {
	    max-width: 600px;
	    height: auto;
	    border-radius: 5px;
	    margin-bottom: 1rem;
	    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
	}
	
	.comment-container {
	    display: flex;
	    flex-direction: column;
	    align-items: center;
	    padding: 2rem;
	    gap: 2rem;
	    background-color: #f4f4f4;
	}

	.comment-box {
	    background-color: #fff;
	    padding: 2rem;
	    border-radius: 8px;
	    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
	    width: 100%;
	    max-width: 900px;
	}
</style>
<main class="post-detail-container">
    <div class="post-detail-box">

        <h2>${post.title}</h2>

        <div class="post-meta">
            <p><strong>작성자:</strong> ${post.userId}</p>
            <p><strong>작성일:</strong> ${post.createdAt}</p>
            <p><strong>여행일자:</strong> ${post.travelDate}</p>
        </div>

        <div class="post-content">
            <p>${post.content}</p>
        </div>

        <hr/>

        <h3>여행 사진/영상</h3>

        <c:if test="${not empty mediaList}">
            <div class="post-media">
                <c:forEach var="media" items="${mediaList}">
                    <c:choose>
                        <c:when test="${media.mediaType == 'video'}">
                            <video controls>
                                <source src="/uploads/postMedia/${media.mediaPath}" type="video/mp4">
                                브라우저가 video 태그를 지원하지 않습니다.
                            </video>
                        </c:when>
                        <c:when test="${media.mediaType == 'image'}">
							<img src="/uploads/postMedia/${media.mediaPath}" alt="썸네일" />
                        </c:when>
                        <c:otherwise>
                            <p>알 수 없는 미디어 형식입니다.</p>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty mediaList}">
            <p class="empty-message">등록된 미디어가 없습니다.</p>
        </c:if>

        <br/>
        <a href="/post/list">← 목록으로 돌아가기</a>

    </div>
	

</main>
<section class="comment-container">
  <div class="comment-box">
    <h3>댓글 작성</h3>
    <!-- form 태그 제거 -->
    <input type="hidden" id="postIdx" value="${post.idx}" />

    <div class="form-group">
      <label for="commentUser">작성자</label>
      <input type="text" id="commentUser" placeholder="작성자 이름" required />
    </div>

    <div class="form-group">
      <label for="commentContent">내용</label>
      <textarea id="commentContent" rows="4" placeholder="댓글을 입력하세요" required></textarea>
    </div>

    <button type="button" id="submitCommentBtn" class="submit-btn">댓글 등록</button>
  </div>

  <div class="comment-box">
    <h3>댓글 목록</h3>
    <ul class="custom-list" id="commentList">
      <!-- 댓글 목록 -->
    </ul>
  </div>
</section>

<!--<section class="comment-container">-->
<!--    <div class="comment-box">-->
<!--        <h3>댓글 작성</h3>-->
<!--        <form action="/comment/save" method="post">-->
<!--            <input type="hidden" name="postIdx" value="${post.idx}" />-->

<!--            <div class="form-group">-->
<!--                <label for="commentUser">작성자</label>-->
<!--                <input type="text" id="commentUser" name="userId" placeholder="작성자 이름" required />-->
<!--            </div>-->

<!--            <div class="form-group">-->
<!--                <label for="commentContent">내용</label>-->
<!--                <textarea id="commentContent" name="content" rows="4" placeholder="댓글을 입력하세요" required></textarea>-->
<!--            </div>-->

<!--            <button type="submit" class="submit-btn">댓글 등록</button>-->
<!--        </form>-->
<!--    </div>-->

<!--    <div class="comment-box">-->
<!--        <h3>댓글 목록</h3>-->
<!--        <ul class="custom-list">-->
<!--             ✅ 더미 댓글 하나 출력 -->
<!--            <li>-->
<!--                <strong>testUser</strong> (2025-07-06)<br/>-->
<!--                여행 사진이 진짜 멋져요! 꼭 가보고 싶네요 😍-->
<!--            </li>-->
<!--        </ul>-->
<!--    </div>-->
<!--</section>-->

<!-- 댓글 작성 및 목록 영역 -->
<!--<section class="comment-box">-->
<!--    <div class="post-detail-box">-->

<!--        <h3>댓글 작성</h3>-->
<!--        <form action="/comment/save" method="post">-->
<!--            <input type="hidden" name="postIdx" value="${post.idx}" />-->

<!--            <div class="form-group">-->
<!--                <label for="commentUser">작성자</label>-->
<!--                <input type="text" id="commentUser" name="userId" placeholder="작성자 이름" required />-->
<!--            </div>-->

<!--            <div class="form-group">-->
<!--                <label for="commentContent">내용</label>-->
<!--                <textarea id="commentContent" name="content" rows="4" placeholder="댓글을 입력하세요" required></textarea>-->
<!--            </div>-->

<!--            <button type="submit" class="submit-btn">댓글 등록</button>-->
<!--        </form>-->

<!--        <hr/>-->

<!--        <h3>댓글 목록</h3>-->
<!--        <c:if test="${not empty commentList}">-->
<!--            <ul class="custom-list">-->
<!--                <c:forEach var="comment" items="${commentList}">-->
<!--                    <li>-->
<!--                        <strong>${comment.userId}</strong> (${comment.createdAt})<br/>-->
<!--                        ${comment.content}-->
<!--                    </li>-->
<!--                </c:forEach>-->
<!--            </ul>-->
<!--        </c:if>-->
<!--        <c:if test="${empty commentList}">-->
<!--            <p class="empty-message">등록된 댓글이 없습니다.</p>-->
<!--        </c:if>-->

<!--    </div>-->
<!--</section>-->
<%@ include file="../common/footer.jsp" %>
