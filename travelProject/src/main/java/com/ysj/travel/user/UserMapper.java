package com.ysj.travel.user;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper {
	UserDto findByUserId(String userId);

	int createUser(UserDto dto);
}
