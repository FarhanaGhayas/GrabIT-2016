<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Header.ascx.cs" Inherits="GrabIt.Visitor.Custom_Controls.Header" %>
<div class="header">
<nav class="navbar   navbar-site navbar-default" role="navigation">
<div class="container">
<div class="navbar-header">
<button data-target=".navbar-collapse" data-toggle="collapse" class="navbar-toggle" type="button"> <span class="sr-only">Toggle navigation</span> <span class="icon-bar"></span> <span class="icon-bar"></span> <span class="icon-bar"></span> </button>
<a href="index.aspx" class="navbar-brand logo logo-title">
 
<%--<span class="logo-icon"><i class="icon icon-search-1 ln-shadow-logo shape-0"></i> </span>Grabit<span>CLASSIFIED </span>--%>  
   
<span class="logo-icon">  <img src="../images/hand.png" /> </span> GrabIt<span>CLASSIFIED </span> 
</a> </div>
<div class="navbar-collapse collapse">
    
<ul class="nav navbar-nav navbar-right">
<li>
    <asp:LinkButton ID="lnk_Login" runat="server" Text="Login"  OnClick="lnk_Login_Click"></asp:LinkButton>
   </li>
<li>
    <asp:LinkButton ID="lnk_Signup" runat="server" Text="Signup" OnClick="lnk_Signup_Click"></asp:LinkButton></li>
<li class="postadd"><a class="btn btn-block   btn-border btn-post btn-danger" href="AdPost.aspx">Post Free Add</a></li>
</ul>
</div>
 
</div>
 
</nav>
</div>