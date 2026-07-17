package com.gym.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.gym.pojo.Admin;

public interface AdminMapper extends BaseMapper<Admin> {
    Admin adminLogin(Admin admin);
}