<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8" />
  <title>Deepgram 음성 인식 테스트</title>
</head>
<body>
  <h2>Deepgram STT (음성 → 텍스트)</h2>
  <input type="file" id="audioFile" accept="audio/*" />
  <button onclick="transcribe()">전사 시작</button>
  <pre id="output"></pre>

  <script>
    async function transcribe() {
      const apiKey = '07f5a1d39eeb761f23eeb7b7eef6f728f3082e77'; // 여기에 실제 API 키 입력
      const fileInput = document.getElementById('audioFile');
      const file = fileInput.files[0];

      if (!file) {
        alert('오디오 파일을 선택해주세요.');
        return;
      }

      try {
        const response = await fetch('https://api.deepgram.com/v1/listen?language=ko&model=nova-2', {
          method: 'POST',
          headers: {
            'Authorization': `Token ${apiKey}`,
            'Content-Type': file.type
          },
          body: file
        });

        const result = await response.json();
        document.getElementById('output').textContent = JSON.stringify(result, null, 2);
      } catch (error) {
        document.getElementById('output').textContent = '에러 발생: ' + error.message;
        console.error(error);
      }
    }
  </script>
</body>
</html>
