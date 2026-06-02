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

public class OldmanLeaveServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { doPost(request, response); }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType(Constant.CONTENTTYPE);
        request.setCharacterEncoding(Constant.CHARACTERENCODING);
        String date = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(Calendar.getInstance().getTime());
        ComBean cBean = new ComBean();
        try {
            String method = request.getParameter("method");
            HttpSession session = request.getSession();
            if ("list".equals(method)) {
                String role = String.valueOf(session.getAttribute("role"));
                List<Map<String, Object>> list;
                if ("staff".equals(role)) {
                    AuthUtil.requireStaff(session, request, response);
                    String uid = String.valueOf(session.getAttribute("uid"));
                    list = cBean.getList("select * from leave_requests where staff_id='" + uid + "' order by case when status='0' then 0 else 1 end, id desc");
                } else {
                    AuthUtil.requireAdminOrSuper(session, request, response);
                    list = cBean.getList("select * from leave_requests order by case when status='0' then 0 else 1 end, id desc");
                }
                request.setAttribute("leaveList", list);
                request.getRequestDispatcher("admin/leave/list.jsp").forward(request, response);
            } else if ("toAdd".equals(method)) {
                AuthUtil.requireStaff(session, request, response);
                request.getRequestDispatcher("admin/leave/add.jsp").forward(request, response);
            } else if ("add".equals(method)) {
                AuthUtil.requireStaff(session, request, response);
                String uid = String.valueOf(session.getAttribute("uid"));
                String realName = String.valueOf(session.getAttribute("real_name"));
                String leaveStart = request.getParameter("leave_start");
                String leaveEnd = request.getParameter("leave_end");
                String leaveReason = request.getParameter("leave_reason");
                String remark = request.getParameter("remark");
                int flag = cBean.comUp("insert into leave_requests(staff_id,staff_name,start_date,end_date,reason,status,remark,create_time) values('" + uid + "','" + realName + "','" + leaveStart + "','" + leaveEnd + "','" + leaveReason + "','0','" + remark + "','" + date + "')");
                if (flag == Constant.SUCCESS) response.sendRedirect("OldmanLeaveServlet?method=list"); else request.getRequestDispatcher("admin/leave/add.jsp").forward(request, response);
            } else if ("toEdit".equals(method)) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String id = request.getParameter("id");
                request.setAttribute("leave", cBean.getMap("select * from leave_requests where id='" + id + "'"));
                request.getRequestDispatcher("admin/leave/edit.jsp").forward(request, response);
            } else if ("update".equals(method)) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String id = request.getParameter("id");
                String status = request.getParameter("status");
                String remark = request.getParameter("remark");
                String approverId = String.valueOf(session.getAttribute("uid"));
                String approverName = String.valueOf(session.getAttribute("real_name"));
                int flag = cBean.comUp("update leave_requests set status='" + status + "',approver_id='" + approverId + "',approver_name='" + approverName + "',approval_time='" + date + "',remark='" + remark + "' where id='" + id + "'");
                if (flag == Constant.SUCCESS) response.sendRedirect("OldmanLeaveServlet?method=list"); else request.getRequestDispatcher("admin/leave/edit.jsp?id=" + id).forward(request, response);
            } else if ("delete".equals(method)) {
                AuthUtil.requireAdminOrSuper(session, request, response);
                String id = request.getParameter("id");
                cBean.comUp("delete from leave_requests where id='" + id + "'");
                response.sendRedirect("OldmanLeaveServlet?method=list");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
