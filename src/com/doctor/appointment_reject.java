package com.doctor;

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
 * Servlet implementation class appointment_reject
 */
@WebServlet("/appointment_reject")
public class appointment_reject extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public appointment_reject() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doPost(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter pw = response.getWriter();
		HttpSession session = request.getSession(true);
		String Doctor_Email_ID = (String) session.getAttribute("D_Email_Id");
		String D_ID = request.getParameter("D_id");
		String Doctor_info=request.getParameter("Doctor_info");

		try {
			Connection conn = Dbconn.conn();
			Statement st = conn.createStatement();
			String Patient_Status = "Reject";
			

			if(Doctor_info.equals("1")&& Doctor_info.equals("2"))
			{
				st.executeUpdate("update tbl_book_appointment_disease set Patient_Status='"
						+ Patient_Status
						+ "' where D_ID='"
						+ D_ID
						+ "' and Doctor_Email_ID='" + Doctor_Email_ID + "'");
				///
				st.executeUpdate("update tbl_book_appointment set Patient_Status='"
						+ Patient_Status
						+ "' where D_ID='"
						+ D_ID
						+ "' and Doctor_Email_ID='" + Doctor_Email_ID + "'");
				
			}
			else if(Doctor_info.equals("1"))
			{
				st.executeUpdate("update tbl_book_appointment_disease set Patient_Status='"
						+ Patient_Status
						+ "' where D_ID='"
						+ D_ID
						+ "' and Doctor_Email_ID='" + Doctor_Email_ID + "'");
				Statement sts=conn.createStatement();
				ResultSet rs=sts.executeQuery("select * from tbl_book_appointment_disease where D_ID='"
						+ D_ID
						+ "' and Doctor_Email_ID='" + Doctor_Email_ID + "'");
				if(rs.next())
				{
					String toEmail=rs.getString("Patient_Email_ID");
					String msg="Your Appointment"+Patient_Status;
					email.appointment_reject_mail(msg,toEmail);
				}
				
			}
			else if(Doctor_info.equals("2"))
			{
				st.executeUpdate("update tbl_book_appointment set Patient_Status='"
						+ Patient_Status
						+ "' where B_ID='"
						+ D_ID
						+ "' and Doctor_Email_ID='" + Doctor_Email_ID + "'");
				Statement sts=conn.createStatement();
				ResultSet rs=sts.executeQuery("select * from tbl_book_appointment where B_ID='"
						+ D_ID
						+ "' and Doctor_Email_ID='" + Doctor_Email_ID + "'");
				if(rs.next())
				{
					String toEmail=rs.getString("Patient_Email_ID");
					String msg="Your Appointment"+Patient_Status;
					email.appointment_reject_mail(msg,toEmail);
				}
				
			}
			
			
			
			pw.println("<script> alert('Patient Appointment Reject Successfully');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/Doctor_HomePage.jsp");
			rd.include(request, response);

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
