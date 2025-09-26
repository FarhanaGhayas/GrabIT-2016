<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="CustomerIssues.aspx.cs" Inherits="GrabIt.Admin.CustomerIssues" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <!-- First Row-->
    <div class="row">
<div class="col-lg-12">
<ol class="breadcrumb">
<li><a href="DashBoard.aspx">Home</a></li>
<li class="active"><span>Pending Ads</span></li>
</ol>
<h1>Ad Requests <small>Pending</small></h1>
</div>
</div>
     <!-- Second Row-->
    <div class="row">
<div class="col-lg-12">
<div class="main-box clearfix">
<header class="main-box-header clearfix">

<div id="email-header-title" class="visible-md visible-lg">
<i class="fa fa-inbox"></i> Inbox
</div>
<div id="email-header-tools">

<div class="btn-group">
<button class="btn btn-primary" type="button" title="Refresh" data-toggle="tooltip" data-placement="bottom">
<i class="fa fa-refresh"></i>
</button>
<button class="btn btn-primary" type="button" title="Erase" data-toggle="tooltip" data-placement="bottom">
<i class="fa fa-trash-o"></i>
</button>
</div>

</div>
<div id="email-header-pagination" class="pull-right">
<div class="btn-group pagination pull-right">
<button class="btn btn-primary" type="button" title="Previous" data-toggle="tooltip" data-placement="bottom">
<i class="fa fa-chevron-left"></i>
</button>
<button class="btn btn-primary" type="button" title="Next" data-toggle="tooltip" data-placement="bottom">
<i class="fa fa-chevron-right"></i>
</button>
</div>
<div class="num-items pull-right hidden-xs">
1-50 from 5,912
</div>
</div>
</header>


    <div class="main-box-body clearfix">
<div class="table-responsive">
   <%-- <div id="email-content" class="email-content-nano">
<div class="email-content-nano-content">--%>
<ul id="email-list">
     
    <asp:Repeater ID="rpr_complains" runat="server">
        <ItemTemplate>
        <li class="clickable-row" data-href="email-detail.html">
            <div class="chbox">
            <div class="checkbox-nice">
                <asp:CheckBox ID="CheckBox1" runat="server" />
            <%--<input type="checkbox" id="m-checkbox-8"/>--%>
            <label for="m-checkbox-8"></label>
            </div>
            </div>
            <div class="star">
            <a></a>
            </div>
            <div class="name">
            <asp:Literal ID="lt_name" Text='<%#DataBinder.Eval(Container.DataItem, "recipient") %>' runat="server"></asp:Literal>
            </div>
            <div class="message">
            <span class="subject"><asp:Literal ID="lt_subject" Text='<%#DataBinder.Eval(Container.DataItem, "subject") %>'  runat="server"></asp:Literal> -</span>
            <span class="body">
            <asp:Literal ID="lt_msg" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "body") %>' ></asp:Literal></span>
            </div>
            <div class="meta-info">
            <a href="#" class="attachment">
            <i class="fa fa-paperclip"></i>
            </a>
            <span class="date">
                <asp:Literal ID="lt_date" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "date") %>' ></asp:Literal></span>
            </div>
        </li>
        </ItemTemplate>
    </asp:Repeater>
    </ul>
    </div>
        </div></div></div></div>

   
</asp:Content>
