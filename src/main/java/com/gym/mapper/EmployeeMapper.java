package com.gym.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.gym.pojo.Employee;

public interface EmployeeMapper extends BaseMapper<Employee> {
    Boolean insertEmployee(Employee employee);
}