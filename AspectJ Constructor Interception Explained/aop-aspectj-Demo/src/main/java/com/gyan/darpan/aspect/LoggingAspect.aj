package com.gyan.darpan.aspect;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.reflect.MethodSignature;


public aspect LoggingAspect {

    private static Logger logger = LogManager.getLogger(LoggingAspect.class);

    pointcut allClassInsideGyanDarpanPackage() : execution(* com.gyan.darpan..*.*(..)) ;

    pointcut allControllerClassConstructor() : execution(com.gyan.darpan..*Controller.new(..)) ;

     before() : allControllerClassConstructor() {

            logger.info("LoggingAspect.aj.before() : Constructor : {}", thisJoinPoint.getSignature());
     }


    before() : allClassInsideGyanDarpanPackage() {

        JoinPoint joinPoint =thisJoinPoint;

        MethodSignature methodSignature = (MethodSignature) joinPoint.getSignature();

        logger.info("LoggingAspect.aj.before() : methodName : {}", methodSignature.getName());
    }
/*
    after() : allClassInsideGyanDarpanPackage() {
       MethodSignature methodSignature = (MethodSignature) thisJoinPoint.getSignature();

       logger.info("LoggingAspect.aj.after() : methodName : {}", methodSignature.getName());
    }

    after() returning(Object result) : allClassInsideGyanDarpanPackage(){
         MethodSignature methodSignature = (MethodSignature) thisJoinPoint.getSignature();

         logger.info("LoggingAspect.aj.afterReturning() : methodName : {}, response : {} ", methodSignature.getName(),result);
    }

    after() throwing(Exception exception) : allClassInsideGyanDarpanPackage(){
        MethodSignature methodSignature = (MethodSignature) thisJoinPoint.getSignature();
        logger.info("LoggingAspect.aj.afterThrowing() : methodName : {} ", methodSignature.getName());
        logger.error("LoggingAspect.aj.afterThrowing() exception : ",exception);
    }
    */

}
