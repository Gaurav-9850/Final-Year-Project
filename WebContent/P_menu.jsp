<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<ul class="nav navbar-nav">
							<!-- <li><a href="PatientHomePage.jsp">Home</a></li> -->
							<li><a href="P_ShowInsurancePatient.jsp">Insurance Details</a></li>
							<li><a href="P_Search_Disease_Page.jsp">Search Disease</a></li>
							<li><a href="P_Search_Department_Page.jsp">Search Department</a></li>
						 <li><a href="P_Appointment_Show.jsp">Appointment_Show</a></li>
						 <li><a href="User_Upload_Patient_infoPage.jsp">Upload Report</a></li>
						  <li><a href="User_Documents_Show_Page.jsp">Download Report</a></li>
							<li><a href="loginpage">Logout=><%=session.getAttribute("Full_Name") %></a></li>

						</ul>
</body>
</html>