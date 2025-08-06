package com.ysj.travel.user;

import java.sql.Timestamp;

public class UserDto {
	private int idx; // 사용자 고유 ID
	private String userId; // 사용자 이름
	private String userPw; // 비밀번호
	private Timestamp createdAt; // 가입일

	public int getIdx() {
		return idx;
	}

	public void setIdx(int idx) {
		this.idx = idx;
	}

	public String getUserId() {
		return userId;
	}

	public void setUserId(String userId) {
		this.userId = userId;
	}

	public String getUserPw() {
		return userPw;
	}

	public void setUserPw(String userPw) {
		this.userPw = userPw;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	@Override
	public String toString() {
		return "UserDto{" + "idx=" + idx + ", userId='" + userId + '\'' + ", userPw='" + userPw + '\'' + ", createdAt="
				+ createdAt + '}';
	}

}
