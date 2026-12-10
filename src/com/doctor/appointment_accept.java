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

import Algorithms.HashGeneratorUtils;
import Blockchain.Block;
import Blockchain.ptop;

import com.connection.Dbconn;
import com.connection.email;

/**
 * Servlet implementation class appointment_accecpt
 */
@WebServlet("/appointment_accept")
public class appointment_accept extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public appointment_accept() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		doPost(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		PrintWriter pw = response.getWriter();
		HttpSession session = request.getSession(true);
		String Doctor_Email_ID = (String) session.getAttribute("D_Email_Id");
		String D_ID = request.getParameter("Did");
		String Doctor_info = request.getParameter("Doctor_info");

		String D_Disease = request.getParameter("D_Disease");
		String temperature = request.getParameter("temperature");
		String Pulse_rate = request.getParameter("Pulse_rate");
		String ECG_values = request.getParameter("ECG_values");
		String Body_Weight = request.getParameter("Body_Weight");
		String Systolic_values = request.getParameter("Systolic_values");
		String Diastolic_values = request.getParameter("Diastolic_values");
		String Bill_Policy_Amount = request.getParameter("Policy_Amount");

		try {
			Connection conn = Dbconn.conn();
			Statement st = conn.createStatement();
			String Patient_Status = "Accept";
			System.out.println(D_ID + "\tDoctor_info=>" + Doctor_info);
			if (Doctor_info.equals("2")) {
				Statement sts = conn.createStatement();
				ResultSet rss = sts
						.executeQuery("select * from tbl_book_appointment where B_ID='"
								+ D_ID
								+ "' and Doctor_Email_ID='"
								+ Doctor_Email_ID + "'");
				if (rss.next()) {
					String Hospital_Email_ID = rss
							.getString("Hospital_Email_ID");
					String Doctor_Full_Name = rss.getString("Doctor_Full_Name");
					String Hospital_Name = rss.getString("Hospital_Name");
					String Patient_Name = rss.getString("Patient_Name");
					String Patient_Email_ID = rss.getString("Patient_Email_ID");

					String Policy_No = rss.getString("Policy_No");
					String Policy_Tenue = rss.getString("Policy_Tenue");
					String Policy_Amount = rss.getString("Policy_Amount");
					String Start_Date = rss.getString("Start_Date");
					String End_Date = rss.getString("End_Date");
					String Disease_Name = rss.getString("Disease_Name");
					String smart_contact_ID = rss.getString("smart_contact_ID");
					String smart = Patient_Email_ID + "#" + Policy_No + "#"
							+ Policy_Tenue + "#" + Policy_Amount + "#"
							+ Start_Date + "#" + End_Date + "#" + Disease_Name;

					HashGeneratorUtils generatorUtils = new HashGeneratorUtils();

					String InDocsmart = Patient_Email_ID + "#" + Policy_No
							+ "#" + Policy_Tenue + "#" + Policy_Amount + "#"
							+ Start_Date + "#" + End_Date + "#" + D_Disease;
					// Insurance to doctor
					String InDocSHA_Values = generatorUtils
							.generateSHA256(InDocsmart);

					// patient to Insurance
					String CSHA_Values = generatorUtils.generateSHA256(smart);

					System.out.println(CSHA_Values);
					Statement st1 = conn.createStatement();
					Statement st2 = conn.createStatement();
					int Did = 0;
					String DBSHA_Values = "";
					ResultSet rs = st1
							.executeQuery("select * from smart_contact where PatientEmail='"
									+ Patient_Email_ID
									+ "' and cid='"
									+ smart_contact_ID + "'");
					if (rs.next()) {
						DBSHA_Values = rs.getString("Block_Values");

						if (DBSHA_Values.equals(CSHA_Values)
								&& DBSHA_Values.equals(InDocSHA_Values)) {

							int dbamount = 0;
							ResultSet rs1 = st2
									.executeQuery("select * from tblinfoinsurance where SHA_Values='"
											+ DBSHA_Values + "'");
							if (rs1.next()) {
								dbamount = rs1.getInt("Policy_Amount");
							}
							int Bill_Amount = Integer
									.valueOf(Bill_Policy_Amount);
							if (Bill_Amount<=dbamount) {
								String data = Hospital_Email_ID + "#"
										+ Doctor_Full_Name + "#"
										+ Hospital_Name + "#" + Patient_Name
										+ "#" + Patient_Email_ID;
								 ptop.ptopverify(4, data);
								String SHA_Values = Block.hash;
								st.executeUpdate("update tbl_book_appointment set Patient_Status='"
										+ Patient_Status
										+ "',SHA_Values='"
										+ SHA_Values
										+ "',temperature='"+temperature+"',Pulse_rate='"+Pulse_rate+"',ECG_values='"+ECG_values+"',Body_Weight='"+Body_Weight+"',Systolic_values='"+Systolic_values+"',Diastolic_values='"+Diastolic_values+"',Bill_Policy_Amount='"+Bill_Policy_Amount+"',Doctor_Disease='"+D_Disease+"' where B_ID='"
										+ D_ID
										+ "' and Doctor_Email_ID='"
										+ Doctor_Email_ID + "'");
								System.out.println("Same");
								pw.println("<script> alert('Patient Appointment Accept Successfully');</script>");
							}
							else
							{
								int bill=Bill_Amount-dbamount;
								String msg="Remaining Bill Amount Pay"+bill;
								email.appointment_bill_mail(msg, Patient_Email_ID);
								pw.println("<script> alert('Remaining Bill Amount Pay');</script>");
							}

						} else {
							System.out.println("Not Same");
							smartcontract.smart_process(Patient_Email_ID,smart_contact_ID,Policy_No,Policy_Tenue,Policy_Amount,Start_Date,End_Date,D_Disease);
							pw.println("<script> alert('Access Denied');</script>");
						}
					}
				}
			} else {
				Statement sts = conn.createStatement();
				ResultSet rss = sts
						.executeQuery("select * from tbl_book_appointment_disease where D_ID='"
								+ D_ID
								+ "' and Doctor_Email_ID='"
								+ Doctor_Email_ID + "'");
				if (rss.next()) {
					String Hospital_Email_ID = rss
							.getString("Hospital_Email_ID");
					String Doctor_Full_Name = rss.getString("Doctor_Full_Name");
					String Hospital_Name = rss.getString("Hospital_Name");
					String Patient_Name = rss.getString("Patient_Name");
					String Patient_Email_ID = rss.getString("Patient_Email_ID");

					String Policy_No = rss.getString("Policy_No");
					String Policy_Tenue = rss.getString("Policy_Tenue");
					String Policy_Amount = rss.getString("Policy_Amount");
					String Start_Date = rss.getString("Start_Date");
					String End_Date = rss.getString("End_Date");
					String Disease_Name = rss.getString("Disease_Name");
					String smart_contact_ID = rss.getString("smart_contact_ID");
					String smart = Patient_Email_ID + "#" + Policy_No + "#"
							+ Policy_Tenue + "#" + Policy_Amount + "#"
							+ Start_Date + "#" + End_Date + "#" + Disease_Name;
					HashGeneratorUtils generatorUtils = new HashGeneratorUtils();
					String InDocsmart = Patient_Email_ID + "#" + Policy_No
							+ "#" + Policy_Tenue + "#" + Policy_Amount + "#"
							+ Start_Date + "#" + End_Date + "#" + D_Disease;
					// Insurance to doctor
					String InDocSHA_Values = generatorUtils
							.generateSHA256(InDocsmart);
					// patient to Insurance
					String CSHA_Values = generatorUtils.generateSHA256(smart);
					System.out.println(smart_contact_ID+"Data=>"+InDocsmart+"Sha=>"+CSHA_Values);
					Statement st1 = conn.createStatement();
					int Did = 0;
					String DBSHA_Values = "";
					ResultSet rs = st1
							.executeQuery("select * from smart_contact where PatientEmail='"
									+ Patient_Email_ID
									+ "' and cid='"
									+ smart_contact_ID + "'");
					if (rs.next()) {
						DBSHA_Values = rs.getString("Block_Values");

						if (DBSHA_Values.equals(CSHA_Values)
								&& DBSHA_Values.equals(InDocSHA_Values)) {
							int dbamount = 0;
							Statement st2=conn.createStatement();
							ResultSet rs1 = st2
									.executeQuery("select * from tblinfoinsurance where SHA_Values='"
											+ DBSHA_Values + "'");
							if (rs1.next()) {
								dbamount = rs1.getInt("Policy_Amount");
							}
							int Bill_Amount = Integer
									.valueOf(Bill_Policy_Amount);
							if (Bill_Amount<=dbamount) {
							String data = Hospital_Email_ID + "#"
									+ Doctor_Full_Name + "#" + Hospital_Name
									+ "#" + Patient_Name + "#"
									+ Patient_Email_ID;
							// ptop.ptopverify(4, data);
							String SHA_Values = Block.hash;

							st.executeUpdate("update tbl_book_appointment_disease set Patient_Status='"
									+ Patient_Status
									+ "',SHA_Values='"
									+ SHA_Values
									+ "',temperature='"+temperature+"',Pulse_rate='"+Pulse_rate+"',ECG_values='"+ECG_values+"',Body_Weight='"+Body_Weight+"',Systolic_values='"+Systolic_values+"',Diastolic_values='"+Diastolic_values+"',Bill_Policy_Amount='"+Bill_Policy_Amount+"',Doctor_Disease='"+D_Disease+"' where D_ID='"
									+ D_ID
									+ "' and Doctor_Email_ID='"
									+ Doctor_Email_ID + "'");

							System.out.println("Same");

							pw.println("<script> alert('Patient Appointment Accept Successfully');</script>");
							}
							else
							{
								
								int bill=Bill_Amount-dbamount;
								String msg="Remaining Bill Amount Pay"+bill;
								email.appointment_bill_mail(msg, Patient_Email_ID);
								pw.println("<script> alert('Remaining Bill Amount Pay');</script>");
							}

						} else {
							System.out.println("Not Same");
							smartcontract.smart_process(Patient_Email_ID,smart_contact_ID,Policy_No,Policy_Tenue,Policy_Amount,Start_Date,End_Date,D_Disease);
							
							pw.println("<script> alert('Insurance Claim Expired');</script>");
						}
					}
				}
			}

			RequestDispatcher rd = request
					.getRequestDispatcher("/Doctor_HomePage.jsp");
			rd.include(request, response);

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
