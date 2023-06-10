package com.griffin;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.SQLWarning;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class JdbcHandler {

    public Connection connection;
    public String[] resultList;
    public int colCount;

    public void connect(String jdbcClassName, String dbUri, String username, String password) throws ClassNotFoundException, SQLException {
        Class.forName(jdbcClassName);
        connection = DriverManager.getConnection(dbUri, username, password);
    }

    public void executeSQL(String sql) throws SQLException {
        Statement statement = connection.createStatement();
        boolean result = statement.execute(sql);
        SQLWarning warning = statement.getWarnings();
        
        if (warning != null) {
            // System.out.println("There are some warnings:");
            // System.out.println(warning.getMessage());
        }

        if (result) {
            // System.out.println("There are some results:");
            
            ArrayList<String> resultArrayList = new ArrayList<String>();
            ResultSet rs = statement.getResultSet();
            
            colCount = rs.getMetaData().getColumnCount();
            while (rs.next()) {
                for (int i = 1; i <= colCount; ++ i) {
                    resultArrayList.add(rs.getString(i));
                    // System.out.println(resultArrayList.get(resultArrayList.size() - 1));
                }
            }

            resultList = resultArrayList.toArray(new String[0]);
        } else {
            colCount = 0;
            resultList = new String[0];
        }
    }

    /* (name1, type1, parentname1, name2, type2, parentname2, ...) */
    public void executeMetaQuery() throws SQLException {

        colCount = 0;
        resultList = new String[0];

        ArrayList<String> resultArrayList = new ArrayList<String>();
        DatabaseMetaData metadata = connection.getMetaData();

        try {
            ResultSet tables = metadata.getTables(null, null, null, new String[] { "TABLE" });
            while (tables.next()) {
                resultArrayList.add(tables.getString("TABLE_NAME"));
                resultArrayList.add("TABLE");
                resultArrayList.add("");
            }
        } catch (SQLException e) {
            // System.out.println("getTables failed.");
        }

        try {
            ResultSet indexes = metadata.getIndexInfo(null, null, null, false, true);
            while (indexes.next()) {
                resultArrayList.add(indexes.getString("INDEX_NAME"));
                resultArrayList.add("INDEX");
                resultArrayList.add("");
            }
        } catch (SQLException e) {
            // System.out.println("getIndexInfo failed.");
        }

        try {
            ResultSet columns = metadata.getColumns(null, null, null, null);
            while (columns.next()) {
                resultArrayList.add(columns.getString("COLUMN_NAME"));
                resultArrayList.add(columns.getString("TYPE_NAME"));
                resultArrayList.add(columns.getString("TABLE_NAME"));
            }
        } catch (SQLException e) {
            // System.out.println("getColumns failed.");
        }

        colCount = 3;
        resultList = resultArrayList.toArray(new String[0]);
    }

    void setCatalog(String catalog) throws SQLException {
        System.out.println("Try to setCatalog: " + catalog);
        connection.setCatalog(catalog);
        System.out.println("Current catalog: " + connection.getCatalog());
    }

    String[] getResultList() {
        return resultList;
    }

    int getColCount() {
        return colCount;
    }

    boolean clearDatabase() throws SQLException {
        try {
            executeSQL("commit");
        } catch (Exception e) {
        }

        try {
            executeSQL("end");
        } catch (Exception e) {
        }
        
        ResultSet tables = connection.getMetaData().getTables(null, null, null, new String[] { "TABLE" });

        List<String> tablenames = new ArrayList<String>();
        while (tables.next()) {
            tablenames.add(tables.getString("TABLE_NAME"));
        }

        for (String tablename : tablenames) {
            executeSQL("drop table " + tablename);
        }

        return true;
    }

    public void close() throws SQLException {
        if (connection != null) {
            connection.close();
        }
    }

    public static void main(String[] args) throws SQLException, ClassNotFoundException, InterruptedException {
        if (args.length != 4) {
            System.out.println("argument: <jdbcClassName> <dbUri> <username> <password>");
            return ;
        } else {

            long startTime = System.currentTimeMillis();

            JdbcHandler jdbcForCreateDatabase = new JdbcHandler();
            jdbcForCreateDatabase.connect(args[0], args[1], args[2], args[3]);
            jdbcForCreateDatabase.executeSQL("create table x(y int)");
            jdbcForCreateDatabase.clearDatabase();

            System.out.println("Create databases...");

            for (int i = 0; i < 1000; ++ i) {
                jdbcForCreateDatabase.executeSQL("create database dbddd" + Integer.toString(i));
            }

            System.out.println("Databases created.");

            List<Thread> threadPool = new ArrayList<Thread>();

            for (int i = 0; i < 1000; ++ i) {
                final int clientid = i;
                Thread thread = new Thread(() -> {
                    try {
                    JdbcHandler jdbcHandler = new JdbcHandler();
                    jdbcHandler.connect(args[0], args[1], args[2], args[3]);
                    System.out.println(String.format("Client %d is created.", clientid));
                    jdbcHandler.executeSQL("SELECT 1");
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                });
                thread.start();
                threadPool.add(thread);
            }

            for (Thread t : threadPool) {
                t.join();
            }

            // Get the end time
            long endTime = System.currentTimeMillis();

            // Calculate the elapsed time
            long elapsedTime = endTime - startTime;

            // Print the elapsed time
            System.out.println("Elapsed time: " + elapsedTime + " ms");
        }
    }
}
