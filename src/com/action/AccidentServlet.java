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

public class AccidentServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { doPost(request, response); }
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType(Constant.CONTENTTYPE);
        request.setCharacterEncoding(Constant.CHARACTERENCODING);
        String date = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(Calendar.getInstance().getTime());
        ComBean cBean = new ComBean();
        HttpSession session = request.getSession();
        try {
            String method = request.getParameter("method");
            AuthUtil.requireAdminOrSuper(session, request, response);
            if ("list".equals(method)) {
                List<Map<String, Object>> list = cBean.getList("select a.*,e.elder_name from accidents a left join elders e on a.elder_id=e.id order by a.id desc");
                request.setAttribute("accidentList", list);
                request.getRequestDispatcher("admin/accident/list.jsp").forward(request, response);
            } else if ("toAdd".equals(method)) {
                request.setAttribute("elderList", cBean.getList("select id,elder_name from elders where status='1' order by id desc"));
                request.getRequestDispatcher("admin/accident/add.jsp").forward(request, response);
            } else if ("add".equals(method)) {
                String elderId = request.getParameter("elder_id");
                String description = request.getParameter("description");
                String result = request.getParameter("result");
                int flag = cBean.comUp("insert into accidents(elder_id,description,result,create_time) values('" + elderId + "','" + description + "','" + result + "','" + date + "')");
                if (flag == Constant.SUCCESS) response.sendRedirect("AccidentServlet?method=list");
                else request.getRequestDispatcher("admin/accident/add.jsp").forward(request, response);
            } else if ("toEdit".equals(method)) {
                String id = request.getParameter("id");
                request.setAttribute("accident", cBean.getMap("select * from accidents where id='" + id + "'"));
                request.setAttribute("elderList", cBean.getList("select id,elder_name from elders where status='1' order by id desc"));
                request.getRequestDispatcher("admin/accident/edit.jsp").forward(request, response);
            } else if ("update".equals(method)) {
                String id = request.getParameter("id");
                String elderId = request.getParameter("elder_id");
                String description = request.getParameter("description");
                String result = request.getParameter("result");
                int flag = cBean.comUp("update accidents set elder_id='" + elderId + "',description='" + description + "',result='" + result + "' where id='" + id + "'");
                if (flag == Constant.SUCCESS) response.sendRedirect("AccidentServlet?method=list");
                else request.getRequestDispatcher("admin/accident/edit.jsp?id=" + id).forward(request, response);
            } else if ("delete".equals(method)) {
                String id = request.getParameter("id");
                cBean.comUp("delete from accidents where id='" + id + "'");
                response.sendRedirect("AccidentServlet?method=list");
            }
        } catch (SecurityException se) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, se.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}