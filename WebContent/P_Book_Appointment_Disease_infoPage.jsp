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
		<div class="header-bottom wow fadeIn" style="width: 100%">
			<div class="container" style="width: 100%">
				<nav class="main-menu" style="width: 100%">


					<div id="navbar" class="navbar-collapse collapse" style="width: 100%" >
						<jsp:include page="P_menu.jsp"></jsp:include>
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
							<span>+</span> Book Appointment
						</h3>
						<div class="form">
							<fieldset>
								<%
									String Hospital_Email_ID = "";
									String D_Email_ID = "";
									String D_Name = "";
									String D_Mobile_No = "";
									String Doctor_Department="";
									String Doctor_Qualifications="";
									String Hospital_Name = "";
									String Address = "";
									String Did = request.getParameter("D_id");
									String query = "select * from tbl_hospital_doctor_info where D_ID='"
											+ Did + "'";
									Connection conn = Dbconn.conn();
									Statement stmt = conn.createStatement();
									Statement stmt1 = conn.createStatement();
									ResultSet rs = stmt.executeQuery(query);
									if (rs.next()) {
										Hospital_Email_ID = rs.getString("Hospital_Email_ID");
										D_Email_ID = rs.getString("Doctor_Email_ID");
										D_Name = rs.getString("Doctor_Full_Name");
										D_Mobile_No = rs.getString("Doctor_Mobile_No");
										Doctor_Department=rs.getString("Doctor_Department");
										Doctor_Qualifications=rs.getString("Doctor_Qualifications");
									}
									ResultSet rs1 = stmt1
											.executeQuery("select * from tblhospitalregister where Email_Id='"
													+ Hospital_Email_ID + "'");
									if (rs1.next()) {
										Hospital_Name = rs1.getString("Full_Name");
										Address = rs1.getString("Address");
									}
								%>


								<form action="disease_book_appointment" method="post">
									<table class="form-group">
										<tr>
											<td>Hospital Email ID</td>
											<td><input type="text" required="required" id="uname"
												name="Did" readonly="readonly" value="<%=Hospital_Email_ID%>" /></td>
											<td>&nbsp;&nbsp;Doctor Full Name</td>
											<td><input type="text" required="required" name="D_name"
												id="uemail" readonly="readonly" value="<%=D_Name%>" /></td>
										</tr>
										<tr>
											<td>Doctor Email-ID</td>
											<td><input type="text" required="required"
												name="D_email_id" id="uemail" readonly="readonly"
												value="<%=D_Email_ID%>" /></td>

											<td>&nbsp;&nbsp;Mobile No</td>
											<td><input type="text" required="required" id="uname"
												name="D_mobile_no" readonly="readonly" value="<%=D_Mobile_No %>" /></td>

										</tr>
										<tr>
											<td>Hospital Name</td>
											<td><input type="text" required="required" name="H_Name"
												id="H_Name" readonly="readonly" value="<%=Hospital_Name %>" /></td>

											<td>&nbsp;&nbsp;Address</td>
											<td><input type="text" required="required" id="uname"
												name="D_Address" readonly="readonly"  value="<%=Address%>"/></td>

										</tr>
										<tr>
											<td>Department Name</td>
											<td><input type="text" required="required"
												name="D_Doctor_Department" id="Doctor_Department" readonly="readonly"
												value="<%=Doctor_Department%>" /></td>

											<td>&nbsp;&nbsp;Doctor_Qualifications</td>
											<td><input type="text" required="required" id="Doctor_Qualifications"
												name="D_Doctor_Qualifications" readonly="readonly" value="<%=Doctor_Qualifications %>" /></td>

										</tr>
										<tr>
											<td>Date</td>
											<td><input type="date" required="required"
												name="D_Joining" id="D_Joining" /></td>
											<td>&nbsp;&nbsp;Time</td>
											<td><input type="time" 
												required="required" name="D_Time" id="D_Time" /></td>

										</tr>
<tr>
<td colspan="4" align="center"><h3>
							Claim Information
						</h3></td>
</tr>
<tr>
											<td>Policy_No</td>
											<td><input type="text" required="required" id="uname"
												name="Policy_No" /></td>
											<td>&nbsp;&nbsp;Policy_Tenue</td>
											<td><input type="text" required="required" name="Policy_Tenue"
												id="uemail" /></td>
										</tr>
										<tr>
											<td>Policy_Amount</td>
											<td><input type="text" required="required" id="uname"
												name="Policy_Amount" /></td>
												<td>&nbsp;&nbsp;Disease_Name</td>
											<td>
											<select class="form-control" name="Disease_Name" id="Info"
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
													
											</select>
											</td>
											
										</tr>
										<tr>
										<td>&nbsp;&nbsp;Start_Date</td>
											<td><input type="date" required="required" name="Start_Date"
												id="uemail" /></td>
											<td>End_Date</td>
											<td><input type="date" required="required" id="uname"
												name="End_Date" /></td>
											
										</tr>
										<tr>
											<td colspan="4" align="center"><button type="submit">Book
													Appointment</button></td>
										</tr>
									</table>

								</form>

							</fieldset>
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
		<div class="container">
			<div class="row">
				<div class="col-md-4">
					<div class="logo padding">
						<a href=""><img src="images/logo.png" alt=""></a>
						<p>Locavore pork belly scen ester pine est chill wave
							microdosing pop uple itarian cliche artisan.</p>
					</div>
				</div>
				<div class="col-md-4">
					<div class="footer-info padding">
						<h3>CONTACT US</h3>
						<p>
							<i class="fa fa-map-marker" aria-hidden="true"></i> PO Box 16122
							Collins Street West Victoria 8007 Australia
						</p>
						<p>
							<i class="fa fa-paper-plane" aria-hidden="true"></i>
							info@gmail.com
						</p>
						<p>
							<i class="fa fa-phone" aria-hidden="true"></i> (+1) 800 123 456
						</p>
					</div>
				</div>
				<div class="col-md-4">
					<div class="subcriber-info">
						<h3>SUBSCRIBE</h3>
						<p>Get healthy news, tip and solutions to your problems from
							our experts.</p>
						<div class="subcriber-box">
							<form id="mc-form" class="mc-form">
								<div class="newsletter-form">
									<input type="email" autocomplete="off" id="mc-email"
										placeholder="Email address" class="form-control" name="EMAIL">
									<button class="mc-submit" type="submit">
										<i class="fa fa-paper-plane"></i>
									</button>
									<div class="clearfix"></div>
									<!-- mailchimp-alerts Start -->
									<div class="mailchimp-alerts">
										<div class="mailchimp-submitting"></div>
										<!-- mailchimp-submitting end -->
										<div class="mailchimp-success"></div>
										<!-- mailchimp-success end -->
										<div class="mailchimp-error"></div>
										<!-- mailchimp-error end -->
									</div>
									<!-- mailchimp-alerts end -->
								</div>
							</form>
						</div>
					</div>
				</div>
			</div>
		</div>
	</footer>
	<div class="copyright-area wow fadeIn">
		<div class="container">
			<div class="row">
				<div class="col-md-8">
					<div class="footer-text">
						<p>© 2018 Lifecare. All Rights Reserved.</p>
					</div>
				</div>
				<div class="col-md-4">
					<div class="social">
						<ul class="social-links">
							<li><a href=""><i class="fa fa-rss"></i></a></li>
							<li><a href=""><i class="fa fa-facebook"></i></a></li>
							<li><a href=""><i class="fa fa-twitter"></i></a></li>
							<li><a href=""><i class="fa fa-google-plus"></i></a></li>
							<li><a href=""><i class="fa fa-youtube"></i></a></li>
							<li><a href=""><i class="fa fa-pinterest"></i></a></li>
						</ul>
					</div>
				</div>
			</div>
		</div>
	</div>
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
