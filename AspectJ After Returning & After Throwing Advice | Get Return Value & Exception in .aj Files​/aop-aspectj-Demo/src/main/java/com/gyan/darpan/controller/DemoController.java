package com.gyan.darpan.controller;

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
        //return "Success";

        throw new RuntimeException("Aspect Exception Demo");
    }
}
