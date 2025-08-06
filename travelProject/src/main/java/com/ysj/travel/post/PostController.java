package com.ysj.travel.post;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ysj.travel.comment.CommentDto;
import com.ysj.travel.comment.CommentService;
import com.ysj.travel.post.dto.PostDto;
import com.ysj.travel.post.dto.PostMediaDto;
import com.ysj.travel.user.UserDto;

import jakarta.servlet.http.HttpSession;

// 게시글 관련 HTTP 요청을 처리하는 컨트롤러
@Controller
@RequestMapping("/post") // "/post" 경로로 들어오는 요청을 처리
public class PostController {

	private final PostService postService; // 비즈니스 로직을 처리하는 서비스
	private final CommentService commentService;

	@Autowired
	public PostController(PostService postService, CommentService commentService) {
		this.postService = postService;
		this.commentService = commentService;
	}

	// 글 작성 페이지를 보여주는 메서드
	@GetMapping("/write")
	public String writeForm() {
		return "post/write"; // "post/write.jsp" 또는 "post/write.html"을 뷰로 반환
	}

	@PostMapping("/write")
	public String createPost(@ModelAttribute PostDto postDto, HttpSession session) {

		// 세션에서 로그인된 사용자 정보 가져오기
		UserDto loginUser = (UserDto) session.getAttribute("loginUser");
		if (loginUser == null) {
			return "redirect:/user/login"; // 로그인 안 돼 있으면 로그인 페이지로
		}

		// 게시글 DTO에 작성자 ID 설정
		postDto.setUserIdx(loginUser.getIdx());

		// 서비스 호출
		postService.createPost(postDto);

//		return "post/write";
		return "redirect:/post/list";
	}

	// 게시글 목록을 보여주는 메서드
	@GetMapping("/list")
	public String list(Model model) {

		model.addAttribute("posts", postService.findAll()); // 모든 게시글을 모델에 추가
		return "post/list"; // "post/list.jsp"를 뷰로 반환
	}

	@GetMapping("/detail")
	public String showPostDetail(@RequestParam("idx") int idx, Model model) {
		PostDto postDto = postService.findPostByIdx(idx); // 게시글 정보
		List<PostMediaDto> mediaList = postService.findMediaByPostIdx(idx); // 이미지/영상
		List<CommentDto> commentList = commentService.findAllByPostIdx(idx);
		model.addAttribute("post", postDto);
		model.addAttribute("mediaList", mediaList);
		model.addAttribute("commentList", commentList);

		return "post/detail"; // detail.jsp
	}

	// 게시글 목록을 보여주는 메서드
	@GetMapping("/search/list")
	public String searchList(String keyWord, Model model) {
		System.out.println(keyWord);

		model.addAttribute("posts", postService.findSearchList(keyWord)); // 모든 게시글을 모델에 추가
		return "post/searchList"; // "post/list.jsp"를 뷰로 반환
	}

}
