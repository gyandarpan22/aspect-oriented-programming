package com.gyan.darpan.aspect;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;

@Aspect
public class LoggingAspect {
    private static Logger logger = LogManager.getLogger(LoggingAspect.class);

    @Before("execution(com.gyan.darpan.service.DemoService*.new(..))")
    public void beforeDemoServiceConstructor(JoinPoint joinPoint) {

        logger.info("LoggingAspect.before() : Constructor execution: {}, Location : {}", joinPoint.getSignature(), joinPoint.getSourceLocation());
    }

    @Before("call(com.gyan.darpan.service.DemoService*.new(..))")
    public void beforeDemoServiceConstructorCall(JoinPoint joinPoint) {

        logger.info("LoggingAspect.before() : Constructor call : {}, Location : {}", joinPoint.getSignature(), joinPoint.getSourceLocation());
    }

    @Before("execution(* com.gyan.darpan.service.DemoService.*(..))")
    public void beforeDemoServiceMethod(JoinPoint joinPoint) {

        logger.info("LoggingAspect.before() : Method execution: {}, Location : {}, argument : {}",
                joinPoint.getSignature(), joinPoint.getSourceLocation(), joinPoint.getArgs().length);
    }

    @Before("call(* com.gyan.darpan.service.DemoService.*(..))")
    public void beforeDemoServiceMethodCall(JoinPoint joinPoint) {

        logger.info("LoggingAspect.before() : Method call: {}, Location : {}, argument : {}",
                joinPoint.getSignature(), joinPoint.getSourceLocation(), joinPoint.getArgs().length);
    }
}
