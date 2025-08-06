package com.ysj.travel.post.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.ysj.travel.post.dto.PostMediaDto;

@Mapper
public interface PostMediaMapper {
	void createPostMedia(PostMediaDto dto);

	List<PostMediaDto> findMediaByPostIdx(int postId);
}
