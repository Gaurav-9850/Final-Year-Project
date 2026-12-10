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


					<div id="navbar" class="navbar-collapse collapse">
						<jsp:include page="I_menu.jsp"></jsp:include>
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
	<%
	String mobile=(String)session.getAttribute("IMobile");
	
	
	%>
	<div id="service" class="services wow fadeIn">
		<div class="container">
			<div class="row">
				<div>
					<div class="appointment-form" align="center">
						<h3>
							<span>+</span> Insurance Details
						</h3>
						<div class="form">
							<fieldset>

								<form action="insurance_details" method="post">
                   
                    <label class="bmd-label-floating" style="color: purple;">
											Company Information</label>
										<div class="row">
											
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Mobile Number</label> <input
														type="text" class="form-control" readonly="readonly" required="required"
														name="txtmobile" value="<%=mobile%>">
												</div>
											</div>
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Web Site</label> <input
														type="text" class="form-control" required="required"
														name="txtwebsite">
												</div>
											</div>
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Select Disease Name</label><select  name="D_Disease" id="Info"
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
												</div>
											</div>
											<div class="col-md-12">
												<div class="form-group">
													<label class="bmd-label-floating">Address</label> <input
														type="text" class="form-control" required="required"
														name="txtaddress">
												</div>
											</div>
										</div>
                    <center><label class="bmd-label-floating" style="color: purple;"> Medical Insurance Form Details</label></center> 
                      <div class="row">
                       <div class="col-md-3">
                        <div class="form-group">
                          <label class="bmd-label-floating">Policy No</label>
                          <input type="text" class="form-control" required="required" name="txtpolicyno">
                        </div>
                      </div>
                      <div class="col-md-3">
                        <div class="form-group">
                          <label class="bmd-label-floating">Policy Name</label>
                          <input type="text" class="form-control" required="required" name="txtpolicename">
                        </div>
                      </div>
                       <div class="col-md-3">
                      
                        <div class="form-group">
                          <label class="bmd-label-floating">Policy Tenue(Year)</label>
                          <input type="text" class="form-control" required="required" name="txtpolicytenue">
                        </div>
                      </div>
                       <div class="col-md-3">
                      
                        <div class="form-group">
                          <label class="bmd-label-floating">Base Premium </label>
                          <input type="text" class="form-control" required="required" name="txtbasepremium">
                        </div>
                      </div>
                    </div>
                   
                     <label class="bmd-label-floating" style="color: purple;">Coverage</label>
                    <div class="row">
                      <div class="col-md-8">
                        <div class="form-group">
                          <label class="bmd-label-floating">Coverage</label>
                          <input type="text" class="form-control" required="required" name="txtCoverage">
                        </div>
                      </div>
                      <div class="col-md-3">
                      
                        <div class="form-group">
                          <label class="bmd-label-floating">Policy Amount </label>
                          <input type="text" class="form-control" required="required" name="txtamount">
                        </div>
                      </div>
                    </div>
                   
                    
                    
                 <input type="submit" name="submit" class="btn btn-primary pull-right" style="background-color: #4169e1" value="Save">
                   
                    <div class="clearfix"></div>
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
