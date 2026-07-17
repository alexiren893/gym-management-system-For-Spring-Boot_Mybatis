package com.gym.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.gym.pojo.Employee;


public interface EmployeeService extends IService<Employee> {
    Boolean insertEmployee(Employee employee);
}