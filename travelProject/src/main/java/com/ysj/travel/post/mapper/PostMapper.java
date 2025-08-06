package com.ysj.travel.post.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.ysj.travel.post.dto.PostDto;

@Mapper
public interface PostMapper {
	List<PostDto> findAll();

	List<PostDto> findPostByKeyWord(String keyWord);

	PostDto findPostByIdx(int idx);

	int createPost(PostDto dto);

}
