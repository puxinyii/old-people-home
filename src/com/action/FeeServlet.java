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

public class FeeServlet extends HttpServlet {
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
                List<Map<String, Object>> list = cBean.getList("select f.*,e.elder_name from fee_records f left join elders e on f.elder_id=e.id order by f.fee_date desc,f.id desc");
                request.setAttribute("feeList", list);
                request.getRequestDispatcher("admin/fee/list.jsp").forward(request, response);
            } else if ("toAdd".equals(method)) {
                request.setAttribute("elderList", cBean.getList("select id,elder_name from elders order by id desc"));
                request.getRequestDispatcher("admin/fee/add.jsp").forward(request, response);
            } else if ("add".equals(method)) {
                String elderId = request.getParameter("elder_id");
                String checkInRecordId = request.getParameter("check_in_record_id");
                String amount = request.getParameter("amount");
                String feeType = request.getParameter("fee_type");
                String feeDate = request.getParameter("fee_date");
                int flag = cBean.comUp("insert into fee_records(elder_id,check_in_record_id,amount,fee_type,fee_date,create_time) values('" + elderId + "','" + checkInRecordId + "','" + amount + "','" + feeType + "','" + feeDate + "','" + date + "')");
                if (flag == Constant.SUCCESS) response.sendRedirect("FeeServlet?method=list");
                else request.getRequestDispatcher("admin/fee/add.jsp").forward(request, response);
            } else if ("toEdit".equals(method)) {
                String id = request.getParameter("id");
                request.setAttribute("fee", cBean.getMap("select * from fee_records where id='" + id + "'"));
                request.setAttribute("elderList", cBean.getList("select id,elder_name from elders order by id desc"));
                request.getRequestDispatcher("admin/fee/edit.jsp").forward(request, response);
            } else if ("update".equals(method)) {
                String id = request.getParameter("id");
                String elderId = request.getParameter("elder_id");
                String checkInRecordId = request.getParameter("check_in_record_id");
                String amount = request.getParameter("amount");
                String feeType = request.getParameter("fee_type");
                String feeDate = request.getParameter("fee_date");
                int flag = cBean.comUp("update fee_records set elder_id='" + elderId + "',check_in_record_id='" + checkInRecordId + "',amount='" + amount + "',fee_type='" + feeType + "',fee_date='" + feeDate + "' where id='" + id + "'");
                if (flag == Constant.SUCCESS) response.sendRedirect("FeeServlet?method=list");
                else request.getRequestDispatcher("admin/fee/edit.jsp?id=" + id).forward(request, response);
            } else if ("delete".equals(method)) {
                String id = request.getParameter("id");
                cBean.comUp("delete from fee_records where id='" + id + "'");
                response.sendRedirect("FeeServlet?method=list");
            }
        } catch (SecurityException se) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, se.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}