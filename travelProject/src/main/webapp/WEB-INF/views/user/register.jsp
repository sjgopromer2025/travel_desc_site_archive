<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<!-- 사용자 정의 CSS -->
<link rel="stylesheet" href="/resources/css/style.css" />

<div class="auth-container">
    <div class="auth-box">
        <h2>회원가입</h2>
        <form method="post" action="/user/register">
            <div class="form-group">
                <label for="userId">아이디</label>
                <input type="text" id="userId" name="userId" />
				<br>
                <small id="userId-msg" style="display: none; font-size: 0.85rem;"></small>
            </div>
            <div class="form-group">
                <label for="password">비밀번호</label>
                <input type="password" id="userPw" name="userPw" />
            </div>
            <button type="submit" class="submit-btn">가입하기</button>
        </form>
        <p>이미 계정이 있으신가요? <a href="/user/login">로그인</a></p>
    </div>
</div>

<script>
	$(function() {
	    let userIdValid = false;
		$('form').on('submit', function (e) {
		    e.preventDefault(); // 기본 제출 막음
	
		    const userId = $('#userId').val();
		    const msg = $('#userId-msg');
	
		    $.ajax({
		        url: '/user/check',
		        method: 'GET',
		        data: { userId: userId },
		        success: function (res) {
					console.log(res);
		            if (res.status === 'success') {
		                if (res.data === true) {
		                    msg.text("이미 사용 중인 아이디입니다.")
		                        .css("color", "red")
		                        .show();
		                } else {
		                    msg.text("사용 가능한 아이디입니다.")
		                        .css("color", "green")
		                        .show();
	
		                    // 중복이 아니므로 수동으로 폼 제출
		                    e.target.submit();
		                }
		            } else {
		                msg.text("중복 확인에 실패했습니다.")
		                    .css("color", "red")
		                    .show();
		            }
		        },
		        error: function () {
		            msg.text("서버 오류로 중복 확인에 실패했습니다.")
		                .css("color", "red")
		                .show();
		        }
		    });
		});
	
	});
</script>

<%@ include file="../common/footer.jsp" %>
