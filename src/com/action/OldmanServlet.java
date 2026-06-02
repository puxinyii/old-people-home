package com.action;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ComBean;
import com.util.AuthUtil;
import com.util.Constant;

public class OldmanServlet extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType(Constant.CONTENTTYPE);
        request.setCharacterEncoding(Constant.CHARACTERENCODING);
        String date = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(Calendar.getInstance().getTime());

        try {
            String method = request.getParameter("method");
            ComBean cBean = new ComBean();
            HttpSession session = request.getSession();

            if (method.equals("list")) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String sql = "SELECT * FROM elders ORDER BY id DESC";
                List<Map<String, Object>> list = cBean.getList(sql);
                request.setAttribute("oldmanList", list);
                request.getRequestDispatcher("admin/oldman/list.jsp").forward(request, response);
            } else if (method.equals("myList")) {
                AuthUtil.requireStaff(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String sql = "SELECT * FROM elders WHERE assigned_staff_id='" + uid + "' AND status='1' ORDER BY id DESC";
                List<Map<String, Object>> list = cBean.getList(sql);
                request.setAttribute("oldmanList", list);
                request.getRequestDispatcher("admin/oldman/list.jsp").forward(request, response);
            } else if (method.equals("careList")) {
                String role = String.valueOf(session.getAttribute("role"));
                List<Map<String, Object>> list;
                if ("staff".equals(role)) {
                    String uid = String.valueOf(session.getAttribute("uid"));
                    list = cBean.getList("SELECT * FROM care_records WHERE staff_id='" + uid + "' ORDER BY id DESC");
                } else {
                    AuthUtil.requireAdminOrSuper(session, request, response);
                    list = cBean.getList("SELECT * FROM care_records ORDER BY id DESC");
                }
                request.setAttribute("careRecordList", list);
                request.getRequestDispatcher("admin/oldman/list.jsp").forward(request, response);
            } else if (method.equals("addCare")) {
                AuthUtil.requireStaff(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String uname = String.valueOf(session.getAttribute("real_name"));
                String elderId = request.getParameter("elder_id");
                String content = request.getParameter("content");
                String ok = cBean.getString("SELECT id FROM elders WHERE id='" + elderId + "' AND assigned_staff_id='" + uid + "' AND status='1'");
                if (ok == null) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "无权限");
                    return;
                }
                cBean.comUp("INSERT INTO care_records(elder_id,staff_id,staff_name,content,create_time) VALUES('" + elderId + "','" + uid + "','" + uname + "','" + content + "','" + date + "')");
                response.sendRedirect("OldmanServlet?method=careList");
            } else if (method.equals("add")) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String oldcode = request.getParameter("oldcode");
                String oldname = request.getParameter("oldname");
                String sex = request.getParameter("sex");
                String age = request.getParameter("age");
                String idcard = request.getParameter("idcard");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String bed_id = request.getParameter("bed_id");
                String guardian_name = request.getParameter("guardian_name");
                String guardian_phone = request.getParameter("guardian_phone");
                String entry_date = request.getParameter("entry_date");
                String health_status = request.getParameter("health_status");
                String assignedStaffId = request.getParameter("assigned_staff_id");

                String existCode = cBean.getString("SELECT id FROM elders WHERE elder_code='" + oldcode + "'");
                String existIdCard = (idcard == null || "".equals(idcard.trim())) ? null : cBean.getString("SELECT id FROM elders WHERE id_card='" + idcard + "'");
                if (existCode != null) {
                    request.setAttribute("message", "老人编号已存在！");
                } else if (existIdCard != null) {
                    request.setAttribute("message", "身份证号已存在！");
                } else {
                    String sql = "INSERT INTO elders(elder_code, elder_name, sex, age, id_card, phone, address, bed_id, guardian_name, guardian_phone, entry_date, health_status, assigned_staff_id, status, create_time) VALUES('"
                            + oldcode + "','" + oldname + "','" + sex + "','" + age + "','" + idcard + "','"
                            + phone + "','" + address + "','" + bed_id + "','" + guardian_name + "','"
                            + guardian_phone + "','" + entry_date + "','" + health_status + "','" + assignedStaffId + "','1','" + date + "')";
                    int flag = cBean.comUp(sql);
                    request.setAttribute("message", flag == Constant.SUCCESS ? "添加成功！" : "添加失败！");
                }
                request.getRequestDispatcher("admin/oldman/add.jsp").forward(request, response);
            } else if (method.equals("update")) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String id = request.getParameter("id");
                String oldname = request.getParameter("oldname");
                String sex = request.getParameter("sex");
                String age = request.getParameter("age");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String health_status = request.getParameter("health_status");
                String assignedStaffId = request.getParameter("assigned_staff_id");

                String sql = "UPDATE elders SET elder_name='" + oldname + "', sex='" + sex + "', age='" + age
                        + "', phone='" + phone + "', address='" + address + "', health_status='" + health_status
                        + "', assigned_staff_id='" + assignedStaffId + "' WHERE id='" + id + "'";

                int flag = cBean.comUp(sql);
                request.setAttribute("message", flag == Constant.SUCCESS ? "修改成功！" : "修改失败！");
                request.getRequestDispatcher("admin/oldman/edit.jsp?id=" + id).forward(request, response);
            } else if (method.equals("updateMyContact")) {
                AuthUtil.requireStaff(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String id = request.getParameter("id");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String own = cBean.getString("SELECT id FROM elders WHERE id='" + id + "' AND assigned_staff_id='" + uid + "'");
                if (own == null) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "无权限");
                    return;
                }
                cBean.comUp("UPDATE elders SET phone='" + phone + "',address='" + address + "' WHERE id='" + id + "'");
                response.sendRedirect("OldmanServlet?method=myList");
            } else if (method.equals("updateCare")) {
                AuthUtil.requireStaff(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String id = request.getParameter("id");
                String content = request.getParameter("content");
                int flag = cBean.comUp("UPDATE care_records SET content='" + content + "' WHERE id='" + id + "' AND staff_id='" + uid + "'");
                if (flag != Constant.SUCCESS) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "无权限或记录不存在");
                    return;
                }
                response.sendRedirect("OldmanServlet?method=careList");
            } else if (method.equals("deleteCare")) {
                AuthUtil.requireStaff(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String id = request.getParameter("id");
                int flag = cBean.comUp("DELETE FROM care_records WHERE id='" + id + "' AND staff_id='" + uid + "'");
                if (flag != Constant.SUCCESS) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "无权限或记录不存在");
                    return;
                }
                response.sendRedirect("OldmanServlet?method=careList");
            } else if (method.equals("delete")) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String id = request.getParameter("id");
                String active = cBean.getString("SELECT id FROM check_in_records WHERE elder_id='" + id + "' AND (check_out_date IS NULL OR check_out_date='')");
                if (active != null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "老人当前在住，不能删除");
                    return;
                }
                int flag = cBean.comUp("UPDATE elders SET status='0' WHERE id='" + id + "'");
                request.setAttribute("message", flag == Constant.SUCCESS ? "删除成功！" : "删除失败！");
                response.sendRedirect("OldmanServlet?method=list");
            } else if (method.equals("toEdit")) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String id = request.getParameter("id");
                List<Map<String, Object>> list = cBean.getList("SELECT * FROM elders WHERE id='" + id + "'");
                if (list != null && !list.isEmpty()) {
                    request.setAttribute("oldman", list.get(0));
                }
                request.getRequestDispatcher("admin/oldman/edit.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}