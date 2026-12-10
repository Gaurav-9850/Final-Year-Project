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
							<span>+</span> Patient Appointment Data Show
						</h3>
						<div class="form">
<form action="P_Appointment_Show.jsp" method="post">
								<table class="form-group">
									<tr>
										<td>Select Appointment Process </td>
										<td><select class="form-control" required="required" name="Appointment" id="Appointment">
                                          <option value="" >Select Process</option>
                                          <option value="Department">Department</option>
                                          <option value="Disease">Disease</option>
                                         
                                       </select></td>
										<td colspan="4" align="center"><button type="submit">Search</button></td>


									</tr>

								</table>
							</form>




							<table class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
								<tr>

									<td>Name</td>
									<td>Email ID</td>
									<td>Mobile No</td>
									<td>Hospital_Name</td>
									<td> Address</td>
									<td>Date</td>
									<td>Time</td>
									<td>Appointment Status</td>

								</tr>
								<%
									try {
										String tblname="";
										String Appointment=request.getParameter("Appointment");
										if(Appointment==null)
										{}
										else{
											if(Appointment.equals("Department"))
											{
												tblname="tbl_book_appointment";
											}
											else{
												tblname="tbl_book_appointment_disease";
											}
											
										
										String D_Email_Id = (String) session.getAttribute("Email_Id");
										
										String i = "1";
										String query = "SELECT * FROM "+tblname+" WHERE Patient_Email_ID = '"
												+ D_Email_Id + "'";
										System.out.println(query);
										Connection conn = Dbconn.conn();
										Statement stmt = conn.createStatement();
										ResultSet rs = stmt.executeQuery(query);
										while (rs.next()) {
											
								%>

								<tr>


									<td><%=rs.getString(3)%></td>
									<td><%=rs.getString(4)%></td>
									<td><%=rs.getString(5)%></td>
									<td><%=rs.getString(6)%></td>
									<td><%=rs.getString(7)%></td>
									<td><%=rs.getString(10)%></td>
									<td><%=rs.getString(11)%></td>
									<td><%=rs.getString(16)%></td>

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
