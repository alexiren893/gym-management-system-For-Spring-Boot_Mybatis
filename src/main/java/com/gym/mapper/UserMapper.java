package com.gym.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.gym.pojo.User;

public interface UserMapper extends BaseMapper<User> {
    User userLogin(User user);
}
