//package com.gyan.darpan.aspect;
//
//import org.apache.logging.log4j.LogManager;
//import org.apache.logging.log4j.Logger;
//import org.aspectj.lang.JoinPoint;
//import org.aspectj.lang.annotation.Aspect;
//import org.aspectj.lang.annotation.Before;
//import org.aspectj.lang.reflect.MethodSignature;
//
//@Aspect
//public class LoggingAspect {
//    private static Logger logger = LogManager.getLogger(LoggingAspect.class);
//
//    @Before("execution(* com.gyan.darpan..*.*(..))")
//    public void before(JoinPoint joinPoint) {
//        MethodSignature methodSignature = (MethodSignature) joinPoint.getSignature();
//
//        logger.info("LoggingAspect.before() : methodName : {}", methodSignature.getName());
//    }
//}
