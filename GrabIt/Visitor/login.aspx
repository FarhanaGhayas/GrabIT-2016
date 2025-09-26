<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="true"  CodeBehind="login.aspx.cs" Inherits="GrabIt.Visitor.login" %>
<%@ Register Src="~/Visitor/CustomControls/Header.ascx" TagName="Header" TagPrefix="CC" %>
<%@ Register Src="~/Visitor/CustomControls/Footer.ascx" TagName="Footer" TagPrefix="CC" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
 
<link rel="apple-touch-icon-precomposed" sizes="144x144" href="assets/ico/apple-touch-icon-144-precomposed.png"/>
<link rel="apple-touch-icon-precomposed" sizes="114x114" href="assets/ico/apple-touch-icon-114-precomposed.png"/>
<link rel="apple-touch-icon-precomposed" sizes="72x72" href="assets/ico/apple-touch-icon-72-precomposed.png"/>
<link rel="apple-touch-icon-precomposed" href="ico/apple-touch-icon-57-precomposed.html"/>
<link rel="shortcut icon" href="assets/ico/favicon.png"/>
<title>Grab IT - Classified Website</title>
 
<link href="assets/bootstrap/css/bootstrap.css" rel="stylesheet"/>
 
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
</head>
<body>
    <form runat="server">
         <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server"></asp:ToolkitScriptManager>
<!-- Header -->
      


<div class="main-container">
<div class="container">
<div class="row">
<div class="col-sm-5 login-box">
<div class="panel panel-default">
<div class="panel-intro text-center">
<h2 class="logo-title">
 
<span class="logo-icon">  <img src="../images/hand.png" /> </span> GrabIt<span>CLASSIFIED </span>  </h2>
</div>
<div class="panel-body">

<div class="form-group">
<label for="sender-email" class="control-label">Username:</label>
<div class="input-icon"> <i class="icon-user fa"></i>
<%--<input id="sender-email" type="text" placeholder="Username" class="form-control email">--%>
    <asp:TextBox ID="txtname" runat="server" class="form-control email"></asp:TextBox>
</div>
</div>
<div class="form-group">
<label for="user-pass" class="control-label">Password:</label>
<div class="input-icon"> <i class="icon-lock fa"></i>
<%--<input type="password" class="form-control" placeholder="Password" id="user-pass">--%>

    <asp:TextBox ID="txtpass" runat="server"  class="form-control"  TextMode="Password"></asp:TextBox>
</div>
</div>
<div class="form-group">
<%--<a href="account-home.html" class="btn btn-primary  btn-block">Submit</a>--%>
    <asp:Button ID="btnLogin" class="btn btn-primary  btn-block" runat="server" Text="Login" OnClick="btnLogin_Click" />
    <asp:Button ID="btnloginwithTwitter" class="btn btn-primary  btn-block" runat="server" Text="Login With Twitter" OnClick="btnloginwithTwitter_Click" />
</div>

</div>
<div class="panel-footer">
<div class="checkbox pull-left">
<label> 
    <asp:CheckBox ID="chk_remember" runat="server" /> Keep me logged in</label>
</div>
<p class="text-center pull-right"> <a href="ForgotPassword.aspx"> Lost your password? </a> </p>
<div style=" clear:both"></div>
</div>
</div>
<div class="login-box-btm text-center">
<p> Don't have an account? <br/>
<a href="Signup.aspx"><strong>Sign Up !</strong> </a> </p>
</div>
</div>
</div>
</div>
</div>
        <CC:Footer runat="server" />
 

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
                <asp:Button ID="btnLoginTwitter" runat="server" Text="Login With Twitter " class="btn btn-success pull-right"  OnClick="btnloginwithTwitter_Click"/> 
                &nbsp; &nbsp; &nbsp; <asp:Button ID="btnSignin" runat="server" Text="Sign Up   " PostBackUrl="~/Visitor/Signup.aspx" class="btn btn-success pull-right" />
              
         
            </div>  
            </div>
          </asp:Panel>
        <asp:ModalPopupExtender ID="Modal_Login" runat="server" PopupControlID="Panel2"  TargetControlID="btnForModal" 
    CancelControlID="btncancl" BackgroundCssClass="modalBackground" BehaviorID="modalpopup"> </asp:ModalPopupExtender>
        
       


        </form>
</body>

</html>

