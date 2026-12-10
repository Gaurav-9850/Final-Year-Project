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

/**
 * Servlet implementation class loginpage
 */
@WebServlet("/loginpage")
public class loginpage extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public loginpage() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();

		HttpSession session = request.getSession();
		session.invalidate();

		out.println("<script type=\"text/javascript\">");
		out.println("alert('You are successfully logged out!');");
		out.println("</script>");
		request.getRequestDispatcher("LoginPage.jsp")
				.include(request, response);
		out.close();
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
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
				ResultSet rs = st1
						.executeQuery("select * from tblregister where Email_Id='"
								+ emailid + "' and Password='" + password + "'");
				if (rs.next()) {
					session.setAttribute("pid", rs.getString("pid"));
					session.setAttribute("Email_Id", rs.getString("Email_Id"));
					session.setAttribute("Full_Name", rs.getString("Full_Name"));
					session.setAttribute("Mobile", rs.getString("Mobile"));
					 session.setAttribute("Address",rs.getString("Address"));
					pw.println("<script> alert(' Login Patient Successfully');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/PatientHomePage.jsp");
					rd.include(request, response);
				} else {
					pw.println("<script> alert(' Wromg Email id and Password');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/LoginPage.jsp");
					rd.include(request, response);
				}
			} else if (role.contains("Hospital")) {
				ResultSet rs = st1
						.executeQuery("select * from tblhospitalregister where Email_Id='"
								+ emailid + "'and  Password='" + password + "'");
				if (rs.next()) {
					// session.setAttribute("Cuserid", userid);
					session.setAttribute("H_Email_Id", rs.getString("Email_Id"));
					session.setAttribute("Address", rs.getString("Address"));
					session.setAttribute("H_Full_Name",
							rs.getString("Full_Name"));
					pw.println("<script> alert(' Login Hospital Successfully');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/HospitalHomePage.jsp");
					rd.include(request, response);
				} else {
					pw.println("<script> alert(' Wromg Email id and Password');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/LoginPage.jsp");
					rd.include(request, response);
				}
			} else if (role.contains("Doctor")) {
				ResultSet rs = st1
						.executeQuery("select * from tbl_hospital_doctor_info where Doctor_Email_ID='"
								+ emailid
								+ "'and  Doctor_Password='"
								+ password + "'");
				if (rs.next()) {
					// session.setAttribute("Cuserid", userid);
					session.setAttribute("D_Email_Id",
							rs.getString("doctor_Email_Id"));
					session.setAttribute("Doctor_Full_Name",
							rs.getString("Doctor_Full_Name"));
					session.setAttribute("Doctor_Department",
							rs.getString("Doctor_Department"));
					session.setAttribute("Doctor_Disease_Name",
							rs.getString("Doctor_Disease_Name"));
					pw.println("<script> alert(' Login Doctor Successfully');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/Doctor_HomePage.jsp");
					rd.include(request, response);
				} else {
					pw.println("<script> alert(' Wromg Email id and Password');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/LoginPage.jsp");
					rd.include(request, response);
				}
			} else if (role.contains("Insurance")) {
				ResultSet rs = st1
						.executeQuery("select * from tbl_insuranceregister where Email_Id='"
								+ emailid + "' and Password='" + password + "'");
				if (rs.next()) {
					session.setAttribute("pid", rs.getString("pid"));
					session.setAttribute("IEmail_Id", rs.getString("Email_Id"));
					session.setAttribute("IFull_Name", rs.getString("Full_Name"));
					session.setAttribute("IMobile", rs.getString("Mobile"));
					 session.setAttribute("IAddress",rs.getString("Address"));
					pw.println("<script> alert(' Login Insurance Successfully');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/InsuranceHomePage.jsp");
					rd.include(request, response);
				} else {
					pw.println("<script> alert(' Wromg Email id and Password');</script>");
					RequestDispatcher rd = request
							.getRequestDispatcher("/LoginPage.jsp");
					rd.include(request, response);
				}
			}

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
