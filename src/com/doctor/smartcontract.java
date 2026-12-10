package com.doctor;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import com.connection.Dbconn;
import com.connection.email;

public class smartcontract {

	public static StringBuilder sb=new StringBuilder();
	
	public static void smart_process(String Patient_Email_ID, String smart_contact_ID,String Policy_No,String Policy_Tenue,String Policy_Amount,String Start_Date,String End_Date,String D_Disease)
	{
		Policy_No_process(Patient_Email_ID, smart_contact_ID,Policy_No);
		Policy_Tenue_process(Patient_Email_ID, smart_contact_ID,Policy_Tenue);
		Policy_Amount_process(Patient_Email_ID, smart_contact_ID,Policy_Amount);
		Start_Date_process(Patient_Email_ID, smart_contact_ID,Start_Date);
		End_Date_process(Patient_Email_ID, smart_contact_ID,End_Date);
		D_Disease_process(Patient_Email_ID, smart_contact_ID,D_Disease);
		
		email.mailsend(sb.toString(),Patient_Email_ID);
	}
	
	public static void Policy_No_process(String Patient_Email_ID, String smart_contact_ID,String Policy_No)
	{
		Connection con;
		try {
			con = Dbconn.conn();
		
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery("select * from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"' and smart_contact_ID='"+smart_contact_ID+"'");
		if(rs.next())
		{
			String dbPolicy_No=rs.getString("Policy_No");
			if(dbPolicy_No.equals(Policy_No))
			{
				String msg="Policy No Number Match";
				sb.append(msg).append("\n");
			}
			else
			{
				String msg="Policy No Number Not Match";
				sb.append(msg).append("\n");
			}
		}
		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	public static void Policy_Tenue_process(String Patient_Email_ID, String smart_contact_ID,String Policy_Tenue)
	{
		Connection con;
		try {
			con = Dbconn.conn();
		
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery("select * from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"' and smart_contact_ID='"+smart_contact_ID+"'");
		if(rs.next())
		{
			String dbPolicy_Tenue=rs.getString("Policy_Tenue");
			if(dbPolicy_Tenue.equals(Policy_Tenue))
			{
				String msg="Policy Tenue Match";
				sb.append(msg).append("\n");
			}
			else
			{
				String msg="Policy Tenue Not Match";
				sb.append(msg).append("\n");
			}
		}
		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	public static void Policy_Amount_process(String Patient_Email_ID, String smart_contact_ID,String Policy_Amount)
	{Connection con;
	try {
		con = Dbconn.conn();
	
	Statement st=con.createStatement();
	ResultSet rs=st.executeQuery("select * from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"' and smart_contact_ID='"+smart_contact_ID+"'");
	if(rs.next())
	{
		String dbPolicy_Amount =rs.getString("Policy_Amount");
		int dbPolicy_bill=Integer.valueOf(dbPolicy_Amount);
		int nPolicy_Amount=Integer.valueOf(Policy_Amount);
		if(nPolicy_Amount<=dbPolicy_bill)
		{
			String msg="Policy Amount Match";
			sb.append(msg).append("\n");
		}
		else
		{
			String msg="Policy Amount Not Match";
			sb.append(msg).append("\n");
		}
	}
	
	} catch (Exception e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
		
	}
	public static void Start_Date_process(String Patient_Email_ID, String smart_contact_ID,String Start_Date)
	{
		Connection con;
		try {
			con = Dbconn.conn();
		
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery("select * from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"' and smart_contact_ID='"+smart_contact_ID+"'");
		if(rs.next())
		{
			String dbStart_Date=rs.getString("Start_Date");
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
	        LocalDate startDate1 = LocalDate.parse(dbStart_Date, formatter);
	        LocalDate startDate2 = LocalDate.parse(Start_Date, formatter);

	        if (startDate1.isBefore(startDate2)||startDate1.isAfter(startDate2)) {
	        	String msg="Start Date Not Match";
				sb.append(msg).append("\n");
	        }  else {
	        	String msg="Start Date Match";
				sb.append(msg).append("\n");
	        }
			
		}
		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	public static void End_Date_process(String Patient_Email_ID, String smart_contact_ID,String End_Date)
	{
		Connection con;
		try {
			con = Dbconn.conn();
		
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery("select * from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"' and smart_contact_ID='"+smart_contact_ID+"'");
		if(rs.next())
		{
			String dbEnd_Date=rs.getString("End_Date");
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
	        LocalDate startDate1 = LocalDate.parse(dbEnd_Date, formatter);
	        LocalDate startDate2 = LocalDate.parse(End_Date, formatter);

	        if (startDate1.isBefore(startDate2)||startDate1.isAfter(startDate2)) {
	        	String msg="End Date Not Match";
				sb.append(msg).append("\n");
	        }  else {
	        	String msg="End Date Match";
				sb.append(msg).append("\n");
	        }
			
		}
		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	public static void D_Disease_process(String Patient_Email_ID, String smart_contact_ID,String D_Disease)
	{
		Connection con;
		try {
			con = Dbconn.conn();
		
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery("select * from tblinfoinsurance where PatientEmail='"+Patient_Email_ID+"' and smart_contact_ID='"+smart_contact_ID+"'");
		if(rs.next())
		{
			String dbDisease=rs.getString("Disease_Name");
			if(dbDisease.equals(D_Disease))
			{
				String msg="Disease Name Match";
				sb.append(msg).append("\n");
			}
			else
			{
				String msg="Disease Name Not Match";
				sb.append(msg).append("\n");
			}
		}
		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public static void main(String[] args) {
		// TODO Auto-generated method stub

	}

}
