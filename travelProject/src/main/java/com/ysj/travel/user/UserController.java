package com.ysj.travel.user;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.ysj.travel.common.CommonResponse;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {
	private final UserService userService;

	public UserController(UserService userService) {
		this.userService = userService;
	}

	// 회원 가입 페이지
	@GetMapping("/register")
	public String registerForm(Model model) {
		model.addAttribute("user", new UserDto());
		return "user/register";
	}

	// 회원가입 처리
	@PostMapping("/register")
	public String createUser(@ModelAttribute UserDto userDto) {

		System.out.println(userDto.toString());
		userService.createUser(userDto);
		return "redirect:/";
	}

	// 로그인 페이지
	@GetMapping("/login")
	public String loginForm() {
		return "user/login";
	}

	// 로그인 처리
	@PostMapping("/login")
	public String login(@ModelAttribute UserDto userDto, HttpSession session, Model model) {
		UserDto loginUser = userService.loginUser(userDto);

		if (loginUser != null) {
			// 로그인 성공 → 세션 저장
			session.setAttribute("loginUser", loginUser);
			return "redirect:/"; // 로그인 성공 시 홈 또는 원하는 경로로 이동
		} else {
			// 로그인 실패 → 에러 메시지와 함께 로그인 페이지로
			model.addAttribute("error", "아이디 또는 비밀번호가 올바르지 않습니다.");
			return "user/login";
		}
	}

	// 로그아웃 처리
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}

	// 아이디 중복체크
	@GetMapping("/check")
	@ResponseBody
	public CommonResponse<Boolean> checkUsername(@RequestParam String userId) {
		System.out.println(userId);
		boolean exists = userService.checkByUserId(userId);
		return CommonResponse.success(exists);
	}

}
