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
      <input type="text" id="userName" placeholder="작성자 이름" required />
    </div>

    <div class="form-group">
      <label for="commentContent">내용</label>
      <textarea id="content" rows="4" placeholder="댓글을 입력하세요" required></textarea>
    </div>

    <button type="button" id="submitCommentBtn" class="submit-btn">댓글 등록</button>
  </div>

  <div class="comment-box">
      <h3>댓글 목록</h3>
      <ul class="custom-list">
          <c:choose>
              <c:when test="${empty commentList}">
                  <li id="noneComment">작성된 댓글이 없습니다.</li>
              </c:when>
              <c:otherwise>
                  <c:forEach var="comment" items="${commentList}">
                      <li>
                          <strong>${comment.userName}</strong> (${comment.createdAt})<br/>
                          ${comment.content}
                      </li>
                  </c:forEach>
              </c:otherwise>
          </c:choose>
      </ul>
  </div>

</section>

<script>
  $("#submitCommentBtn").click(function () {
    const postIdx = $("#postIdx").val();
    const userName = $("#userName").val().trim();
    const content = $("#content").val().trim();

    if (!userName || !content) {
      alert("작성자와 내용을 모두 입력해주세요.");
      return;
    }

    const data = {
      postIdx: postIdx,
      userName: userName,
      content: content,
    };

    $.ajax({
      url: "/comment/write",
      type: "POST",
      contentType: "application/json",
      data: JSON.stringify(data),
      success: function (res) {
        if (res.status === "success") {
          alert("댓글이 등록되었습니다.");
          // 원하는 경우, 댓글 목록 새로고침 또는 직접 DOM에 추가
<!--          location.reload();-->
			$("#noneComment").remove();
			
			const comment = res.data;
			console.log(comment);
			const html =
			  "<li>" +
			    "<strong>" + comment.userName + "</strong> (" + comment.createdAt + ")<br/>" +
			    comment.content +
			  "</li>";
			
			//댓글 HTML 추가 (서버 응답의 res.data 사용)
			$(".custom-list").prepend(html);
			
			// 입력창 초기화
			$("#userName").val("");
			$("#content").val("");
        } else {
          alert("댓글 등록 실패: " + res);
        }
      },
      error: function (xhr) {
        alert("에러 발생: " + xhr.responseText);
      },
    });
  });
</script>

<%@ include file="../common/footer.jsp" %>
