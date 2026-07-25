package com.gyan.darpan.aspect;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.reflect.MethodSignature;


public aspect LoggingAspect {

    private static Logger logger = LogManager.getLogger(LoggingAspect.class);

    before() : execution(* com.gyan.darpan..*.*(..)) {

        JoinPoint joinPoint =thisJoinPoint;

        MethodSignature methodSignature = (MethodSignature) joinPoint.getSignature();

        logger.info("LoggingAspect.aj.before() : methodName : {}", methodSignature.getName());
    }
}
