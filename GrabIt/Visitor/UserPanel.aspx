<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPagePanel.Master" AutoEventWireup="true" CodeBehind="UserPanel.aspx.cs" Inherits="GrabIt.Visitor.UserPanel" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
    <div class="col-sm-9 page-content">
<div class="inner-box">
<div class="row">
    <div class="col-md-5 col-xs-4 col-xxs-12">
<h3 class="no-padding text-center-480 useradmin"><a href="#"><img class="userImg" src="images/user.jpg" alt="user"> <asp:Literal ID="lt_username" runat="server"></asp:Literal></a> </h3>
</div>
<div class="col-md-7 col-xs-8 col-xxs-12">
<div class="header-data text-center-xs">
 
<div class="hdata">
<div class="mcol-left">
 
<i class="fa fa-eye ln-shadow"></i> </div>
<div class="mcol-right">
 
<p><a href="PendingApproval.aspx"> <asp:Literal ID="lt_pendingcount" runat="server"></asp:Literal></a> <em>Pendings</em></p>
</div>
<div class="clearfix"></div>
</div>
 
<div class="hdata">
<div class="mcol-left">
 
<i class="icon-th-thumb ln-shadow"></i> </div>
<div class="mcol-right">
 
<p><a href="MyAds.aspx"> <asp:Literal ID="lt_adcount" runat="server"></asp:Literal></a><em>Ads</em></p>
</div>
<div class="clearfix"></div>
</div>
 
<div class="hdata">
<div class="mcol-left">
 
<i class="fa fa-user ln-shadow"></i> </div>
<div class="mcol-right">
 
<p><a href="BuyerQueries.aspx"> <asp:Literal ID="lt_queriescount" runat="server"></asp:Literal></a> <em>Queries </em></p>
</div>
<div class="clearfix"></div>
</div>
</div>
</div>
</div>
</div>
<div class="inner-box">
<div class="welcome-msg">
<h3 class="page-sub-header2 clearfix no-padding">Hello  <asp:Literal ID="lt_user2" runat="server"></asp:Literal> </h3></div>
<div id="accordion" class="panel-group">
<div class="panel panel-default">
<div class="panel-heading">
<h4 class="panel-title"> <a href="#collapseB1" data-toggle="collapse"> My details </a> </h4>
</div>
<div class="panel-collapse collapse in" id="collapseB1">
<div class="panel-body">

<div class="form-group">
<label class="col-sm-3 control-label">First Name</label>
<div class="col-sm-9">
    <asp:TextBox ID="txt_firstname" runat="server"  class="form-control" placeholder="Jhon"></asp:TextBox>

</div>
</div>
<div class="form-group">
<label class="col-sm-3 control-label">Last name</label>
<div class="col-sm-9">
    <asp:TextBox ID="txt_lastname" runat="server"  class="form-control" placeholder="Doe"></asp:TextBox>

</div>
</div>
<div class="form-group">
<label class="col-sm-3 control-label">Email</label>
<div class="col-sm-9">
    <asp:TextBox ID="txt_email" runat="server" class="form-control" placeholder="jhon.deo@example.com"></asp:TextBox>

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
<div class="form-group">
<label for="Phone" class="col-sm-3 control-label">Mobile</label>
<div class="col-sm-9">
    <asp:TextBox ID="txt_Phone" runat="server" class="form-control" placeholder="880 124 9820"></asp:TextBox>
    
</div>
</div>

 <div class="form-group">
<label for="Phone" class="col-sm-3 control-label">Country</label>
<div class="col-sm-9">
   
<asp:DropDownList ID="ddl_country" runat="server"  name="category-group" class="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddl_country_SelectedIndexChanged"></asp:DropDownList>
</div>
</div>
    <div class="form-group">
<label for="Phone" class="col-sm-3 control-label">City</label>
<div class="col-sm-9">
   
<asp:DropDownList ID="ddl_city" runat="server" name="category-group" class="form-control"></asp:DropDownList>
</div>
</div>
<div class="form-group hide">  
<label class="col-sm-3 control-label">Facebook account map</label>
<div class="col-sm-9">
<div class="form-control"> <a class="link" href="fb.html">Jhone.doe</a> <a class=""> <i class="fa fa-minus-circle"></i></a> </div>
</div>
</div>
<div class="form-group">
<div class="col-sm-offset-3 col-sm-9"> </div>
</div>
<div class="form-group">
<div class="col-sm-offset-3 col-sm-9">
    <asp:Button ID="btn_update" runat="server" Text="Update" OnClick="btn_update_Click" class="btn btn-default" />

</div>
</div>

</div>
</div>
</div>
<div class="panel panel-default">
<div class="panel-heading">
<h4 class="panel-title"> <a href="#collapseB2" data-toggle="collapse"> Settings </a> </h4>
</div>
<div class="panel-collapse collapse" id="collapseB2">
<div class="panel-body">


<div class="form-group">
<label class="col-sm-3 control-label">Old Password</label>
<div class="col-sm-9">
    <asp:TextBox ID="txt_pwd" runat="server" class="form-control" TextMode="Password"></asp:TextBox>

</div>
</div>
<div class="form-group">
<label class="col-sm-3 control-label">New Password</label>
<div class="col-sm-9">
    <asp:TextBox ID="txt_confirmpwd" runat="server" class="form-control" TextMode="Password"></asp:TextBox>

</div>
</div>
<div class="form-group">
<div class="col-sm-offset-3 col-sm-9">
    <asp:Button ID="btn_updatepwd" runat="server" onclick="btn_updatepwd_Click"  class="btn btn-default" Text="Update" />

</div>
</div>

</div>
</div>
</div>
<%--<div class="panel panel-default">
<div class="panel-heading">
<h4 class="panel-title"> <a href="#collapseB3" data-toggle="collapse"> Preferences </a> </h4>
</div>
<div class="panel-collapse collapse" id="collapseB3">
<div class="panel-body">
<div class="form-group">
<div class="col-sm-12">
<div class="checkbox">
<label>
    <asp:CheckBox ID="chk_news" runat="server" />
I want to receive newsletter. </label>
</div>
<div class="checkbox">
<label>
    <asp:CheckBox ID="chk_advice" runat="server" />
I want to receive advice on buying and selling. </label>
</div>
</div>
</div>
</div>
</div>
</div>--%>
</div>
 
</div>
</div>
 

</asp:Content>
