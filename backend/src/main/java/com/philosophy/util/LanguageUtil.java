package com.philosophy.util;

import com.philosophy.model.User;
import com.philosophy.service.UserService;
import com.philosophy.service.IpLocationService;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

/**
 * 语言工具类
 * 用于统一处理语言获取逻辑，根据IP地址设置默认语言
 */
@Component
public class LanguageUtil {

    private static final Logger logger = LoggerFactory.getLogger(LanguageUtil.class);
    
    private final IpLocationService ipLocationService;
    private final UserService userService;
    
    public LanguageUtil(IpLocationService ipLocationService, UserService userService) {
        this.ipLocationService = ipLocationService;
        this.userService = userService;
    }
    
    /**
     * 获取当前语言设置
     * 如果Session中没有语言设置，则根据IP地址判断：
     * - 国外IP默认英语
     * - 国内IP默认中文
     * 
     * @param request HTTP请求
     * @return 语言代码（zh或en）
     */
    public String getLanguage(HttpServletRequest request) {
        if (request == null) {
            return "zh"; // 默认中文
        }
        
        HttpSession session = request.getSession(false);

        // 用户点过的语言写在 Cookie 里，优先于 Session 里按 IP 缓存的默认值。
        String language = getLanguageFromCookie(request);
        if (language != null) {
            if (session != null) {
                session.setAttribute("language", language);
            }
            return language;
        }

        language = session != null ? (String) session.getAttribute("language") : null;
        if (language != null && !language.trim().isEmpty()) {
            return language;
        }

        // Session 中没有时，优先使用已登录用户保存到数据库的语言偏好
        try {
            if (request.getUserPrincipal() != null && request.getUserPrincipal().getName() != null) {
                User user = userService.findByUsername(request.getUserPrincipal().getName());
                if (user != null && user.getLanguage() != null && !user.getLanguage().trim().isEmpty()) {
                    language = user.getLanguage();
                    if (session != null) {
                        session.setAttribute("language", language);
                    }
                    return language;
                }
            }
        } catch (Exception e) {
            logger.warn("从数据库读取用户语言偏好失败，继续按IP推断默认语言", e);
        }
        
        // Session中没有语言设置，根据IP地址判断
        try {
            boolean isForeign = ipLocationService.isForeignIp(request);
            language = isForeign ? "en" : "zh";
            
            // 将默认语言设置保存到Session，避免重复查询
            if (session != null) {
                session.setAttribute("language", language);
            }
            
            logger.debug("根据IP地址设置默认语言: {} (IP是否国外: {})", language, isForeign);
        } catch (Exception e) {
            logger.warn("根据IP地址判断语言失败，使用默认中文", e);
            language = "zh";
            if (session != null) {
                session.setAttribute("language", language);
            }
        }
        
        return language;
    }
    
    /**
     * 获取当前语言设置（不进行IP判断，仅从Session获取）
     * 
     * @param request HTTP请求
     * @return 语言代码（zh或en），如果Session中没有则返回null
     */
    public String getLanguageFromSession(HttpServletRequest request) {
        if (request == null) {
            return null;
        }
        
        HttpSession session = request.getSession(false);
        return session != null ? (String) session.getAttribute("language") : null;
    }
    
    /**
     * 设置语言到Session
     * 
     * @param request HTTP请求
     * @param language 语言代码
     */
    public void setLanguage(HttpServletRequest request, String language) {
        if (request == null || language == null) {
            return;
        }
        
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.setAttribute("language", language);
        }
    }

    public String getLanguageFromCookie(HttpServletRequest request) {
        Cookie[] cookies = request.getCookies();
        if (cookies == null) {
            return null;
        }
        for (Cookie cookie : cookies) {
            if (cookie == null || !"philosophy_language".equals(cookie.getName())) {
                continue;
            }
            String value = cookie.getValue();
            if ("zh".equals(value) || "en".equals(value)) {
                return value;
            }
        }
        return null;
    }
}

