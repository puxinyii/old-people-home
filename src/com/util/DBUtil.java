package com.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

public class DBUtil {
    // MySQL驱动
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    // 数据库连接URL（注意修改数据库名称）
    private static final String URL = "jdbc:mysql://localhost:3306/oldpeoplehome?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf8";

    // 数据库用户名
    private static final String USERNAME = "root";

    // 数据库密码（改成你自己的MySQL密码）
    private static final String PASSWORD = "123456";

    static {
        try {
            Class.forName(DRIVER);
            System.out.println("MySQL驱动加载成功");
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL驱动加载失败！请检查mysql-connector-java.jar是否在lib目录下");
            e.printStackTrace();
        }
    }

    /**
     * 获取数据库连接
     */
    public static Connection getConnection() throws SQLException {
        try {
            Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            System.out.println("数据库连接成功");
            return conn;
        } catch (SQLException e) {
            System.err.println("数据库连接失败！请检查：");
            System.err.println("1. MySQL服务是否启动");
            System.err.println("2. 用户名密码是否正确");
            System.err.println("3. 数据库oldpeoplehome是否存在");
            throw e;
        }
    }

    /**
     * 在同一事务中执行多条更新SQL，任一失败回滚。
     */
    public static boolean executeInTransaction(List<String> sqlList) {
        Connection conn = null;
        Statement stmt = null;
        try {
            conn = getConnection();
            conn.setAutoCommit(false);
            stmt = conn.createStatement();
            for (String sql : sqlList) {
                int affected = stmt.executeUpdate(sql);
                if (affected <= 0) {
                    conn.rollback();
                    return false;
                }
            }
            conn.commit();
            return true;
        } catch (Exception e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (stmt != null) stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    /**
     * 关闭所有资源
     */
    public static void closeAll(Connection conn, PreparedStatement pstmt, ResultSet rs) {
        try {
            if (rs != null) {
                rs.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        try {
            if (pstmt != null) {
                pstmt.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        try {
            if (conn != null && !conn.isClosed()) {
                conn.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}