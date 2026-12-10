<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"%>
<%@page import="com.connection.*"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>

<!DOCTYPE html>
<html lang="en">
<!-- Basic -->
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<!-- Mobile Metas -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="viewport" content="initial-scale=1, maximum-scale=1">
<!-- Site Metas -->
<title>Life Care - Responsive HTML5 Multi Page Template</title>
<meta name="keywords" content="">
<meta name="description" content="">
<meta name="author" content="">
<!-- Site Icons -->
<link rel="shortcut icon" href="images/fevicon.ico.png"
	type="image/x-icon" />
<link rel="apple-touch-icon" href="images/apple-touch-icon.png">
<!-- Bootstrap CSS -->
<link rel="stylesheet" href="css/bootstrap.min.css">
<!-- Site CSS -->
<link rel="stylesheet" href="style.css">
<!-- Colors CSS -->
<link rel="stylesheet" href="css/colors.css">
<!-- ALL VERSION CSS -->
<link rel="stylesheet" href="css/versions.css">
<!-- Responsive CSS -->
<link rel="stylesheet" href="css/responsive.css">
<!-- Custom CSS -->
<link rel="stylesheet" href="css/custom.css">
<!-- Modernizer for Portfolio -->
<script src="js/modernizer.js"></script>
<!-- [if lt IE 9] -->
</head>
<body class="clinic_version">
	<!-- LOADER -->
	<div id="preloader">
		<img class="preloader" src="images/loaders/heart-loading2.gif" alt="">
	</div>
	<!-- END LOADER -->
	<header>
		<div class="header-top wow fadeIn">
			<div class="container">
				<a class="navbar-brand" href="index.html"><img
					src="images/logo.png" alt="image"></a>

			</div>
		</div>
		<div class="header-bottom wow fadeIn">
			<div class="container">
				<nav class="main-menu">
					<div class="navbar-header">
						<button type="button" class="navbar-toggle collapsed"
							data-toggle="collapse" data-target="#navbar"
							aria-expanded="false" aria-controls="navbar">
							<i class="fa fa-bars" aria-hidden="true"></i>
						</button>
					</div>

					<div id="navbar" class="navbar-collapse collapse">
						<jsp:include page="D_menu.jsp"></jsp:include>
					</div>
				</nav>
				<div class="serch-bar">
					<div id="custom-search-input"></div>
				</div>
			</div>
		</div>
	</header>
	<div>
		<br /> <br />
	</div>
	<div>
		<br /> <br />
	</div>
	<div id="service" class="services wow fadeIn">
		<div class="container">
			<div class="row">
				<div>
					<div class="appointment-form" align="center">
						<h3>
							<span>+</span> Patient Appointment Data Show
						</h3>
						<div class="form">
<%
									try {
										String Patient_ID = "";
										String Email_ID = "";
										String P_Name = "";
										String P_Mobile_No = "";
										String Patient_Address="";
										String Date="";
										String Time = "";
										
										String Doctor_Full_Name = (String) session
												.getAttribute("Doctor_Full_Name");
										String D_Email_Id = (String) session
												.getAttribute("D_Email_Id");
										String Doctor_Disease_Name = (String) session
												.getAttribute("Doctor_Disease_Name");
										String i = "1";
										String D_ID=request.getParameter("D_id");
										String query = "select * from tbl_book_appointment_disease where Doctor_Email_ID='"+D_Email_Id+"' and Doctor_Full_Name='"+Doctor_Full_Name+"'and D_Disease='"+Doctor_Disease_Name+"' and D_ID='"+D_ID+"'";
										Connection conn = Dbconn.conn();
										Statement stmt = conn.createStatement();
										ResultSet rs = stmt.executeQuery(query);
										while(rs.next()) {
											
											Patient_ID= rs.getString(1);
											Email_ID=rs.getString(12);
											P_Name=rs.getString(13);
											P_Mobile_No=rs.getString(14);
											Patient_Address=rs.getString(15);
											Date=rs.getString(10);
											Time=rs.getString(11);
											}
									
								%>
							<form action="appointment_accept" method="post">
									<table class="form-group">
										<tr>
											<td>Patient_ID</td>
											<td><input type="text" required="required" id="uname"
												name="Did" readonly="readonly" value="<%=Patient_ID%>" /></td>
											<td>&nbsp;&nbsp;Name</td>
											<td><input type="text" required="required" name="D_name"
												id="uemail" readonly="readonly" value="<%=P_Name%>" /></td>
										</tr>
										<tr>
											<td>Email-ID</td>
											<td><input type="text" required="required"
												name="D_email_id" id="uemail" readonly="readonly"
												value="<%=Email_ID%>" /></td>

											<td>&nbsp;&nbsp;Mobile No</td>
											<td><input type="text" required="required" id="uname"
												name="D_mobile_no" readonly="readonly" value="<%=P_Mobile_No %>" /></td>

										</tr>
										<tr>
											<td>Date</td>
											<td><input type="text" required="required" name="H_Name"
												id="H_Name" readonly="readonly" value="<%=Date %>" /></td>

											<td>&nbsp;&nbsp;Address</td>
											<td><input type="text" required="required" id="uname"
												name="D_Address" readonly="readonly"  value="<%=Patient_Address%>"/></td>

										</tr>
										
										<tr>
											<td>&nbsp;&nbsp;Time</td>
											<td><input type="text" 
												required="required" name="D_Time" id="D_Time" value="<%=Time%>" readonly="readonly" /></td>
<td>&nbsp;&nbsp;</td>
											<td><input type="hidden" required="required" id="uname"
												name="Doctor_info" readonly="readonly"  value="1"/></td>

										</tr>
										<tr>
										<td>
										<br>
										</td>
										</tr>
<tr>
<td colspan="4" align="center"><h3>
							Medical Records Information
						</h3></td>
</tr>
<tr>
											<td>Temperature</td>
											<td><input type="text" required="required" id="uname"
												name="temperature" /></td>
											<td>&nbsp;&nbsp;Pulse rate</td>
											<td><input type="text" required="required" name="Pulse_rate"
												id="uemail" /></td>
										</tr>
										<tr>
										<td>&nbsp;&nbsp;ECG</td>
											<td><input type="text" required="required" name="ECG_values"
												id="uemail" /></td>
											<td>&nbsp;&nbsp;Body Weight</td>
											<td><input type="text" required="required" id="uname"
												name="Body_Weight" /></td>
											
										</tr>
										<tr>
										<td colspan="4" style="color: red">&nbsp;&nbsp;Blood Pressure</td></tr>
										<tr>
										<td>&nbsp;&nbsp;Systolic</td>
											<td><input type="text" required="required" name="Systolic_values"
												id="uemail" /></td>
											<td>&nbsp;&nbsp;Diastolic</td>
											<td><input type="text" required="required" id="uname"
												name="Diastolic_values" /></td>
											
										</tr>
										<tr>
											<td>Bill Amount</td>
											<td><input type="text" required="required" id="uname"
												name="Policy_Amount" /></td>
												<td>&nbsp;&nbsp;Disease_Name</td>
											<td><select class="form-control" name="D_Disease" id="Info"
												required="required">
													<option value="">Select Info</option>
													<option value="Heart_Attack">Heart_Attack</option>
													<option value="Fractures">Fractures</option>
													<option value="Organ_transplants">Organ_transplants</option>
													<option value="Blood_Pressure">Blood_Pressure</option>
													<option value="Ear_Nose_Throat">Ear_Nose_Throat</option>
													<option value="Hernia">Hernia</option>
													<option value="Chickenpox">Chickenpox</option>
													<option value="Asthma">Asthma</option>
													<option value="Brain">Brain</option>
													<option value="All_type_cancer">All_type_cancer</option>
													<option value="Diabetic_retinopathy">Diabetic_retinopathy</option>
													<option value="Kidney_diseases">Kidney_diseases</option>
													<option value="Diabetes_follow_ups">Diabetes_follow_ups</option>
													
											</select></td>
											
										</tr>
										
										<tr>
											<td colspan="4" align="center"><button type="submit">Book
													Appointment</button></td>
										</tr>
									</table>
<%}catch(Exception e){} %>
								</form>


						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- end section -->

	<!-- doctor -->



	<!-- end section -->
	<footer id="footer" class="footer-area wow fadeIn">
		<div class="container"></div>
	</footer>
	<div class="copyright-area wow fadeIn"></div>
	<!-- end copyrights -->
	<a href="#home" data-scroll class="dmtop global-radius"><i
		class="fa fa-angle-up"></i></a>
	<!-- all js files -->
	<script src="js/all.js"></script>
	<!-- all plugins -->
	<script src="js/custom.js"></script>
	<!-- map -->
	<script
		src="https://maps.googleapis.com/maps/api/js?key=AIzaSyCNUPWkb4Cjd7Wxo-T4uoUldFjoiUA1fJc&callback=myMap"></script>
</body>
</html>
