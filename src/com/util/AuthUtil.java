package com.util;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AuthUtil {

    public static void writeLoginSession(HttpSession session, String uid, String username, String realName, String role) {
        session.setAttribute("uid", uid);
        session.setAttribute("username", username);
        session.setAttribute("real_name", realName);
        session.setAttribute("role", role);
        // 兼容历史代码，后续阶段逐步移除
        session.setAttribute("user", username);
        session.setAttribute("sf", role);
    }

    public static void requireLogin(HttpSession session, HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (session == null || session.getAttribute("uid") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            throw new SecurityException("未登录");
        }
    }

    public static void requireSuperAdmin(HttpSession session, HttpServletRequest request, HttpServletResponse response) throws IOException {
        requireRole(session, request, response, "super_admin");
    }

    public static void requireAdminOrSuper(HttpSession session, HttpServletRequest request, HttpServletResponse response) throws IOException {
        requireLogin(session, request, response);
        String role = String.valueOf(session.getAttribute("role"));
        if (!("super_admin".equals(role) || "admin".equals(role))) {
            throw new SecurityException("无权限");
        }
    }

    public static void requireStaff(HttpSession session, HttpServletRequest request, HttpServletResponse response) throws IOException {
        requireRole(session, request, response, "staff");
    }

    public static void requireSelf(HttpSession session, HttpServletRequest request, HttpServletResponse response, String userId) throws IOException {
        requireLogin(session, request, response);
        String uid = String.valueOf(session.getAttribute("uid"));
        String role = String.valueOf(session.getAttribute("role"));
        if (!(uid.equals(userId) || "super_admin".equals(role) || "admin".equals(role))) {
            throw new SecurityException("无权限");
        }
    }

    private static void requireRole(HttpSession session, HttpServletRequest request, HttpServletResponse response, String roleRequired) throws IOException {
        requireLogin(session, request, response);
        String role = String.valueOf(session.getAttribute("role"));
        if (!roleRequired.equals(role)) {
            throw new SecurityException("无权限");
        }
    }
}
