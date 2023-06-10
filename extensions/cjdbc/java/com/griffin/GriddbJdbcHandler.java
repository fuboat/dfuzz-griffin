package com.griffin;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class GriddbJdbcHandler extends JdbcHandler {
    @Override
    boolean clearDatabase() throws SQLException {
        try { executeSQL("commit"); } catch (Exception e) {}
        try { executeSQL("end"); } catch (Exception e) {}
        
        // list all tables

        ResultSet tables = connection.getMetaData().getTables(null, null, null, new String[] { "TABLE" });
        List<String> tablenames = new ArrayList<String>();
        while (tables.next()) {
            tablenames.add(tables.getString("TABLE_NAME"));
        }

        // remove all tables
        for (String tablename : tablenames) {
            executeSQL("drop table " + tablename);
        }

        executeSQL("create table resetcheck(x int)");

        return true;
    }
}
