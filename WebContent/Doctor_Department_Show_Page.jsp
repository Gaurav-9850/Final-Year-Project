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

							<table class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
								<tr>
									<td>Patient ID</td>
									<td>Email ID</td>
									<td>Name</td>
									<td>Mobile No</td>
									<td>Patient Address</td>
									<td>Date</td>
									<td>Time</td>
									<td>Action</td>

								</tr>
								<%
									try {
										String Doctor_Full_Name = (String) session
												.getAttribute("Doctor_Full_Name");
										String D_Email_Id = (String) session
												.getAttribute("D_Email_Id");
										String Doctor_Department = (String) session
												.getAttribute("Doctor_Department");
										String i = "2";
										String query = "select * from tbl_book_appointment where Doctor_Email_ID='"+D_Email_Id+"' and Doctor_Full_Name='"+Doctor_Full_Name+"'and Doctor_Department='"+Doctor_Department+"' and Patient_Status='Send'";
										Connection conn = Dbconn.conn();
										Statement stmt = conn.createStatement();
										ResultSet rs = stmt.executeQuery(query);
										while(rs.next()) {
											{
								%>

								<tr>


									<td><%=rs.getString(1)%></td>
									<td><%=rs.getString(12)%></td>
									<td><%=rs.getString(13)%></td>
									<td><%=rs.getString(14)%></td>
									<td><%=rs.getString(15)%></td>
									<td><%=rs.getString(10)%></td>
									<td><%=rs.getString(11)%></td>
									
									<td><a href="Doctor_Department_Cliam_Show_Page.jsp?D_id=<%= rs.getString(1)%>&Doctor_info=<%=i%>">Accept</a>|
									<a href="appointment_reject?D_id=<%= rs.getString(1) %>&Doctor_info=<%=i%>">Reject</a>
									</td>
									<%-- <td><a href="appointment_accept?D_id=<%= rs.getString(1)%>&Doctor_info=<%=i%>">Accept</a>|
									<a href="appointment_reject?D_id=<%= rs.getString(1) %>&Doctor_info=<%=i%>">Reject</a>
									</td> --%>
									
								</tr>
								<%
									}
										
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
