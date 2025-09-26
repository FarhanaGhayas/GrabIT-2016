<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPage.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="GrabIt.Visitor.ForgotPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="main-container">
<div class="container">
<div class="row">
<div class="col-sm-5 login-box">
<div class="panel panel-default">
<div class="panel-intro text-center">
<h2 class="logo-title">
 
<span class="logo-icon"><i class="icon icon-search-1 ln-shadow-logo shape-0"></i> </span> BOOT<span>CLASSIFIED </span> </h2>
</div>
<div class="panel-body">

<div class="form-group">
<label for="sender-email" class="control-label">Email:</label>
<div class="input-icon"> <i class="icon-user fa"></i>
    <asp:TextBox ID="txt_email" runat="server"  class="form-control email"></asp:TextBox>

</div>
</div>
<div class="form-group">
    <asp:Button ID="btn_send" runat="server" class="btn btn-primary btn-lg btn-block" OnClick="btn_send_Click" Text="Send me my password" />

</div>

</div>
<div class="panel-footer">
<p class="text-center "> <a href="login.aspx"> Back to Login </a> </p>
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
</asp:Content>
