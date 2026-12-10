package com.Patient;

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

/**
 * Servlet implementation class disease_book_appointment
 */
@WebServlet("/disease_book_appointment")
public class disease_book_appointment extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public disease_book_appointment() {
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
		String Patient_Name = (String) session.getAttribute("Full_Name");
		String Patient_Email_ID = (String) session.getAttribute("Email_Id");
		String Patient_Mobile_No = (String) session.getAttribute("Mobile");
		String Patient_Address = (String) session.getAttribute("Address");

		String Hospital_Email_ID = request.getParameter("Did");
		String D_name = request.getParameter("D_name");// Doctor_Full_Name
		String D_email_id = request.getParameter("D_email_id");// Doctor_Email_ID
		String D_mobile_no = request.getParameter("D_mobile_no");// Doctor_Mobile_No
		String D_address = request.getParameter("D_Address");
		String H_Name = request.getParameter("H_Name");
		String D_Disease =(String) session.getAttribute("Disease");
		String D_Qualifications = request
				.getParameter("D_Doctor_Qualifications");

		String D_Date = request.getParameter("D_Joining");
		String D_Time = request.getParameter("D_Time");

		
		String Policy_No=request.getParameter("Policy_No");
		String Policy_Tenue=request.getParameter("Policy_Tenue");
		String Policy_Amount=request.getParameter("Policy_Amount");
		String Start_Date=request.getParameter("Start_Date");
		String End_Date=request.getParameter("End_Date");
		String Disease_Name=request.getParameter("Disease_Name");
		int flag = 0;
		try {
			Connection conn = Dbconn.conn();
			Statement st = conn.createStatement();
			Statement st1 = conn.createStatement();
			Statement st2 = conn.createStatement();
			int Did = 0;
			int insuranceid = 0;

			ResultSet rs = st1
					.executeQuery("select cid from smart_contact where PatientEmail='"+Patient_Email_ID+"' order by cid desc limit 1");
			if (rs.next()) {
				Did = rs.getInt(1);

			}
			ResultSet rs2 = st2
					.executeQuery("select T_ID from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"'  order by T_ID desc limit 1");
			if (rs2.next()) {
				insuranceid = rs2.getInt(1);

			}
String Patient_Status="Send";
			st.executeUpdate("insert into tbl_book_appointment_disease(Hospital_Email_ID,Doctor_Full_Name,Doctor_Email_ID,Doctor_Mobile_No,Hospital_Name,Doctor_Address,D_Disease,Doctor_Qualifications,Doctor_Appointment_Date,Doctor_Appointment_Time,Patient_Email_ID,Patient_Name,Patient_Mobile_No,Patient_Address,Patient_Status,Policy_No,Policy_Tenue,Policy_Amount,Start_Date,End_Date,smart_contact_ID,Disease_Name) values('"
					+ Hospital_Email_ID
					+ "','"
					+ D_name
					+ "','"
					+ D_email_id
					+ "','"
					+ D_mobile_no
					+ "','"
					+ H_Name
					+ "','"
					+ D_address
					+ "','"
					+ D_Disease
					+ "','"
					+ D_Qualifications
					+ "','"
					+ D_Date
					+ "','"
					+ D_Time
					+ "','"
					+ Patient_Email_ID
					+ "','"
					+ Patient_Name
					+ "','"
					+ Patient_Mobile_No
					+ "','"
					+ Patient_Address + "','"+Patient_Status+"','"+Policy_No+"','"+Policy_Tenue+"','"+Policy_Amount+"','"+Start_Date+"','"+End_Date+"','"+Did+"','"+Disease_Name+"')");

			pw.println("<script> alert('Patient Book Appointment Successfully');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/PatientHomePage.jsp");
			rd.include(request, response);

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
