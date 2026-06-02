package com.bean;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.util.DBUtil;

public class ComBean {

    /**
     * 执行更新操作 (INSERT, UPDATE, DELETE)
     * @param sql SQL语句
     * @return 影响的行数
     */
    public int comUp(String sql) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            return pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        } finally {
            DBUtil.closeAll(conn, pstmt, null);
        }
    }

    /**
     * 查询返回单个字符串值
     * @param sql SQL语句
     * @return 第一行第一列的值，如果没有结果返回null
     */
    public String getString(String sql) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getString(1);
            }
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        } finally {
            DBUtil.closeAll(conn, pstmt, rs);
        }
    }

    /**
     * 查询返回List<Map>，每个Map是一行数据
     * @param sql SQL语句
     * @return 查询结果列表
     */
    public List<Map<String, Object>> getList(String sql) {
        List<Map<String, Object>> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            ResultSetMetaData metaData = rs.getMetaData();
            int columnCount = metaData.getColumnCount();

            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                for (int i = 1; i <= columnCount; i++) {
                    String columnName = metaData.getColumnName(i);
                    row.put(columnName, rs.getObject(i));
                }
                list.add(row);
            }
            return list;
        } catch (SQLException e) {
            e.printStackTrace();
            return new ArrayList<>();
        } finally {
            DBUtil.closeAll(conn, pstmt, rs);
        }
    }

    /**
     * 查询返回单行数据（Map格式）
     * @param sql SQL语句
     * @return 单行Map，如果没有结果返回null
     */
    public Map<String, Object> getMap(String sql) {
        List<Map<String, Object>> list = getList(sql);
        if (list != null && !list.isEmpty()) {
            return list.get(0);
        }
        return null;
    }

    /**
     * 获取记录总数
     * @param sql 计数SQL语句
     * @return 记录总数
     */
    public int getCount(String sql) {
        String result = getString(sql);
        if (result != null) {
            return Integer.parseInt(result);
        }
        return 0;
    }
}