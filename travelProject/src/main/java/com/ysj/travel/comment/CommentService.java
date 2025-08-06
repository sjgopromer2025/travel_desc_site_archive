package com.ysj.travel.comment;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ysj.travel.common.CommonResponse;

@Service
public class CommentService {

	private final CommentMapper commentMapper;

	@Autowired
	public CommentService(CommentMapper commentMapper) {
		this.commentMapper = commentMapper;
	}

	// 댓글 입력 결과 응답
	public CommonResponse<CommentDto> createComment(CommentDto commentDto) {
		int insertResult = commentMapper.createComment(commentDto);
		if (insertResult > 0) {
			System.out.println(commentDto.getIdx());
			CommentDto insertComment = commentMapper.findByIdx(commentDto.getIdx());
			return CommonResponse.success(insertComment);
		} else {
			return CommonResponse.fail();
		}
	}

	// 게시글에 달린 댓글 리스트 반환 메서드
	public List<CommentDto> findAllByPostIdx(int postIdx) {
		return commentMapper.findAllByPostIdx(postIdx);
	}

}
