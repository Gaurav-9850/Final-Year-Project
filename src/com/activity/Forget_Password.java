package com.activity;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.connection.Dbconn;
import com.connection.email;

/**
 * Servlet implementation class Forget_Password
 */
@WebServlet("/Forget_Password")
public class Forget_Password extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Forget_Password() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter pw = response.getWriter();
		HttpSession session = request.getSession(true);
		String role = request.getParameter("role");
		String emailid = request.getParameter("email");
		String password = request.getParameter("password");
		try {
			Connection conn = Dbconn.conn();
			Statement st = conn.createStatement();
			Statement st1 = conn.createStatement();

			if (role.contains("User")) {
				
				ResultSet rs=st1.executeQuery("select * from tblregister where Email_Id='"
						+ emailid + "'");
				if(rs.next())
				{
					String Password=rs.getString("Password");
					email.Forgot_Password_mail(Password,emailid,role);
				}
//				st1.executeUpdate("update tblregister set Password='" + password + "' where Email_Id='"
//						+ emailid + "'");
			pw.println("<script> alert('Successfully Mail sent');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/LoginPage.jsp");
			rd.include(request, response);
			} else if (role.contains("Hospital")) {
				ResultSet rs=st1.executeQuery("select * from tblhospitalregister where Email_Id='"
						+ emailid + "'");
				if(rs.next())
				{
					String Password=rs.getString("Password");
					email.Forgot_Password_mail(Password,emailid,role);
				}
//				st1.executeUpdate("update tblhospitalregister set Password='" + password + "' where Email_Id='"
//						+ emailid + "'");
			pw.println("<script> alert('Successfully Mail sent');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/LoginPage.jsp");
			rd.include(request, response);
			} else if (role.contains("Doctor")) {
				ResultSet rs=st1.executeQuery("select * from tbl_hospital_doctor_info where Doctor_Email_ID='"
						+ emailid + "'");
				if(rs.next())
				{
					String Password=rs.getString("Doctor_Password");
					email.Forgot_Password_mail(Password,emailid,role);
				}
//				st1.executeUpdate("update tbl_hospital_doctor_info set Password='" + password + "' where Email_Id='"
//						+ emailid + "'");
			pw.println("<script> alert('Successfully Mail sent');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/LoginPage.jsp");
			rd.include(request, response);
			} else if (role.contains("Insurance")) {
								
				ResultSet rs=st1.executeQuery("select * from tbl_insuranceregister where Email_Id='"
						+ emailid + "'");
				if(rs.next())
				{
					String Password=rs.getString("Password");
					email.Forgot_Password_mail(Password,emailid,role);
				}
//				st1.executeUpdate("update tbl_insuranceregister set Password='" + password + "' where Email_Id='"
//								+ emailid + "'");
					pw.println("<script> alert('Successfully Mail sent');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/LoginPage.jsp");
					rd.include(request, response);
				
			}

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
