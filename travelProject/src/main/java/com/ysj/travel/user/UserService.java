package com.ysj.travel.user;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class UserService {
	private final UserMapper userMapper;
	private final BCryptPasswordEncoder passwordEncoder;

	public UserService(UserMapper userMapper, BCryptPasswordEncoder passwordEncoder) {
		this.userMapper = userMapper;
		this.passwordEncoder = passwordEncoder;
	}

	// userId로 사용자 정보 체크
	public UserDto findByUserId(String userId) {
		return userMapper.findByUserId(userId);
	}

	// 회원가입 처리
	@Transactional
	public boolean createUser(UserDto userDto) {
		try {
			// Bcrypt를 이용한 비밀번호 암호화 추가 //
			// 비밀번호 암호화 후 저장
			String encryptedPw = passwordEncoder.encode(userDto.getUserPw());
			userDto.setUserPw(encryptedPw);

			int insertResult = userMapper.createUser(userDto);
			return insertResult > 0;

		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	// 로그인 처리
	public UserDto loginUser(UserDto userDto) {
		UserDto loginUser = this.findByUserId(userDto.getUserId());

		if (loginUser != null && passwordEncoder.matches(userDto.getUserPw(), loginUser.getUserPw())) {
			return loginUser;
		}
		return null;

	}

	// 아이디 중복 체크
	public boolean checkByUserId(String userId) {
		UserDto userDto = this.findByUserId(userId);
		if (userDto == null) {
			return false;
		} else {
			return true;
		}
	}

}
