package com.bloodbank.util;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class LoggerUtil {
    public static Logger getLogger(Class<?> clazz) {
        return LoggerFactory.getLogger(clazz);
    }

    public static void logError(String message, Throwable t) {
        LoggerFactory.getLogger(LoggerUtil.class).error(message, t);
    }
}