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
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import com.util.DBUtil;

public class BedServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { doPost(request, response); }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType(Constant.CONTENTTYPE);
        request.setCharacterEncoding(Constant.CHARACTERENCODING);
        String date = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(Calendar.getInstance().getTime());
        ComBean cBean = new ComBean();
        try {
            String method = request.getParameter("method");
            HttpSession session = request.getSession();
            AuthUtil.requireAdminOrSuper(session, request, response);
            if ("list".equals(method)) {
                List<Map<String, Object>> list = cBean.getList("select * from beds order by id desc");
                request.setAttribute("bedList", list);
                request.getRequestDispatcher("admin/bed/list.jsp").forward(request, response);
            } else if ("toAdd".equals(method)) {
                request.getRequestDispatcher("admin/bed/add.jsp").forward(request, response);
            } else if ("add".equals(method)) {
                String bedNo = request.getParameter("bed_no");
                String roomNo = request.getParameter("room_no");
                String bedType = request.getParameter("bed_type");
                String status = request.getParameter("status");
                String price = request.getParameter("price");
                String remark = request.getParameter("remark");
                String exists = cBean.getString("select id from beds where bed_no='" + bedNo + "'");
                if (exists != null) {
                    request.setAttribute("message", "床位号已存在");
                    request.getRequestDispatcher("admin/bed/add.jsp").forward(request, response);
                    return;
                }
                int flag = cBean.comUp("insert into beds(bed_no,room_no,bed_type,status,price,remark,create_time) values('" + bedNo + "','" + roomNo + "','" + bedType + "','" + status + "','" + price + "','" + remark + "','" + date + "')");
                if (flag == Constant.SUCCESS) response.sendRedirect("BedServlet?method=list"); else request.getRequestDispatcher("admin/bed/add.jsp").forward(request, response);
            } else if ("toEdit".equals(method)) {
                String id = request.getParameter("id");
                request.setAttribute("bed", cBean.getMap("select * from beds where id='" + id + "'"));
                request.getRequestDispatcher("admin/bed/edit.jsp").forward(request, response);
            } else if ("update".equals(method)) {
                String id = request.getParameter("id");
                String roomNo = request.getParameter("room_no");
                String bedType = request.getParameter("bed_type");
                String status = request.getParameter("status");
                String price = request.getParameter("price");
                String remark = request.getParameter("remark");
                int flag = cBean.comUp("update beds set room_no='" + roomNo + "',bed_type='" + bedType + "',status='" + status + "',price='" + price + "',remark='" + remark + "' where id='" + id + "'");
                if (flag == Constant.SUCCESS) response.sendRedirect("BedServlet?method=list"); else request.getRequestDispatcher("admin/bed/edit.jsp?id=" + id).forward(request, response);
            } else if ("checkIn".equals(method)) {
                String elderId = request.getParameter("elder_id");
                String bedId = request.getParameter("bed_id");
                String checkInDate = request.getParameter("check_in_date");
                String bedOk = cBean.getString("select id from beds where id='" + bedId + "' and status='0'");
                String elderOk = cBean.getString("select id from elders where id='" + elderId + "' and status='0'");
                String active = cBean.getString("select id from check_in_records where elder_id='" + elderId + "' and (check_out_date is null or check_out_date='')");
                if (bedOk == null || elderOk == null || active != null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "参数错误或重复入住");
                    return;
                }
                List<String> txSql = new ArrayList<String>();
                txSql.add("insert into check_in_records(elder_id,bed_id,check_in_date,create_time) values('" + elderId + "','" + bedId + "','" + checkInDate + "','" + date + "')");
                txSql.add("update beds set status='1',current_elder_id='" + elderId + "' where id='" + bedId + "' and status='0'");
                txSql.add("update elders set status='1',bed_id='" + bedId + "' where id='" + elderId + "'");
                boolean okTx = DBUtil.executeInTransaction(txSql);
                if (okTx) response.sendRedirect("BedServlet?method=list");
                else response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "入住失败");
            } else if ("checkOut".equals(method)) {
                String elderId = request.getParameter("elder_id");
                String bedId = request.getParameter("bed_id");
                String checkOutDate = request.getParameter("check_out_date");
                String recId = cBean.getString("select id from check_in_records where elder_id='" + elderId + "' and bed_id='" + bedId + "' and (check_out_date is null or check_out_date='') order by id desc limit 1");
                if (recId == null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "数据不存在");
                    return;
                }
                List<String> txSql = new ArrayList<String>();
                txSql.add("update check_in_records set check_out_date='" + checkOutDate + "' where id='" + recId + "'");
                txSql.add("update beds set status='0',current_elder_id=NULL where id='" + bedId + "'");
                txSql.add("update elders set status='0',bed_id=NULL where id='" + elderId + "'");
                boolean okTx = DBUtil.executeInTransaction(txSql);
                if (okTx) response.sendRedirect("BedServlet?method=list");
                else response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "退住失败");
            } else if ("delete".equals(method)) {
                String id = request.getParameter("id");
                String occupied = cBean.getString("select id from beds where id='" + id + "' and status='1'");
                if (occupied != null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "当前床位有人入住，不能删除");
                    return;
                }
                cBean.comUp("delete from beds where id='" + id + "'");
                response.sendRedirect("BedServlet?method=list");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
