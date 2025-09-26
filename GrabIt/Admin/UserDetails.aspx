<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="GrabIt.Admin.UserDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <!-- First Row-->
        <div class="row">
            <div class="col-lg-12">
                <ol class="breadcrumb">
                <li><a href="DashBoard.aspx">Home</a></li>
                <li><span>User</span></li>
                <li class="active"><span>User Detail</span></li>
                </ol>
            <div class="clearfix">
                <h1 class="pull-left">Users</h1>
                <div class="pull-right top-page-ui">
                <a href="../Visitor/SignUp.aspx" class="btn btn-primary pull-right">
                <i class="fa fa-plus-circle fa-lg"></i> Add user
                </a>
                </div>
            </div>
            </div>
        </div>

    <!-- Second Row-->
<div class="row">
    <div class="col-lg-12">
       <div class="main-box no-header clearfix">
       <div class="main-box-body clearfix">
       <h1>Personal Information</h1>
        <asp:ListView ID="lst_User" runat="server" AutoGenerateColumns="false" EnableViewState="false"  >
            <ItemTemplate>
                <asp:Label ID="lbl_firstname" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"FirstName") %>'></asp:Label> <br />
                <asp:Label ID="lbl_lastName" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"LastName") %>'></asp:Label> <br />
                <asp:Label ID="lbl_Dob" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"Gender") %>'></asp:Label> <br />
                <asp:Label ID="lbl_Mob" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"Phone") %>'></asp:Label> <br />
                <asp:Label ID="Label7" runat="server" Text="Phone" /> &nbsp;&nbsp;&nbsp;
                <asp:Label ID="lbl_phone" runat="server" Text='<%#Bind("Phone") %>'>'></asp:Label> <br />
                
            </ItemTemplate>
            </asp:ListView>

        </div>
        </div>
    </div>
</div>


      <!-- Third Row-->
        <div class="row">
            <div class="col-lg-12">
            <div class="main-box no-header clearfix">
            <div class="main-box-body clearfix">
             <div class="table-responsive">
                 <table class="table user-list table-hover">
                        <thead>
                                <tr>
                                <th><span>Company</span></th>
                                <th><span>Owner</span></th>
                                 <th><span>Website</span></th>
                               
                                
                                <th>&nbsp;</th>
                                </tr>
                            </thead>
                     <%--OnItemCommand="dl_Users_ItemCommand"--%> 
                 <asp:ListView ID="lstComp" runat="server"   OnItemCommand="lstComp_ItemCommand">
                     <ItemTemplate>
                    
                        <tbody>
                            <tr>
                                <td>
                                    <img src="img/samples/scarlet-159.png" alt=""/>
                                    <%--<a href="#" class="user-link">Jennifer Lawrence</a>--%>
                                    <asp:Label ID="lbl_ID" runat="server" Visible="false" Text='<%#DataBinder.Eval(Container.DataItem,"cmp_ID") %>'></asp:Label>
                                    <asp:LinkButton ID="LinkButton1" Text='<%#DataBinder.Eval(Container.DataItem,"cmp_Name") %>' CommandName="View"  runat="server"></asp:LinkButton><br />
                                    <span class="user-subhead">
                                        <asp:Label ID="Label1" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"cmp_OperatingSince") %>'></asp:Label></span>
                                    </td>
                                    <td>
                                    <asp:Label ID="Label2" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"Cmp_CEO") %>'></asp:Label>
                                </td>
                              
                                <td>
                                    <asp:LinkButton ID="LinkButton2" Text='<%#DataBinder.Eval(Container.DataItem,"Cmp_Website") %>'  runat="server"></asp:LinkButton>                                                                                                              
                                </td>
                                <td style="width: 20%;">
                                    <!-- View-->
                                    <asp:LinkButton class="table-link" ID="lnkView" runat="server" CommandName="View">
                                    <span class="fa-stack">
                                    <i class="fa fa-square fa-stack-2x"></i>
                                    <i class="fa fa-search-plus fa-stack-1x fa-inverse"></i>
                                    </span>
                                    </a>
                                    </asp:LinkButton>
                                    <!-- Edit-->
                                 <%--   <asp:LinkButton class="table-link" ID="lnkEdit" runat="server" OnClick="lnkEdit_Click">
                                    <span class="fa-stack">
                                    <i class="fa fa-square fa-stack-2x"></i>
                                    <i class="fa fa-pencil fa-stack-1x fa-inverse"></i>
                                    </span>
                                    </asp:LinkButton>--%>
                                    <!-- Delete-->
                                    <asp:LinkButton class="table-link danger" ID="lnkDelete" runat="server" CommandName="Del">
                                    <span class="fa-stack">
                                    <i class="fa fa-square fa-stack-2x"></i>
                                    <i class="fa fa-trash-o fa-stack-1x fa-inverse"></i>
                                    </span>
                                    </asp:LinkButton>
                                </td>
                            </tr>
                           
                        </tbody>
                   
                     </ItemTemplate>
                 </asp:ListView> </table>
            </div>
            </div>
            </div>
        </div>
        </div>
</asp:Content>
