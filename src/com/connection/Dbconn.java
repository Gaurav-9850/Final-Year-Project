package com.connection;

import java.sql.*;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
public class Dbconn {
	
    public Dbconn() throws SQLException {
        //initComponents();
        //Connection con;

    }

    public static Connection conn() throws Exception {
       Connection con;
         Class.forName("com.mysql.jdbc.Driver");
          con=DriverManager.getConnection("jdbc:mysql://localhost:3306/26_health_care_system", "root", "admin");
        
        return (con);

    }

    public static int dateprcoess(int day, int month, int year)
    {
    	
    int msg=0;
    	
        	if (isValidDate(day, month, year)) {
            LocalDate currentDate = LocalDate.of(year, month, day);
            LocalDate previousYearDate = currentDate.minusYears(1);
            msg=1;//Valid Date
            
        } else {
        	msg=2;//Invalid Date!
        }
        	return msg;
    }
    public static boolean isValidDate(int day, int month, int year) {
        try {
            LocalDate.of(year, month, day);  // Check if the date is valid
            return true;
        } catch (Exception e) {
            return false;  // Invalid date
        }
    }
    public static void main(String[] args) {
       
    }

}
