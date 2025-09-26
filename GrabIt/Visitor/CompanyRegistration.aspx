<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CompanyRegistration.aspx.cs" Inherits="GrabIt.Visitor.CompanyRegistration" %>

<%@ Register Src="~/Visitor/CustomControls/Header.ascx" TagName="Header" TagPrefix="CC" %>
<%@ Register Src="~/Visitor/CustomControls/Footer.ascx" TagName="Footer" TagPrefix="CC" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
   <meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
 
<link rel="apple-touch-icon-precomposed" sizes="144x144" href="assets/ico/apple-touch-icon-144-precomposed.png">
<link rel="apple-touch-icon-precomposed" sizes="114x114" href="assets/ico/apple-touch-icon-114-precomposed.png">
<link rel="apple-touch-icon-precomposed" sizes="72x72" href="assets/ico/apple-touch-icon-72-precomposed.png">
<link rel="apple-touch-icon-precomposed" href="ico/apple-touch-icon-57-precomposed.html">
<link rel="shortcut icon" href="assets/ico/favicon.png">
<title>Grab IT - Classified Website</title>
 
<link href="assets/bootstrap/css/bootstrap.min.css" rel="stylesheet">
 
<link href="assets/css/style.css" rel="stylesheet">
 
<link href="assets/css/owl.carousel.css" rel="stylesheet">
<link href="assets/css/owl.theme.css" rel="stylesheet">
 
 
<!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
      <script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
<![endif]-->
 
<script>
    paceOptions = {
        elements: true
    };
</script>
<script src="assets/js/pace.min.js"></script>
    <style>.themeControll{background:#2d3e50;height:auto;width:170px;position:fixed;left:0;padding:20px 0;top:100px;z-index:999999;-webkit-transform:translateX(0);-moz-transform:translateX(0);-o-transform:translateX(0);-ms-transform:translateX(0);transform:translateX(0);opacity:1;-ms-filter:none;filter:none;-webkit-transition:opacity .5s linear,-webkit-transform .7s cubic-bezier(.56,.48,0,.99);-moz-transition:opacity .5s linear,-moz-transform .7s cubic-bezier(.56,.48,0,.99);-o-transition:opacity .5s linear,-o-transform .7s cubic-bezier(.56,.48,0,.99);-ms-transition:opacity .5s linear,-ms-transform .7s cubic-bezier(.56,.48,0,.99);transition:opacity .5s linear,transform .7s cubic-bezier(.56,.48,0,.99);}.themeControll.active{display:block;-webkit-transform:translateX(-170px);-moz-transform:translateX(-170px);-o-transform:translateX(-170px);-ms-transform:translateX(-170px);transform:translateX(-170px);-webkit-transition:opacity .5s linear,-webkit-transform .7s cubic-bezier(.56,.48,0,.99);-moz-transition:opacity .5s linear,-moz-transform .7s cubic-bezier(.56,.48,0,.99);-o-transition:opacity .5s linear,-o-transform .7s cubic-bezier(.56,.48,0,.99);-ms-transition:opacity .5s linear,-ms-transform .7s cubic-bezier(.56,.48,0,.99);transition:opacity .5s linear,transform .7s cubic-bezier(.56,.48,0,.99);}.themeControll a{border-bottom:1px solid rgba(255,255,255,0.1);border-radius:0;clear:both;color:#fff;display:block;height:auto;line-height:16px;margin-bottom:5px;padding-bottom:8px;text-transform:capitalize;width:auto;}.tbtn{background:#2D3E50;color:#FFFFFF!important;font-size:30px;height:auto;padding:10px;position:absolute;right:-40px;top:0;width:40px;cursor:pointer;}.linkinner{display:block;height:400px;}.linkScroll .scroller-bar{width:17px;}.linkScroll .scroller-bar,.linkScroll .scroller-track{background:#1d2e40!important;border-color:#1d2e40!important;}@media (max-width: 780px) {.themeControll{display:none;}}</style>

 </head>
    <body>
	
        <form id="form1" runat="server">
             <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server"></asp:ToolkitScriptManager>

<!-- Header -->
        <div class="header">
<nav class="navbar   navbar-site navbar-default" role="navigation">
<div class="container">
<div class="navbar-header">
<button data-target=".navbar-collapse" data-toggle="collapse" class="navbar-toggle" type="button"> <span class="sr-only">Toggle navigation</span> <span class="icon-bar"></span> <span class="icon-bar"></span> <span class="icon-bar"></span> </button>
<a href="index.aspx" class="navbar-brand logo logo-title">
 
<span class="logo-icon"><i class="icon icon-search-1 ln-shadow-logo shape-0"></i> </span> BOOT<span>CLASSIFIED </span> </a> </div>
       
<ul class="nav navbar-nav navbar-right">
<li><a href="login.aspx">Login</a>
   </li>
<li>
    <a href="SignUp.aspx">Signup</a></li>
<li class="postadd"><a class="btn btn-block   btn-border btn-post btn-danger" href="AdPost.aspx">Post Free Add</a></li>
</ul>
    </div>
    </nav>
    </div>
   
      
    
    <div class="main-container">
<div class="container">
<div class="row">
<div class="col-md-8 page-content">
<div class="inner-box category-content">
<div class="content-subheading"> <i class="icon-user fa"></i> <strong>Comapny information</strong> </div>
<div class="row">
<div class="col-sm-12">

  
 
    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">Company Name</label>
        <div class="col-md-8">
            <asp:TextBox ID="txtCmpName" runat="server" class="form-control input-md"></asp:TextBox>
        </div>
    </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">CEO</label>
        <div class="col-md-8">
             <asp:TextBox ID="txtCeo" runat="server" class="form-control input-md"></asp:TextBox>   </div>
    </div>

 
   <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">HR Head</label>
        <div class="col-md-8">
         <asp:TextBox ID="txtHR" runat="server"  class="form-control input-md"></asp:TextBox>        </div>
    </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">CEO NIC</label>
        <div class="col-md-8">
            <asp:TextBox ID="txtNIC" runat="server"  class="form-control input-md"></asp:TextBox>  
            </div>
    </div>
          
    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">Designation</label>
        <div class="col-md-8">
               <asp:TextBox ID="txtDesig" runat="server" class="form-control input-md"></asp:TextBox>
              </div>
    </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">Website</label>
        <div class="col-md-8">
            <asp:TextBox ID="txtWeb" runat="server" class="form-control input-md"></asp:TextBox></div>
    </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">No of Offices</label>
        <div class="col-md-8">
             <asp:TextBox ID="txtnoOfOfc" runat="server" class="form-control input-md"></asp:TextBox>
      </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">Phone</label>
        <div class="col-md-8">
           <asp:TextBox ID="txtph" runat="server" class="form-control input-md"></asp:TextBox>
          </div>
         </div>
    </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">Operating Since </label>
        <div class="col-md-8">
             <asp:TextBox ID="txtOpYear" runat="server" class="form-control input-md"></asp:TextBox>
        </div>
    </div>

    <div class="form-group">
        <label class="col-md-3 control-label" for="textinput-name">Company Address</label>
        <div class="col-md-8">
             <asp:TextBox ID="txtAddress" runat="server" class="form-control input-md"></asp:TextBox>     

        </div>
    </div>
      <div class="form-group">
      
           <asp:Button ID="btn_register" class="btn btn-primary" runat="server" Text="Register" OnClick="btn_register_Click"/>     

       
    </div>
    
                            
            


</div>
</div>
</div>
</div>
 
<div class="col-md-4 reg-sidebar">
<div class="reg-sidebar-inner text-center">
<div class="promo-text-box"> <i class=" icon-picture fa fa-4x icon-color-1"></i>
<h3><strong>Post a Free Classified</strong></h3>
<p> Post your free online classified ads with us. Lorem ipsum dolor sit amet, consectetur adipiscing elit. </p>
</div>
<div class="promo-text-box"> <i class=" icon-pencil-circled fa fa-4x icon-color-2"></i>
<h3><strong>Create and Manage Items</strong></h3>
<p> Nam sit amet dui vel orci venenatis ullamcorper eget in lacus.
Praesent tristique elit pharetra magna efficitur laoreet.</p>
</div>
<div class="promo-text-box"> <i class="  icon-heart-2 fa fa-4x icon-color-3"></i>
<h3><strong>Create your Favorite ads list.</strong></h3>
<p> PostNullam quis orci ut ipsum mollis malesuada varius eget metus.
Nulla aliquet dui sed quam iaculis, ut finibus massa tincidunt.</p>
</div>
</div>
</div>
</div>
 
</div>
 
        <CC:Footer ID="Footer1" runat="server" />
 
    </div>
    </form>
</body>
</html>
