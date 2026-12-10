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
<link rel="apple-touch-icon" href="images/apple-touch-icon.png"/>
<link rel="apple-touch-icon" sizes="57x57" href="images/apple-touch-icon-57x57.png"/>
<link rel="apple-touch-icon" sizes="72x72" href="images/xapple-touch-icon-72x72.png.pagespeed.ic.lf5d8kCpOf.png"/>
<link rel="apple-touch-icon" sizes="76x76" href="images/xapple-touch-icon-76x76.png.pagespeed.ic.ATZZpSeito.png"/>
<link rel="apple-touch-icon" sizes="114x114" href="images/xapple-touch-icon-114x114.png.pagespeed.ic.Fi5O5s2tzL.png"/>
<link rel="apple-touch-icon" sizes="120x120" href="images/xapple-touch-icon-120x120.png.pagespeed.ic.uPQH0sygdV.png"/>
<link rel="apple-touch-icon" sizes="144x144" href="images/xapple-touch-icon-144x144.png.pagespeed.ic.yZ9-_sm5OF.png"/>
<link rel="apple-touch-icon" sizes="152x152" href="images/xapple-touch-icon-152x152.png.pagespeed.ic.gThaVrKtXF.png"/>
<link rel="apple-touch-icon" sizes="180x180" href="images/xapple-touch-icon-180x180.png.pagespeed.ic.Q8Pmsj5fQM.png"/>
<link rel="stylesheet" type="text/css" href="rs-plugin/css/A.settings.css.pagespeed.cf.xeOyGChsgq.css" media="screen"/>
<link rel="stylesheet" type="text/css" href="A.fonts%2c%2c_font-awesome-4.3.0%2c%2c_css%2c%2c_font-awesome.min.css%2bcss%2c%2c_bootstrap.css%2bcss%2c%2c_animate.css%2cMcc.kSNwpaaMDX.css.pagespeed.cf.w2G3xGgFf0.css"/>
<link rel="stylesheet" type="text/css" href="css/A.menu.css.pagespeed.cf.0_hLwXzYkZ.css">
<link rel="stylesheet" type="text/css" href="css/A.carousel.css.pagespeed.cf.VktteGiLwl.css">
<link rel="stylesheet" type="text/css" href="A.style.css%2bcss%2c%2c_custom.css%2cMcc.HvWh1qoob-.css.pagespeed.cf.pWH5huNcWh.css"/>
<script>
	var stateObject = {
		"Casualty_Department" : {
			"Heart_Attack" : [ "", "" ],
		},
		"Orthopaedic_Department" : {
			"Fractures" : [ "", "" ],
				},
		
		"Operating_Theatre (OT)" : {
			"Organ_transplants" : [ "", "" ],
			
		},
		"Cardiology_Department" : {
			"Blood_Pressure" : [ "", "" ],
			
		},
		"ENT_Department" : {
			"Ear_Nose_Throat" : [ "", "" ],
		},
		"General_Surgery" : {
			"Hernia" : [ "", "" ],
		},
		"Pediatrics_Department" : {
			"Chickenpox" : [ "", "" ],
		
		},
		"Pulmonologist_Department" : {
			"Asthma" : [ "", "" ],
		},
		"Neurology_Department" : {
			"Brain" : [ "", "" ],
		},
		"Oncology_Department" : {
			"All_type_cancer" : [ "", "" ],
			
		},
		"Ophthalmology_Department" : {
			"Diabetic_retinopathy" : [ "", "" ],
			
		},
		"Urology_Department" : {
			"Kidney_diseases" : [ "", "" ],
			
		},
		"Outpatient_Department_(OPD)" : {
			"Diabetes_follow_ups" : [ "", "" ],
			
		},
		
	}
	window.onload = function() {
		var countySel = document.getElementById("countySel"), stateSel = document
				.getElementById("stateSel"), districtSel = document
				.getElementById("districtSel");
		for ( var country in stateObject) {
			countySel.options[countySel.options.length] = new Option(country,
					country);
		}
		countySel.onchange = function() {
			stateSel.length = 1; // remove all options bar first

			if (this.selectedIndex < 1)
				return; // done 
			for ( var state in stateObject[this.value]) {
				stateSel.options[stateSel.options.length] = new Option(state,
						state);
			}
		}
		countySel.onchange(); // reset in case page is reloaded
		stateSel.onchange = function() {

			if (this.selectedIndex < 1)
				return; // done 
			var district = stateObject[countySel.value][this.value];
			for (var i = 0; i < district.length; i++) {

			}
		}
	}
</script>
<!-- [if lt IE 9] -->
</head>
<body class="clinic_version">
	<!-- LOADER -->
	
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
							<span>+</span> Register
						</h3>
						<div class="form">
							<fieldset>
							<%
							
							Connection conn = Dbconn.conn();
							Statement st1 = conn.createStatement();
int id=1;
int Did=0;

							ResultSet rs = st1
									.executeQuery("select count(*) from tbl_hospital_doctor_info ");
							if (rs.next()) {
								Did=id+rs.getInt(1);
								
							}
							%>

								<form action="Add_Doctor_Info" method="post">
									<table class="form-group">
										<tr>
											<td>Doctor ID</td>
											<td><input type="text" required="required" id="uname"
												name="Did" readonly="readonly" value="<%=Did %>" /></td>
											<td>&nbsp;&nbsp;Doctor Full Name</td>
											<td><input type="text" required="required" name="D_name"
												id="uemail" /></td>
										</tr>
										<tr>
										<td>Doctor Email-ID</td>
											<td><input type="text" required="required" name="D_email_id"
												id="uemail"  /></td>
										
											<td>&nbsp;&nbsp;Doctor Mobile No</td>
											<td><input type="text" required="required" id="uname"
												name="D_mobile_no"  /></td>
											
										</tr>
										<tr>
										
											<td>&nbsp;&nbsp;Address</td>
											<td><input type="text" required="required"
												id="D_address" name="D_address"
												 /></td>
												 <td>&nbsp;&nbsp;Doctor Password</td>
											<td><input type="password" required="required" name="D_password"
												id="uemail" /></td>
											
										</tr>
										<tr>
										<td>Qualifications</td>
											<td><input type="text" required="required"
												 name="D_Qualifications"
												id="diastolic_bp" /></td>
											<td>&nbsp;&nbsp;Gender</td>
											<td><select class="form-control" name="D_Gender" id="Info"
												required="required">
													<option value="">Select Info</option>
													<option value="Male">Male</option>
													<option value="Female">Female</option>

											</select></td>
											
										</tr>
										<tr>
										<td>Experience</td>
											<td><input type="number" required="required"
												 name="D_Experience"
												id="QT_interval" /></td>
											<td>&nbsp;&nbsp;Date of Joining</td>
											<td><input type="date" required="required"
												 name="D_Joining"
												id="PR_interval" /></td>
											
										</tr>
										<tr>
											<td>Select Department</td>
											<td>
											

<select name="D_Department"  id="countySel" size="1" class="form-control" onchange="this.form.submit()">
<option value="" selected="selected">Select Department</option>
</select>

</td>
								<td>Select Disease Name</td>
											<td>

<select name="D_Disease" id="stateSel" size="1" class="form-control">
<option value="" selected="selected">Selected Disease </option>
</select>

											</td>
										</tr>

										<tr>
											<td colspan="4" align="center"><button type="submit">Submit</button></td>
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
	</body>
</html>
