package com.ysj.travel.stt;

import org.springframework.web.multipart.MultipartFile;

public class SpeechToTextDTO {
	private MultipartFile media; // 단일 업로드용

	public MultipartFile getMedia() {
		return media;
	}

	public void setMedia(MultipartFile media) {
		this.media = media;
	}

}
