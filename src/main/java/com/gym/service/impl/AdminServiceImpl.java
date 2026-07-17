package com.gym.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.gym.mapper.AdminMapper;
import com.gym.pojo.Admin;
import com.gym.service.AdminService;
import org.springframework.stereotype.Service;

@Service
public class AdminServiceImpl extends ServiceImpl<AdminMapper, Admin> implements AdminService {

    @Override
    public Admin adminLogin(Admin admin) {
        return baseMapper.selectOne(new LambdaQueryWrapper<Admin>()
                .eq(Admin::getAdminAccount, admin.getAdminAccount())
                .eq(Admin::getAdminPassword, admin.getAdminPassword()));
    }
}
