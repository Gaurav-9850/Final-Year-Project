package com.hospital;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.connection.Dbconn;

/**
 * Servlet implementation class Add_Doctor_Info
 */
@WebServlet("/Add_Doctor_Info")
public class Add_Doctor_Info extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Add_Doctor_Info() {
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
		String hospitalname = (String) session.getAttribute("H_Full_Name");
		String hospitalemail = (String) session.getAttribute("H_Email_Id");
		String id = request.getParameter("id");
		String D_name = request.getParameter("D_name");
		String D_email_id = request.getParameter("D_email_id");
		String D_mobile_no = request.getParameter("D_mobile_no");
		String D_address = request.getParameter("D_address");
		String D_password = request.getParameter("D_password");
		String D_Qualifications = request.getParameter("D_Qualifications");
		String D_Gender = request.getParameter("D_Gender");
		String D_Experience = request.getParameter("D_Experience");
		String D_Joining = request.getParameter("D_Joining");
		String D_Department = request.getParameter("D_Department");
		String D_Disease = request.getParameter("D_Disease");

		int flag = 0;
		try {
			Connection conn = Dbconn.conn();
			Statement st = conn.createStatement();

			st.executeUpdate("insert into tbl_hospital_doctor_info(Doctor_Full_Name,Doctor_Email_ID,Doctor_Mobile_No,Doctor_Address,Doctor_Password,Doctor_Qualifications,Doctor_Gender,Doctor_Experience,Doctor_Joining,Doctor_Department,Doctor_Disease_Name,Hospital_Email_ID) values('"
					+ D_name
					+ "','"
					+ D_email_id
					+ "','"
					+ D_mobile_no
					+ "','"
					+ D_address
					+ "','"
					+ D_password+ "','"+D_Qualifications+"','"+D_Gender+"','"+D_Experience+"','"+D_Joining+"','"+D_Department+"','"+D_Disease+"','"+hospitalemail+"')");
			
			pw.println("<script> alert(' Add Doctor Successfully');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/HospitalHomePage.jsp");
			rd.include(request, response);

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
