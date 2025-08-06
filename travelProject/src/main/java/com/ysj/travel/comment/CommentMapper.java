package com.ysj.travel.comment;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface CommentMapper {
	int createComment(CommentDto dto);

	List<CommentDto> findAllByPostIdx(int postIdx);

	CommentDto findByIdx(int idx);
}
