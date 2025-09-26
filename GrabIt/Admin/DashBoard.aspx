<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="DashBoard.aspx.cs" Inherits="GrabIt.Admin.DashBoard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <!--Users-->
    <div class="col-lg-3 col-sm-6 col-xs-12">
        <div class="main-box infographic-box colored red-bg">
        <i class="fa fa-user"></i>
        <span class="headline">
        <asp:HyperLink ID="HyperLink1" NavigateUrl="Users.aspx" runat="server">Users</asp:HyperLink></span>
        <span class="value">92.421</span>
        </div>
    </div>
    <div class="col-lg-3 col-sm-6 col-xs-12">
        <div class="main-box infographic-box colored purple-bg">
        <i class="fa fa-globe"></i>
        <span class="headline">
        <asp:HyperLink ID="HyperLink2" NavigateUrl="AddLocation.aspx" runat="server">Locations</asp:HyperLink></span>
        <span class="value">183.298</span>
        </div>
    </div>

    <div class="col-lg-3 col-sm-6 col-xs-12">
        <div class="main-box infographic-box colored red-bg">
        <i class="fa fa-money"></i>
        <span class="headline"> <asp:HyperLink ID="HyperLink4" NavigateUrl="Ads.aspx" runat="server">Publish Ads</asp:HyperLink></span>
        <span class="value">22.631</span>
        </div>
    </div>
    <br /><br /><br /><br /><br /><br />
    <div class="col-lg-3 col-sm-6 col-xs-12">
    <div class="main-box infographic-box colored purple-bg">
    <i class="fa fa-globe"></i>
    <span class="headline"> <asp:HyperLink ID="HyperLink3" NavigateUrl="Companies.aspx" runat="server">Companies</asp:HyperLink></span>
    <span class="value">183.298</span>
    </div>
    </div>

     <div class="col-lg-3 col-sm-6 col-xs-12">
        <div class="main-box infographic-box colored red-bg">
        <i class="fa fa-money"></i>
        <span class="headline"> <asp:HyperLink ID="HyperLink5" NavigateUrl="~/Admin/Pending Ad Requests.aspx" runat="server">Pending Ads</asp:HyperLink></span>
        <span class="value">22.631</span>
        </div>
    </div>


    
</asp:Content>

