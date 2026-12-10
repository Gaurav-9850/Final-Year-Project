package com.insurance;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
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

/**
 * Servlet implementation class infoinsurance_info
 */
@WebServlet("/infoinsurance_info")
public class infoinsurance_info extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public infoinsurance_info() {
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
		HttpSession session = request.getSession(false);
		String[] id = request.getParameterValues("Checkbox");
		String PatientName=(String)session.getAttribute("Full_Name");
		String PatientEmail=(String)session.getAttribute("Email_Id");
		try {
			Connection con = Dbconn.conn();
			for (String s : id) {
				
				
				Statement st = con.createStatement();
				String query1 = "select * from tblinfoinsurance where T_ID='"+ s + "'";
				System.out.println(query1);
				ResultSet rs1 = st.executeQuery(query1);
				if(rs1.next()) {
					
				String pn=rs1.getString("PatientName");
				String PEmail=rs1.getString("PatientEmail");
				String cn=rs1.getString("Company_Name");
				String mn=rs1.getString("Mobile_Number");
				String wb=rs1.getString("Web_Site");
				String add=rs1.getString("Address");
				String Policy_No=rs1.getString("Policy_No");
				String pname=rs1.getString("Policy_Name");
				String Policy_Tenue=rs1.getString("Policy_Tenue");
				String pre=rs1.getString("Base_Premium");
				String ci=rs1.getString("Coverage_Info");
				String Policy_Amount=rs1.getString("Policy_Amount");
				String ce=rs1.getString("Email_IDs");
				String Start_Date=rs1.getString("Start_Date");
				String End_Date=rs1.getString("End_Date");
				String Disease_Name=rs1.getString("Disease_Name");
				String smart_contact_ID=rs1.getString("smart_contact_ID");
				
				String data=Policy_Amount+"#"+PatientEmail+"#"+cn+"#"+mn+"#"+wb+"#"+add+"#"+Policy_No+"#"+pname+"#"+Policy_Tenue+"#"+pre+"#"+ci+"#"+PEmail+"#"+ce;
				String Patient_Status = "Accept";
			//	ptop.ptopverify(4, data);
				HashGeneratorUtils generatorUtils=new HashGeneratorUtils();
				String smart=PEmail+"#"+Policy_No+"#"+Policy_Tenue+"#"+Policy_Amount+"#"+Start_Date+"#"+End_Date+"#"+Disease_Name;
				String SHA_Values=generatorUtils.generateSHA256(smart);
//				String SHA_Values=Block.hash;
				st.executeUpdate("update tblinfoinsurance set Patient_Status='"
						+ Patient_Status
						+ "',SHA_Values='"+SHA_Values+"' where T_ID='"+ s + "'");
				System.out.println("SID="+smart_contact_ID);
				st.executeUpdate("update smart_contact set Block_Values='"+SHA_Values+"' where PatientEmail='"+ PEmail + "' and cid='"+smart_contact_ID+"'");
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		pw.println("<html><script>alert('Insurance Save Successfully');</script><body>");
		pw.println("");
		pw.println("</body></html>");
		RequestDispatcher rd = request.getRequestDispatcher("/I_ShowInsurancePatient.jsp");
		rd.include(request, response);
	}

}
