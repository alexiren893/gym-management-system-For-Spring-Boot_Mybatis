package com.gym.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.gym.pojo.Admin;

public interface AdminService extends IService<Admin> {
    Admin adminLogin(Admin admin);
}
