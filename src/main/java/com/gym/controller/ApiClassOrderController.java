package com.gym.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.gym.pojo.ClassOrder;
import com.gym.pojo.ClassTable;
import com.gym.service.ClassOrderService;
import com.gym.service.ClassTableService;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/class")
public class ApiClassOrderController {
    private final ClassOrderService ClassOrderService;
    private final ClassTableService classTableService;
    public ApiClassOrderController(ClassOrderService classService, ClassTableService classTableService) {
        this.ClassOrderService = classService;
        this.classTableService = classTableService;
    }
    @GetMapping("/selClass")
    public Map<String, Object> selClass() {
        List<ClassTable> classList = classTableService.list();
        Map<String, Object> map = new HashMap<>();
        map.put("success", true);
        map.put("classList", classList);
        return map;
    }
    @GetMapping("/selClassOrder")
    public Map<String, Object> selClassOrder() {
        List<ClassOrder> classList = ClassOrderService.list();
        Map<String, Object> map = new HashMap<>();
        map.put("success", true);
        map.put("classList", classList);
        return map;
    }
    @PostMapping("/addClass")
    public Map<String, Object> addClass(ClassTable classTable) {
        Boolean success = classTableService.save(classTable);
        Map<String, Object> map = new HashMap<>();
        map.put("success", success);
        return map;
    }

    @PostMapping("/updateClass")
    public Map<String, Object> updateClass(ClassOrder classOrder) {
        ClassOrderService.updateById(classOrder);
        Map<String, Object> map = new HashMap<>();
        map.put("success", true);
        return map;
    }

    @GetMapping("/toUpdateClass")
    public Map<String, Object> toUpdateClass(@RequestParam("classId") Integer classId) {
        QueryWrapper<ClassOrder> queryWrapper = new QueryWrapper<ClassOrder>().
                select("class_id", "class_name", "class_location", "class_status", "class_message").
                eq("class_id",classId);
        List<ClassOrder> classList = ClassOrderService.list(queryWrapper);
        Map<String, Object> map = new HashMap<>();
        map.put("success", true);
        map.put("classList", classList);
        return map;
    }

    @PostMapping("/delClass")
    public Map<String, Object> delClass(@RequestParam("classId") Integer classId) {
        classTableService.removeById(classId);
        Map<String, Object> map = new HashMap<>();
        map.put("success", true);
        return map;
    }
}
