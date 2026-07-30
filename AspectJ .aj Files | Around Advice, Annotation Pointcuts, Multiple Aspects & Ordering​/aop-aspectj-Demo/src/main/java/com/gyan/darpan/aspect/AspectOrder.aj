package com.gyan.darpan.aspect;

public aspect AspectOrder {
	
	declare precedence :
		MetricAspect,
		LoggingAspect;

}
