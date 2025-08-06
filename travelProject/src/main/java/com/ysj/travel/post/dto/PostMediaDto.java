package com.ysj.travel.post.dto;

public class PostMediaDto {
	private int idx; // 미디어 고유 ID
	private int postIdx; // 해당 미디어가 속한 게시글 ID
	private String mediaPath; // 미디어 파일 경로
	private String mediaType; // 미디어 타입 ('image', 'video')

	public int getIdx() {
		return idx;
	}

	public void setIdx(int idx) {
		this.idx = idx;
	}

	public int getPostIdx() {
		return postIdx;
	}

	public void setPostIdx(int postIdx) {
		this.postIdx = postIdx;
	}

	public String getMediaPath() {
		return mediaPath;
	}

	public void setMediaPath(String mediaPath) {
		this.mediaPath = mediaPath;
	}

	public String getMediaType() {
		return mediaType;
	}

	public void setMediaType(String mediaType) {
		this.mediaType = mediaType;
	}
}
