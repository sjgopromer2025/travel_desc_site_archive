package com.ysj.travel.post.dto;

import java.sql.Date;
import java.sql.Timestamp;
import java.util.List;

import org.springframework.web.multipart.MultipartFile;

// 게시글 데이터 전송 객체 (Data Transfer Object)
public class PostDto {
	private int idx; // 게시글 ID
	private int userIdx; // 작성자 ID
	private String title; // 제목
	private String content; // 내용
	private String country; // 여행 국가
	private Date travelDate; // 여행 날짜
	private Timestamp createdAt; // 작성일
	private Timestamp updatedAt; // 수정일

	// 업로드용 필드
	// private MultipartFile media; // 단일 업로드용
	private List<MultipartFile> mediaFiles; // 다중 업로드용
	// 대표 이미지용 (리스트용)
	private String thumbnail;
	// 사용자 아이디
	private String userId;

	// 기본 생성자
	public PostDto() {
	}

	// --- Getter 및 Setter 메서드 ---

	public int getIdx() {
		return idx;
	}

	public void setIdx(int idx) {
		this.idx = idx;
	}

	public int getUserIdx() {
		return userIdx;
	}

	public void setUserIdx(int userIdx) {
		this.userIdx = userIdx;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public String getCountry() {
		return country;
	}

	public void setCountry(String country) {
		this.country = country;
	}

	public Date getTravelDate() {
		return travelDate;
	}

	public void setTravelDate(Date travelDate) {
		this.travelDate = travelDate;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public Timestamp getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(Timestamp updatedAt) {
		this.updatedAt = updatedAt;
	}

//	public MultipartFile getMedia() {
//		return media;
//	}
//
//	public void setMedia(MultipartFile media) {
//		this.media = media;
//	}

	public List<MultipartFile> getMediaFiles() {
		return mediaFiles;
	}

	public void setMediaFiles(List<MultipartFile> mediaFiles) {
		this.mediaFiles = mediaFiles;
	}

	public String getThumbnail() {
		return thumbnail;
	}

	public void setThumbnail(String thumbnail) {
		this.thumbnail = thumbnail;
	}

	public String getUserId() {
		return userId;
	}

	public void setUserId(String userId) {
		this.userId = userId;
	}

	@Override
	public String toString() {
		return "PostDto{" + "idx=" + idx + ", userId=" + userIdx + ", title='" + title + '\'' + ", content='" + content
				+ '\'' + ", country='" + country + '\'' + ", travelDate=" + travelDate + ", createdAt=" + createdAt
				+ ", updatedAt=" + updatedAt
//				+ ", media=" + (media != null ? media.getOriginalFilename() : "null")
				+ ", mediaFiles="
				+ (mediaFiles != null ? mediaFiles.stream().map(MultipartFile::getOriginalFilename).toList() : "null")
				+ ", thumbnail=" + thumbnail + ", userId=" + userId + '}';
	}

}
