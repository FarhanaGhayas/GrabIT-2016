<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="GrabIt.Admin.AdminLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1"/>
<title>Grab IT - Classified Website</title>

<link rel="stylesheet" type="text/css" href="assets/css/bootstrap/bootstrap.min.css"/>
 
<script src="assets/js/demo-rtl.js"></script>
 
 
<link rel="stylesheet" type="text/css" href="assets/css/libs/font-awesome.css"/>
<link rel="stylesheet" type="text/css" href="assets/css/libs/nanoscroller.css"/>
 
<link rel="stylesheet" type="text/css" href="assets/css/compiled/theme_styles.css"/>
 
 
<link href='http://fonts.googleapis.com/css?family=Open+Sans:400,600,700,300|Titillium+Web:200,300,400' rel='stylesheet' type='text/css'>
 
<link type="image/x-icon" href="favicon.png" rel="shortcut icon"/>
<!--[if lt IE 9]>
		<script src="js/html5shiv.js"></script>
		<script src="js/respond.min.js"></script>
	<![endif]-->
</head>
<body id="login-page">
     <form id="form1" runat="server">
    <div class="container">
    <div class="row">
    <div class="col-xs-12">
    <div id="login-box">
    <div id="login-box-holder">
    <div class="row">
    <div class="col-xs-12">
        <header id="login-header">
            <div id="login-logo">
            <img src="../images/grabit-logo.png" alt=""/>
            </div>
        </header>
    <div id="login-box-inner">
    
            <div class="input-group">
            <span class="input-group-addon"><i class="fa fa-user"></i></span>
             <asp:TextBox ID="txtUsername" class="form-control"  runat="server"></asp:TextBox>
            </div>
            <div class="input-group">
            <span class="input-group-addon"><i class="fa fa-key"></i></span>
            <asp:TextBox ID="txtPassword" runat="server" class="form-control" TextMode="Password"></asp:TextBox>
            </div>
            <div id="remember-me-wrapper">
            <div class="row">
            <div class="col-xs-6">
            <div>
                <asp:CheckBox ID="chk_remember" runat="server" />
            <%--<input type="checkbox" id="remember" runat="server" checked="checked"/>--%>
            <label for="remember-me">
            Remember me
            </label>
            </div>
            </div>
         
            </div>
            </div>
            <div class="row">
            <div class="col-xs-12">
            <asp:Button ID="btnLogin" runat="server" Text="LogIn" class="btn btn-success col-xs-12" OnClick="btnLogin_Click" />
            </div>
            </div>
          
            </div>
   
    </div>
    </div>
    </div>
  
    </div>
    </div>
    </div>
    </div>
    <div id="config-tool" class="closed">
    <a id="config-tool-cog">
    <i class="fa fa-cog"></i>
    </a>
    <div id="config-tool-options">
    <h4>Layout Options</h4>
    <ul>
    <li>
    <div class="checkbox-nice">
    <input type="checkbox" id="config-fixed-header"/>
    <label for="config-fixed-header">
    Fixed Header
    </label>
    </div>
    </li>
    <li>
    <div class="checkbox-nice">
    <input type="checkbox" id="config-fixed-sidebar"/>
    <label for="config-fixed-sidebar">
    Fixed Left Menu
    </label>
    </div>
    </li>
    <li>
    <div class="checkbox-nice">
    <input type="checkbox" id="config-fixed-footer"/>
    <label for="config-fixed-footer">
    Fixed Footer
    </label>
    </div>
    </li>
    <li>
    <div class="checkbox-nice">
    <input type="checkbox" id="config-boxed-layout"/>
    <label for="config-boxed-layout">
    Boxed Layout
    </label>
    </div>
    </li>
    <li>
    <div class="checkbox-nice">
    <input type="checkbox" id="config-rtl-layout"/>
    <label for="config-rtl-layout">
    Right-to-Left
    </label>
    </div>
    </li>
    </ul>
    <br/>
    <h4>Skin Color</h4>
    <ul id="skin-colors" class="clearfix">
    <li>
    <a class="skin-changer" data-skin="theme-navyBlue" data-toggle="tooltip" title="Navy Blue" style="background-color: #34495e;">
    </a>
    </li>
    <li>
    <a class="skin-changer" data-skin="theme-white" data-toggle="tooltip" title="White/Green" style="background-color: #2ecc71;">
    </a>
    </li>
    <li>
    <a class="skin-changer blue-gradient" data-skin="theme-blue-gradient" data-toggle="tooltip" title="Gradient">
    </a>
    </li>
    <li>
    <a class="skin-changer" data-skin="theme-greenSea" data-toggle="tooltip" title="Green Sea" style="background-color: #6ff3ad;">
    </a>
    </li>
    <li>
    <a class="skin-changer" data-skin="theme-amethyst" data-toggle="tooltip" title="Amethyst" style="background-color: #9b59b6;">
    </a>
    </li>
    <li>
    <a class="skin-changer" data-skin="theme-blue" data-toggle="tooltip" title="Blue" style="background-color: #7FC8BA;">
    </a>
    </li>
    <li>
    <a class="skin-changer" data-skin="theme-red" data-toggle="tooltip" title="Red" style="background-color: #e74c3c;">
    </a>
    </li>
    <li>
    <a class="skin-changer" data-skin="theme-whbl" data-toggle="tooltip" title="White/Blue" style="background-color: #1ABC9C;">
    </a>
    </li>
    </ul>
    </div>
    </div>
 
    <script src="assets/js/demo-skin-changer.js"></script>  
    <script src="assets/js/jquery.js"></script>
    <script src="assets/js/bootstrap.js"></script>
    <script src="assets/js/jquery.nanoscroller.min.js"></script>
    <script src="assets/js/demo.js"></script>  
 
 
    <script src="assets/js/scripts.js"></script>
   
       
       

    </form>
</body>
</html>

