package com.gyan.darpan.aspect;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.aspectj.lang.reflect.MethodSignature;
import org.slf4j.MDC;

import com.gyan.darpan.aspect.annotation.Metric;

public aspect MetricAspect {
	
	private final static Logger logger = LogManager.getLogger(MetricAspect.class);
	
	pointcut metricsAnnotationPointCut() : @annotation(com.gyan.darpan.aspect.annotation.Metric);
	
	Object around() : metricsAnnotationPointCut() {
		
		long startTime = System.currentTimeMillis();
		
		MethodSignature methodSignature = (MethodSignature) thisJoinPoint.getSignature();
		
		Metric metric = methodSignature.getMethod().getAnnotation(Metric.class);
		
		MDC.put("api",metric.apiName());
		
		try {
			
			return proceed();
		}finally {
			long endTime = System.currentTimeMillis();
			
			MDC.put("apiResponseTime", String.valueOf((endTime-startTime)));
			
			logger.info("metrics");
			
			MDC.remove("api");	
			MDC.remove("apiResponseTime");	
		}
		
		
	}

}
