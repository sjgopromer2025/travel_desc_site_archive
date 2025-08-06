package com.ysj.travel.stt;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

@Controller
@RequestMapping("/stt")
public class SpeechToTextController {

	private final SpeechToTextService sttService; // 비즈니스 로직을 처리하는 서비스

	public SpeechToTextController(SpeechToTextService sttService) {
		this.sttService = sttService;
	}

	@GetMapping()
	public String sttTestPage() {
		return "stt/sttTest";
	}

	@PostMapping()
	public String createPost(@ModelAttribute SpeechToTextDTO sttDTO) {
//		sttService.voiceUpload(sttDTO);
//		sttService.voiceUpload2(sttDTO);
		return "stt/sttTest";
	}

	@PostMapping("/upload")
	public ResponseEntity<?> uploadAudio(@RequestParam("file") MultipartFile file) {
		try {
			System.out.println(file.getContentType());

			String result = callDeepgramApi(file); // Deepgram 호출 메서드
			return ResponseEntity.ok(result);
		} catch (Exception e) {
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("에러 발생: " + e.getMessage());
		}
	}

	private String callDeepgramApi(MultipartFile file) throws IOException, InterruptedException {
		String apiKey = "deepgram api 키 작성";

		HttpClient client = HttpClient.newHttpClient();
		HttpRequest request = HttpRequest.newBuilder()
				.uri(URI.create("https://api.deepgram.com/v1/listen?language=ko&model=nova-2"))
				.header("Authorization", "Token " + apiKey).header("Content-Type", file.getContentType())
				.POST(HttpRequest.BodyPublishers.ofByteArray(file.getBytes())).build();

		HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
		return response.body();
	}
}
