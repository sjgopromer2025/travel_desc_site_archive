<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>STT 테스트</title>
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
  <h2>STT 테스트</h2>
  <input type="file" id="audioFile" accept="audio/*" />
  <button id="sendBtn">전사 요청</button>
  <pre id="result"></pre>

  <script>
    $('#sendBtn').on('click', function () {
      const formData = new FormData();
      const file = $('#audioFile')[0].files[0];

      if (!file) {
        alert('파일을 선택해주세요.');
        return;
      }

      formData.append("file", file);

      $.ajax({
        url: "/stt/upload",
        type: "POST",
        data: formData,
        processData: false,
        contentType: false,
        success: function (data) {
          $('#result').text(JSON.stringify(data, null, 2));
        },
        error: function (xhr) {
          $('#result').text("오류: " + xhr.responseText);
        }
      });
    });
  </script>
</body>
</html>
