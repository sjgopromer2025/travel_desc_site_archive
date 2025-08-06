package com.ysj.travel;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {
	@GetMapping("/")
	public String home() {
		return "index";
	}

	@GetMapping("/about")
	public String aboutPage() {
		return "info/about";
	}

	@GetMapping("/plan")
	public String planPage() {
		return "info/plan";
	}
}
