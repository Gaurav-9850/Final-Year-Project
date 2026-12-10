<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="java.sql.*"%>
<%@page import="com.connection.*"%>
<%@page import="Algorithms.*"%>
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
							<span>+</span>Search Department
						</h3>
						<div class="form">
							<form action="P_Search_Department_Page.jsp" method="post">
								<table class="form-group">
									<tr>
										<td>Search Department Name</td>
										<td>
										
										<select class="form-control" name="D_Department" id="Info"
												required="required">
													<option value="">Select Info</option>
													<option value="Casualty_Department">Casualty_department</option>
													<option value="Orthopaedic_Department">Orthopaedic_department</option>
													<option value="Operating_Theatre_(OT)">Operating_theatre_(OT)</option>
													<option value="Cardiology_Department">Cardiology_department</option>
													<option value="ENT_Department">ENT_department</option>
													<option value="General_Surgery">General Surgery</option>
													<option value="Pediatrics_Department">Pediatrics_department</option>
													<option value="Neurology_Department">Neurology_department</option>
													<option value="Oncology_Department">Oncology_department</option>
													<option value="Opthalmology_Department">Opthalmology_department</option>
													<option value="Urology_Department">Urology_department</option>
													<option value="Pulmonologist_Department">Pulmonologist Department</option>
													<option value="Outpatient_Department_(OPD)">Outpatient_Department_(OPD)</option>
													
													
													
													
											</select>
										
									</td>
										<td colspan="4" align="center"><button type="submit">Search</button></td>


									</tr>

								</table>
							</form>

							<table class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
								<tr>
									
									<td>Doctor_Full_Name</td>
									<td>Doctor_Email_ID</td>
									<td>Doctor_Mobile_No</td>
									<td>Doctor_Qualifications</td>
									<td>Doctor_Experience</td>
									<td>Hospital Name</td>
									<td>Address</td>
									
									<td>Action</td>

								</tr>
								<%
									try {
										String D_Department = request.getParameter("D_Department");
										if (D_Department == null) {
										} else {
											int i = 1;
											
											CosineSimilarity cs = new CosineSimilarity();
											String query = "select * from tbl_hospital_doctor_info where Doctor_Department='"+D_Department+"'";
											Connection conn = Dbconn.conn();
											Statement stmt = conn.createStatement();
											Statement stmt1 = conn.createStatement();
											ResultSet rs = stmt.executeQuery(query);
											while (rs.next()) {
												String Doctor_Department = rs
														.getString("Doctor_Department");
												String Hospital_Email_ID = rs
														.getString("Hospital_Email_ID");
												double score = cs.GetSimilarity(D_Department,
														Doctor_Department);
												//System.out.println("Score=>"+score);
												if(score>=0.40)
												{
													ResultSet rs1 = stmt1.executeQuery("select * from tblhospitalregister where Email_Id='"+Hospital_Email_ID+"'");
													if(rs1.next())
													{
														String Full_Name=rs1.getString("Full_Name");
														String Address=rs1.getString("Address");
								%>
								

								<tr>


									
									<td><%=rs.getString(2)%></td>
									<td><%=rs.getString(3)%></td>
									<td><%=rs.getString(4)%></td>
									<td><%=rs.getString(7)%></td>
									<td><%=rs.getString(9)%>&nbsp;&nbsp;Yr</td>
									<td><%=Full_Name%></td>
									<td><%=Address%></td>
									<td><a href="P_Book_Appointment_infoPage.jsp?D_id=<%= rs.getString("D_ID") %>">Next</a></td>
									

								</tr>
								<%
													}
									}
											}
											i++;
										}
								%>
								<%
									} catch (Exception e) {
										e.printStackTrace();
									}
								%>
							</table>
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
