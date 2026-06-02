package com.action;

import com.bean.ComBean;
import com.util.AuthUtil;
import com.util.Constant;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.List;
import java.util.Map;

public class AdminServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { doPost(request, response); }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType(Constant.CONTENTTYPE);
        request.setCharacterEncoding(Constant.CHARACTERENCODING);
        String date = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(Calendar.getInstance().getTime());
        try {
            System.out.println("[ADMIN_SERVLET_HIT] method=" + request.getParameter("method"));
            String method = request.getParameter("method");
            if (method == null) { request.getRequestDispatcher("error.jsp").forward(request, response); return; }
            method = method.trim();
            ComBean cBean = new ComBean();
            HttpSession session = request.getSession();

            if ("one".equals(method)) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String role = request.getParameter("sf");

                String roleParam = role == null ? "" : role.trim();
                System.out.println("[LOGIN] username=" + username + ", roleParam=" + roleParam + ", passwordLen=" + (password == null ? -1 : password.length()));

                Map<String, Object> u = cBean.getMap("select id,username,real_name,role,status from users where username='" + username + "' and password='" + password + "'");
                System.out.println("[LOGIN] userMap=" + u);

                if (u == null || u.isEmpty()) {
                    request.setAttribute("message", "登录信息错误！");
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    return;
                }

                String dbStatus = String.valueOf(u.get("status"));
                String dbRole = u.get("role") == null ? "" : String.valueOf(u.get("role")).trim();
                System.out.println("[LOGIN] dbRole=" + dbRole + ", dbStatus=" + dbStatus);

                if (!("1".equals(dbStatus) || "1.0".equals(dbStatus))) {
                    request.setAttribute("message", "账号已被禁用，请联系系统管理员！");
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    return;
                }

                if (!roleParam.equals(dbRole)) {
                    request.setAttribute("message", "所选角色与账号角色不一致！");
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    return;
                }

                AuthUtil.writeLoginSession(
                        session,
                        String.valueOf(u.get("id")),
                        String.valueOf(u.get("username")),
                        String.valueOf(u.get("real_name")),
                        dbRole
                );
                request.getRequestDispatcher("admin/index.jsp").forward(request, response);
            } else if ("uppwd".equals(method)) {
                AuthUtil.requireLogin(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String oldpwd = request.getParameter("oldpwd");
                String newpwd = request.getParameter("newpwd");
                String str = cBean.getString("select id from users where id='" + uid + "' and password='" + oldpwd + "' and status='1'");
                if (str == null) {
                    request.setAttribute("message", "原始密码信息错误！");
                    request.getRequestDispatcher("admin/system/editpwd.jsp").forward(request, response);
                } else {
                    int flag = cBean.comUp("update users set password='" + newpwd + "' where id='" + uid + "'");
                    request.setAttribute("message", flag == Constant.SUCCESS ? "操作成功！" : "操作失败！");
                    request.getRequestDispatcher("admin/system/editpwd.jsp").forward(request, response);
                }
            } else if ("updateMyPhone".equals(method)) {
                AuthUtil.requireLogin(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String tel = request.getParameter("tel");
                int flag = cBean.comUp("update users set tel='" + tel + "' where id='" + uid + "'");
                request.setAttribute("message", flag == Constant.SUCCESS ? "操作成功！" : "操作失败！");
                request.getRequestDispatcher("admin/system/useredit.jsp?id=" + uid).forward(request, response);
            } else if ("adminexit".equals(method)) {
                session.invalidate();
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } else if ("addm".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                String realname = request.getParameter("realname");
                String sex = request.getParameter("sex");
                String age = request.getParameter("age");
                String address = request.getParameter("address");
                String tel = request.getParameter("tel");
                String role = request.getParameter("sf");
                if (!("admin".equals(role) || "staff".equals(role))) {
                    request.setAttribute("message", "角色仅允许 admin 或 staff");
                    request.getRequestDispatcher("admin/system/useradd.jsp").forward(request, response);
                    return;
                }
                String username = buildUsername(cBean);
                int flag = cBean.comUp("insert into users(username,password,real_name,sex,age,address,tel,role,status,create_time) values('" + username + "','123456','" + realname + "','" + sex + "','" + age + "','" + address + "','" + tel + "','" + role + "','1','" + date + "')");
                if (flag == Constant.SUCCESS) {
                    request.setAttribute("message", "操作成功，新员工账号：" + username + "，初始密码：123456");
                    request.getRequestDispatcher("AdminServlet?method=listm").forward(request, response);
                } else {
                    request.setAttribute("message", "操作失败！");
                    request.getRequestDispatcher("admin/system/useradd.jsp").forward(request, response);
                }
            } else if ("upm".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                String id = request.getParameter("id");
                String password = request.getParameter("password");
                String realname = request.getParameter("realname");
                String sex = request.getParameter("sex");
                String age = request.getParameter("age");
                String address = request.getParameter("address");
                String tel = request.getParameter("tel");
                String sf = request.getParameter("sf");
                if (!("admin".equals(sf) || "staff".equals(sf) || "super_admin".equals(sf))) {
                    request.setAttribute("message", "角色不合法！");
                    request.getRequestDispatcher("admin/system/useredit.jsp?id=" + id).forward(request, response);
                    return;
                }
                int flag = cBean.comUp("update users set password='" + password + "',real_name='" + realname + "',sex='" + sex + "',age='" + age + "',address='" + address + "',tel='" + tel + "',role='" + sf + "' where id='" + id + "'");
                if (flag == Constant.SUCCESS) { response.sendRedirect("AdminServlet?method=listm"); }
                else { request.setAttribute("message", "操作失败！"); request.getRequestDispatcher("admin/system/useredit.jsp?id=" + id).forward(request, response); }
            } else if ("resetPwd".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                String id = request.getParameter("id");
                cBean.comUp("update users set password='123456' where id='" + id + "'");
                response.sendRedirect("AdminServlet?method=listm");
            } else if ("delm".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                String id = request.getParameter("id");
                int flag = cBean.comUp("update users set status='0' where id='" + id + "'");
                if (flag == Constant.SUCCESS) response.sendRedirect("AdminServlet?method=listm");
                else request.getRequestDispatcher("admin/system/userlist.jsp").forward(request, response);
            } else if ("enablem".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                String id = request.getParameter("id");
                cBean.comUp("update users set status='1' where id='" + id + "'");
                response.sendRedirect("AdminServlet?method=listm");
            } else if ("listm".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                List<Map<String, Object>> list = cBean.getList("select * from users order by id desc");
                request.setAttribute("userList", list);
                request.getRequestDispatcher("admin/system/userlist.jsp").forward(request, response);
            } else if ("toAddm".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                request.getRequestDispatcher("admin/system/useradd.jsp").forward(request, response);
            } else if ("toUpm".equals(method)) {
                AuthUtil.requireSuperAdmin(session, request, response);
                String id = request.getParameter("id");
                request.setAttribute("user", cBean.getMap("select * from users where id='" + id + "'"));
                request.getRequestDispatcher("admin/system/useredit.jsp").forward(request, response);
            } else if ("salaryList".equals(method)) {
                String role = String.valueOf(session.getAttribute("role"));
                List<Map<String, Object>> list;
                if ("staff".equals(role)) {
                    String uid = String.valueOf(session.getAttribute("uid"));
                    list = cBean.getList("select * from salaries where staff_id='" + uid + "' order by salary_month desc,id desc");
                } else {
                    AuthUtil.requireAdminOrSuper(session, request, response);
                    list = cBean.getList("select * from salaries order by salary_month desc,id desc");
                }
                request.setAttribute("salaryList", list);
                request.getRequestDispatcher("admin/salary/list.jsp").forward(request, response);
            } else if ("salaryGenerate".equals(method)) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String month = request.getParameter("salary_month");
                if (month == null || month.trim().length() == 0) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "参数错误");
                    return;
                }
                List<Map<String, Object>> staffs = cBean.getList("select id,real_name from users where role='staff' and status='1'");
                for (Map<String, Object> s : staffs) {
                    String sid = String.valueOf(s.get("id"));
                    String sname = String.valueOf(s.get("real_name"));
                    String exists = cBean.getString("select id from salaries where staff_id='" + sid + "' and salary_month='" + month + "'");
                    if (exists != null) continue;
                    String days = cBean.getString("select ifnull(sum(datediff(end_date,start_date)+1),0) from leave_requests where staff_id='" + sid + "' and status='1' and date_format(start_date,'%Y-%m')='" + month + "'");
                    double leaveDays = 0;
                    try { leaveDays = Double.parseDouble(days == null ? "0" : days); } catch (Exception ignore) {}
                    double base = 5000.0;
                    double deduction = leaveDays * 100.0;
                    double actual = base - deduction;
                    if (actual < 0) actual = 0;
                    cBean.comUp("insert into salaries(staff_id,staff_name,salary_month,base_salary,leave_days,deduction,actual_salary,create_time) values('" + sid + "','" + sname + "','" + month + "','" + base + "','" + leaveDays + "','" + deduction + "','" + actual + "','" + date + "')");
                }
                response.sendRedirect("AdminServlet?method=salaryList");
            } else {
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
        } catch (SecurityException se) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, se.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    private String buildUsername(ComBean cBean) {
        String prefix = "YG" + new SimpleDateFormat("yyyyMMdd").format(Calendar.getInstance().getTime());
        for (int i = 1; i <= 9999; i++) {
            String no = String.format("%s%04d", prefix, i);
            if (cBean.getString("select id from users where username='" + no + "'") == null) return no;
        }
        return prefix + System.currentTimeMillis();
    }
}
