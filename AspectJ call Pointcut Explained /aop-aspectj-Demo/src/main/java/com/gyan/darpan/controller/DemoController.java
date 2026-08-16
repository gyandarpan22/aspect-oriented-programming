package com.gyan.darpan.controller;

import com.gyan.darpan.service.DemoService;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class DemoController {

    private final static Logger log = LogManager.getLogger(DemoController.class);

    @GetMapping("demo")
    public String demo() {
        log.info("demo method called");

        DemoService demoService = new DemoService();

        demoService.hello("AOP");

        return "Success";
    }
}
