<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="GrabIt.Visitor.SignUp" %>

<%@ Register Src="~/Visitor/CustomControls/Header.ascx" TagName="Header" TagPrefix="CC" %>
<%@ Register Src="~/Visitor/CustomControls/Footer.ascx" TagName="Footer" TagPrefix="CC" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
   <meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
 
<link rel="apple-touch-icon-precomposed" sizes="144x144" href="assets/ico/apple-touch-icon-144-precomposed.png"/>
<link rel="apple-touch-icon-precomposed" sizes="114x114" href="assets/ico/apple-touch-icon-114-precomposed.png"/>
<link rel="apple-touch-icon-precomposed" sizes="72x72" href="assets/ico/apple-touch-icon-72-precomposed.png"/>
<link rel="apple-touch-icon-precomposed" href="ico/apple-touch-icon-57-precomposed.html"/>
<link rel="shortcut icon" href="assets/ico/favicon.png"/>
<title>Grab IT - Classified Website</title>
 
<link href="assets/bootstrap/css/bootstrap.min.css" rel="stylesheet"/>
 
<link href="assets/css/style.css" rel="stylesheet"/>
 
<link href="assets/css/owl.carousel.css" rel="stylesheet"/>
<link href="assets/css/owl.theme.css" rel="stylesheet"/>
 
 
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

<style type="text/css">
    .modalBackground
    {
        background-color: Black;
        filter: alpha(opacity=90);
        opacity: 0.8;
    }
    .modalPopup
    {
        background-color: #FFFFFF;
        border-width: 3px;
        border-style: solid;
        border-color: black;
        padding-top: 10px;
        padding-left: 10px;
       overflow:auto;
        height:100%;
       /* height: 140px;*/
    }
</style>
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
  
<span class="logo-icon">
<img src="../images/hand.png" /> </span> GrabIt<span>CLASSIFIED </span> 
</a> </div>
       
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
<h2 class="title-2"> <i class="icon-user-add"></i> Create your account, Its free </h2>
<div class="row">
<div class="col-sm-12">
<%--<form class="form-horizontal">
<fieldset>--%>
<%--<div class="form-group required">
<label class="col-md-4 control-label">You are a <sup>*</sup></label>
<div class="col-md-6">
<div class="radio">
<label>
    <asp:RadioButton ID="RadioButton1" runat="server" GroupName="rb_option"/>
<input type="radio" name="optionsRadios" id="optionsRadios1" value="option1" checked>
Professional </label>
</div>
<div class="radio">
<label>
    <asp:RadioButton ID="RadioButton2" runat="server" GroupName="rb_option"/>
<input type="radio" name="optionsRadios" id="optionsRadios2" value="option2">
Individual </label>
</div>
</div>
</div>--%>
 
<div class="form-group required">
<label class="col-md-4 control-label">First Name <sup>*</sup></label>
<div class="col-md-6">
    <asp:TextBox ID="txt_firstname" runat="server" placeholder="First Name" class="form-control input-md"></asp:TextBox>

</div>
</div>
 
<div class="form-group required">
<label class="col-md-4 control-label">Last Name <sup>*</sup></label>
<div class="col-md-6">
    <asp:TextBox ID="txt_lastName" runat="server" placeholder="Last Name" class="form-control input-md"></asp:TextBox>

</div>
</div>
 
<div class="form-group required">
<label class="col-md-4 control-label">Mobile Number <sup>*</sup></label>
<div class="col-md-6">
    <asp:TextBox ID="txt_phone" runat="server" placeholder="0300-1234567" class="form-control input-md"></asp:TextBox>


</div>
</div>
    
<div class="form-group">
<label class="col-md-4 control-label">Gender</label>
<div class="col-md-6">
<div class="radio">
    <asp:RadioButton ID="rb_male" runat="server" Text="Male" GroupName="gender"/>
</div>
    <div class="radio">
     <asp:RadioButton ID="rb_female" runat="server" GroupName="gender" Text="Female" />
</div>
    </div>
    </div>
<div class="form-group required">
<label class="col-md-4 control-label"> Select Country <sup>*</sup></label>
<div class="col-md-6">
    <asp:DropDownList name="category-group" AutoPostBack="true" class="form-control" ID="ddl_country" runat="server" OnSelectedIndexChanged="ddl_country_SelectedIndexChanged"></asp:DropDownList>
</div>
</div>

 <div class="form-group required">
<label class="col-md-4 control-label"> Select City <sup>*</sup></label>
<div class="col-md-6">
    <asp:DropDownList name="category-group" class="form-control" ID="ddl_city" runat="server"></asp:DropDownList>
</div>
</div>
<%--<div class="form-group">
<label class="col-md-4 control-label" for="textarea">About Yourself</label>
<div class="col-md-6">
<textarea class="form-control" id="textarea" name="textarea">About Yourself</textarea>
</div>
</div>--%>
<div class="form-group required">
<label for="inputEmail3" class="col-md-4 control-label">Email <sup>*</sup></label>
<div class="col-md-6">
    <asp:TextBox ID="txt_email" runat="server"  class="form-control" placeholder="Email"></asp:TextBox>

</div>
</div>
<div class="form-group required">
<label for="inputPassword3" class="col-md-4 control-label">Password </label>
<div class="col-md-6">
    <asp:TextBox ID="txt_pass" runat="server"  class="form-control"  TextMode="Password"></asp:TextBox>

<p class="help-block">At least 5 characters  </p>
</div>
</div>
<div class="form-group">
<label class="col-md-4 control-label"></label>
<div class="col-md-8">
<div class="termbox mb10">
<label class="checkbox-inline" for="checkboxes-1">
<input name="checkboxes" id="checkboxes-1" value="1" type="checkbox">
I have read and agree to the <a href="terms-conditions.html">Terms & Conditions</a> </label>
</div>
<div style="clear:both"></div>
<%--<a class="btn btn-primary" href="account-home.html">Register</a>--%>

    <asp:Button ID="btn_register" class="btn btn-primary" runat="server" Text="Register" OnClick="btn_register_Click"/>
</div>

</div>
<%--</fieldset>
</form>--%>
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
 
</div>
              
    <CC:Footer ID="Footer1" runat="server" />


              
         <%-- Modal For Login--%>
               <asp:Button ID="btnForModal" runat="server"  Text="click"  style ="display:none"/>
          <asp:Panel ID="Panel2" runat="server" CssClass="modalPopup" align="center" Width="500px" Height="250px" style ="display:none">
            <div class="modal-content">
            <div class="modal-header">
            <asp:Button ID="btncancl" runat="server" Text="Close"  class="btn btn-success pull-right" />
            <h4 class="modal-title"><i class=" icon-mail-2"></i> Login Suggestion </h4>
            </div>
            <div class="modal-body">
               <div class="form-group">
                  <p> IF you are new to this website and want to buy products
                              you just need to login with your twitter account and if you want to 
                             sell your products you need to signup </p>
                </div>
            </div>
           
            <div class="modal-footer">
                <asp:Button ID="btnLoginTwitter" runat="server" Text="Login With Twitter " class="btn btn-success pull-right"  OnClick="btnLoginTwitter_Click"/> 
                &nbsp; &nbsp; &nbsp; <asp:Button ID="btnSignin" runat="server" Text="Sign Up   " PostBackUrl="~/Visitor/Signup.aspx" class="btn btn-success pull-right" />
              
         
            </div>  
            </div>
          </asp:Panel>
        <asp:ModalPopupExtender ID="Modal_Login" runat="server" PopupControlID="Panel2"  TargetControlID="btnForModal" 
    CancelControlID="btncancl" BackgroundCssClass="modalBackground" BehaviorID="modalpopup"> </asp:ModalPopupExtender>
    </form>
</body>
</html>
