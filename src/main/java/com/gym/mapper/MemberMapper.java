package com.gym.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.gym.pojo.Member;

public interface MemberMapper extends BaseMapper<Member> {
    Boolean insertMember(Member member);
    Member userLogin(Member member);
}