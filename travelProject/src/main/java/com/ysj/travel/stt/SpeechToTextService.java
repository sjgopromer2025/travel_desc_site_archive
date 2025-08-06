package com.ysj.travel.stt;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

@Service
public class SpeechToTextService {
	private final RestTemplate restTemplate;
	private String uploadDir;

	public SpeechToTextService(@Value("${file.upload-dir}") String uploadDir, RestTemplate restTemplate) {
		this.uploadDir = uploadDir;
		this.restTemplate = restTemplate;
	}

	public void voiceUpload(SpeechToTextDTO sttDTO) {
		MultipartFile file = sttDTO.getMedia();

		// voice 폴더 생성
		Path mediaFolderPath = Paths.get(uploadDir + "voice");
		try {
			Files.createDirectories(mediaFolderPath); // 존재하지 않으면 자동 생성x
		} catch (Exception e) {
			e.printStackTrace();
			System.err.println("미디어 디렉토리 생성 실패");

		}

		try {
			String originalName = file.getOriginalFilename();
			String safeName = originalName.replaceAll("[^a-zA-Z0-9\\.\\-]", "_");
			String fileName = UUID.randomUUID() + "_" + safeName;
			System.out.println(file.getOriginalFilename());

			Path savePath = mediaFolderPath.resolve(fileName); // 안전한 경로 조합
			file.transferTo(savePath.toFile()); // 원본 파일 저장

		} catch (Exception e) {
			e.printStackTrace();
			System.err.println("음성 파일 저장 에러");
		}
	}

	public String voiceUpload2(File audioFile) {
		try {
			System.out.println(audioFile.getName());
			return "tlqkf";
//			String url = "https://api.openai.com/v1/audio/transcriptions";
//
//			HttpHeaders fileHeaders = new HttpHeaders();
//			fileHeaders.setContentType(MediaType.parseMediaType("audio/m4a"));
//			fileHeaders.setContentDispositionFormData("file", audioFile.getName());
//
//			HttpEntity<FileSystemResource> fileEntity = new HttpEntity<>(new FileSystemResource(audioFile),
//					fileHeaders);
//
//			MultiValueMap<String, Object> body = new LinkedMultiValueMap<>();
//			body.add("file", fileEntity);
//			body.add("model", "whisper-1");
//
//			HttpHeaders headers = new HttpHeaders();
//			headers.setContentType(MediaType.MULTIPART_FORM_DATA);
//
//			HttpEntity<MultiValueMap<String, Object>> requestEntity = new HttpEntity<>(body, headers);
//
//			ResponseEntity<Map> response = restTemplate.postForEntity(url, requestEntity, Map.class);
//			return (String) response.getBody().get("text");
		} catch (Exception e) {
			e.printStackTrace();
			return "STT 요청 실패";
		}
	}

}
