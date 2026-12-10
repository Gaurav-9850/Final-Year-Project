<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"%>
<%@page import="com.connection.*"%>
<%@page import="java.sql.Statement"%>
<%@page import="Algorithms.*"%>
<%@page import="java.text.DecimalFormat"%>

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
						<jsp:include page="H_menu.jsp"></jsp:include>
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
							<span>+</span> Patient Emergency Location Data Show
						</h3>
						<div class="form">

							<form action="H_Emergency_Location_DataPage.jsp" method="post">
								<table class="form-group">
									<tr>
										<td>Select Emergency Location Process</td>
										<td><select name="address" required>
												<option>Select Location</option>
												<%
													Connection con = Dbconn.conn();
													Statement st = con.createStatement();
													ResultSet rs1 = st.executeQuery("select * from tblguest where Patient_Status='Sending'");
													while (rs1.next()) {
												%>

												<option value="<%=rs1.getString("Address")%>"><%=rs1.getString("Address")%></option>

												<%
													}
												%>
										</select></td>
										<td colspan="4" align="center"><button type="submit">Search</button></td>


									</tr>

								</table>
							</form>



<form action="emergency_location" method="post">
							<table class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
								<tr>

									<td>G_ID</td>
									<td>Date And Time</td>
									<td>Distance Km</td>
									<td>View</td>

								</tr>
								<%
									try {
										DecimalFormat df2 = new DecimalFormat("##.##");
										String id="";
										String dateandtime="";
										String tblname = (String)session.getAttribute("Address");
										String address = request.getParameter("address");
										if (address == null) {
										} else {
											
											double srclatitude=0.0;
											 double srclongitude=0.0;
											 double deslatitude=0.0;
											 double deslongitude=0.0;
											 Statement st2 = con.createStatement();
												ResultSet rs2 = st2.executeQuery("select * from tblguest where Patient_Status='Sending'");
												if(rs2.next())
												{
													
												id=rs2.getString("G_ID");
											    dateandtime=rs2.getString("Date_And_Time");
												}
											Statement st1=con.createStatement();
											ResultSet rss=st1.executeQuery("select * from tblmaster where From_City='"+address+"'");
											if(rss.next())
											{
												
												 srclatitude=rss.getDouble("Latitude");
												 srclongitude=rss.getDouble("Longitude");
											}
											
											String query = "SELECT * FROM tblmaster where From_City='"+tblname+"'";
											
											Statement stmt = con.createStatement();
											ResultSet rs = stmt.executeQuery(query);
											if(rs.next()) {
												deslatitude=rs.getDouble("Latitude");
												deslongitude=rs.getDouble("Longitude");
											}
											distancecalculator loc1 = new distancecalculator(address, srclatitude, srclongitude);
											distancecalculator loc2 = new distancecalculator(tblname,deslatitude, deslongitude);  
									        double distance = loc1.distanceTo(loc2);
									        String dist=df2.format(distance);
								%>

								<tr>

									<td><input type="radio" style="border-color: gray;"
										name="D_ID" id="D_ID"
										value="<%=id%>" required="required" /> <%=id%></td>
									<td><%=dateandtime%></td>
									<td><%=dist %></td>
									<td><a href="emergency_location?D_id=<%= id %>">View</a></td>
									
									

								</tr>
								<%
									}

										
								%>
								<%
									} catch (Exception e) {
										e.printStackTrace();
									}
								%>
								<tr>
										<td colspan="4" align="center"><button type="submit">Submit</button></td>
									</tr>
							</table>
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
