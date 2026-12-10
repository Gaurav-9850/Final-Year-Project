package com.Patient;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.connection.Dbconn;

/**
 * Servlet implementation class InfoInsurance
 */
@WebServlet("/InfoInsurance")
public class InfoInsurance extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public InfoInsurance() {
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
		HttpSession session = request.getSession(false);
		String[] id = request.getParameterValues("Checkbox");
		String PatientName = (String) session.getAttribute("Full_Name");
		String PatientEmail = (String) session.getAttribute("Email_Id");
		try {
			Connection con = Dbconn.conn();
			for (String s : id) {

				Statement st = con.createStatement();
				Statement st1 = con.createStatement();
				int Did = 0;

				ResultSet rs = st1
						.executeQuery("select * from smart_contact order by cid desc limit 1");
				if (rs.next()) {
					Did = rs.getInt(1) + 1;

				}
				else
				{
					Did=1;
				}
				System.out.println("SC"+Did);
				String query1 = "select * from tblinsurance_details where T_ID='"
						+ s + "'";
				System.out.println(query1);
				ResultSet rs1 = st.executeQuery(query1);
				if (rs1.next()) {

					int Policy_Tenue = rs1.getInt("Policy_Tenue");
					LocalDate startDate = LocalDate.now();

					// Add the contract duration
					LocalDate endDate = startDate.plusYears(Policy_Tenue);

					// Format the date for display
					DateTimeFormatter formatter = DateTimeFormatter
							.ofPattern("yyyy-MM-dd");
					String CstartDate = startDate.format(formatter);
					String nextendDate = endDate.format(formatter);

					PreparedStatement p1;
					String sql = "insert into tblinfoinsurance(PatientName,PatientEmail,Company_Name,Mobile_Number,Web_Site,Address,Policy_No,Policy_Name,Policy_Tenue,Base_Premium,Coverage_Info,Policy_Amount,Email_IDs,Disease_Name,Start_Date,End_Date,smart_contact_ID) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
					p1 = (PreparedStatement) con.prepareStatement(sql);
					p1.setString(1, PatientName);
					p1.setString(2, PatientEmail);
					p1.setString(3, rs1.getString("CName"));
					p1.setString(4, rs1.getString("Mobile_Number"));
					p1.setString(5, rs1.getString("Web_Site"));
					p1.setString(6, rs1.getString("Address"));

					p1.setString(7, rs1.getString("Policy_No"));
					p1.setString(8, rs1.getString("Policy_Name"));
					p1.setString(9, rs1.getString("Policy_Tenue"));
					p1.setString(10, rs1.getString("Base_Premium"));
					p1.setString(11, rs1.getString("Coverage_Info"));
					p1.setString(12, rs1.getString("Policy_Amount"));
					p1.setString(13, rs1.getString("Email_IDs"));
					p1.setString(14, rs1.getString("Disease_Name"));
					p1.setString(15, CstartDate);
					p1.setString(16, nextendDate);
					p1.setString(17, String.valueOf(Did));
					p1.executeUpdate();
					
					String Block_Values = "0";
					String infoinsurance_ID="0";
					st.executeUpdate("insert into smart_contact(PatientEmail,Block_Values,infoinsurance_ID) values('"
							+ PatientEmail + "','" + Block_Values + "','"+infoinsurance_ID+"')");
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		pw.println("<html><script>alert('Insurance Save Successfully');</script><body>");
		pw.println("");
		pw.println("</body></html>");
		RequestDispatcher rd = request
				.getRequestDispatcher("/P_ShowInsurancePatient.jsp");
		rd.include(request, response);
	}

}
