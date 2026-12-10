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
import com.mysql.jdbc.PreparedStatement;

/**
 * Servlet implementation class rating_page
 */
@WebServlet("/rating_page")
public class rating_page extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public rating_page() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		PrintWriter pw = response.getWriter();
		HttpSession session = request.getSession(true);
		String Patient_Name = (String) session.getAttribute("Full_Name");
		String Patient_Email_ID = (String) session.getAttribute("Email_Id");
		String Patient_Mobile_No = (String) session.getAttribute("Mobile");
		String Patient_Address = (String) session.getAttribute("Address");
		String rating = request.getParameter("star");
		int r = Integer.parseInt(rating);
		if (r == 5) {
			rating = "1";
		} else if (r == 4) {
			rating = "2";

		} else if (r == 3) {
			rating = "3";
		} else if (r == 2) {
			rating = "4";
		} else if (r == 1) {
			rating = "5";
		}
		String Doctor_Email_ID = "";
		String Doctor_Full_Name = "";
		String Hospital_Email_ID = "";
		String D_ID = request.getParameter("D_ID");
		try {

			int i = 0;
			Connection con;
			con = Dbconn.conn();

			Statement ostRegister = con.createStatement();
			Statement ss = con.createStatement();
			Statement ss1 = con.createStatement();
			ResultSet rs = ss1
					.executeQuery("select * from tbl_hospital_doctor_info where D_ID='"
							+ D_ID + "'");
			if (rs.next()) {
				Doctor_Email_ID = rs.getString("Doctor_Email_ID");
				Doctor_Full_Name = rs.getString("Doctor_Full_Name");
				Hospital_Email_ID = rs.getString("Hospital_Email_ID");
			}

			ResultSet orsLogin;
			orsLogin = ostRegister
					.executeQuery("select * from tblrating where Patient_Email_ID='"
							+ Patient_Email_ID + "'");
			if (orsLogin.next()) {
				ss.executeUpdate("update tblrating set Rating_values='"
						+ rating + "' where Patient_Email_ID='"
							+ Patient_Email_ID + "'");
			} else {
				String sql = "insert into tblrating(Patient_Name,Patient_Email_ID,Patient_Mobile_No,Patient_Address,Doctor_Email_ID,Doctor_Full_Name,Hospital_Email_ID,D_ID,Rating_values) values(?,?,?,?,?,?,?,?,?)";
				PreparedStatement p = (PreparedStatement) con
						.prepareStatement(sql);
				p.setString(1, Patient_Name);
				p.setString(2, Patient_Email_ID);
				p.setString(3, Patient_Mobile_No);
				p.setString(4, Patient_Address);
				p.setString(5, Doctor_Email_ID);
				p.setString(6, Doctor_Full_Name);
				p.setString(7, Hospital_Email_ID);
				p.setString(8, D_ID);
				p.setString(9, rating);

				i = p.executeUpdate();

				if (i != 0) {
					System.out.println("OK ");
				}
			}
			pw.println("<script> alert(' Rating Save Successfuly');</script>");
			
		} catch (Exception exc) {
			System.out.println(exc);
		}
		
		RequestDispatcher rd = request
				.getRequestDispatcher("/PatientHomePage.jsp");
		rd.include(request, response);
	}

}
