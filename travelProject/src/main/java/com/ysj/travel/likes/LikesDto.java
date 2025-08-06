package com.ysj.travel.likes;

public class LikesDto {
    private int userId; // '좋아요'를 누른 사용자 ID
    private int postId; // '좋아요'를 받은 게시글 ID

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getPostId() {
        return postId;
    }

    public void setPostId(int postId) {
        this.postId = postId;
    }
}
