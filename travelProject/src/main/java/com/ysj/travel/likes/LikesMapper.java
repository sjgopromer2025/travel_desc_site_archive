package com.ysj.travel.likes;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface LikesMapper {
	void insertLike(LikesDto dto);

	void deleteLike(LikesDto dto);

	int countLikes(int postId);
}
