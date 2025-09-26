<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="Ads.aspx.cs" Inherits="GrabIt.Admin.Ads" %>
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
<h2 class="pull-left">Orders</h2>
<div id="reportrange" class="pull-right daterange-filter">
<i class="icon-calendar"></i>
<span></span> <b class="caret"></b>
</div>
</header>
<div class="main-box-body clearfix">
<div class="table-responsive">
<table class="table">
<thead>
<tr>
<th><a href="#"><span>Customer</span></a></th>
<th><a href="#" class="desc"><span>Product</span></a></th>
<th><a href="#" class="asc"><span>Details</span></a></th>
<th><a href="#" class="asc"><span>Remaining Days</span></a></th>
<th class="text-center"><span>Price Scheme</span></th>
<th class="text-right"><span>Action</span></th>

</tr>
</thead>
<tbody>
    <asp:Repeater ID="rpr_myads" runat="server">
        <ItemTemplate>
<tr>
    <td style="width:2%" class="add-img-selector"><div class="checkbox">
    <label>
        <asp:Literal ID="lt_customer" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"FirstName") %>'></asp:Literal> <asp:Literal ID="Literal1" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"LastName") %>'></asp:Literal>
    </label>
    </div>

    </td>
<td style="width:14%" class="add-img-td">

    <asp:LinkButton ID="img_ad" runat="server" class="thumbnail  img-responsive" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="lnk_action_Click"  >
        <asp:Image ID="Image1" runat="server" ImageUrl='<%# GetFirstImage(Convert.ToInt32(Eval("ad_ID"))) %>' />
    </asp:LinkButton>
   <%-- <a href="ads-details.html">
        <img class="thumbnail  img-responsive" src="images/item/FreeGreatPicture.com-46407-nexus-4-starts-at-199.jpg" alt="img"></a>--%></td>
<td style="width:58%" class="ads-details-td"><div>
<p><strong>
    <asp:Literal ID="lt_email" Visible="false" Text='<%#DataBinder.Eval(Container.DataItem,"log_email") %>' runat="server"></asp:Literal>
    <asp:LinkButton ID="lnk_adName" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="lnk_action_Click" Text='<%# DataBinder.Eval(Container.DataItem,"ProName") %>' ></asp:LinkButton></strong></p>
<p> <strong> Item Quantity </strong>:<asp:Literal ID="lt_quan" Text='<%#DataBinder.Eval(Container.DataItem,"quan") %>' runat="server"></asp:Literal>
</p>
<p><strong> Brand Name:</strong><asp:Literal ID="lt_country" Text='<%# DataBinder.Eval(Container.DataItem,"cmp_Name") %>' runat="server"></asp:Literal>  </p>
</div></td>
    <td style="width:16%" class="price-td">
        <div>
            <strong>
                <asp:Literal ID="lt_days"  Text='<%# GetRemainingDays(Eval("date").ToString()) %>'  runat="server"></asp:Literal></strong>
        </div>
        </td>
<td style="width:16%" class="price-td"><div><strong>$
    <asp:Literal ID="lt_price" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"pr_Price") %>'></asp:Literal> </strong></div></td>
<td style="width:10%" class="action-td"><div>
<p>
    <asp:LinkButton ID="lnk_view" class="btn btn-primary btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="lnk_action_Click" CommandName="view"><i class="fa fa-edit" ></i>View</asp:LinkButton>
    <%--<a class="btn btn-primary btn-xs"> <i class="fa fa-edit"></i> Edit </a>--%>

</p>

<p>
    <asp:LinkButton ID="lnk_cancel" class="btn btn-danger btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="lnk_action_Click" CommandName="Cancel"> <i class=" fa fa-trash"></i> Cancel</asp:LinkButton> 
    <%--<a class="btn btn-danger btn-xs"> <i class=" fa fa-trash"></i> Delete </a>--%>

</p>
</div></td>
</tr>
            </ItemTemplate>
    </asp:Repeater>

</tbody>
</table>
</div>
<ul class="pagination pull-right">
<li><a href="#"><i class="fa fa-chevron-left"></i></a></li>
<li><a href="#">1</a></li>
<li><a href="#">2</a></li>
<li><a href="#">3</a></li>
<li><a href="#">4</a></li>
<li><a href="#">5</a></li>
<li><a href="#"><i class="fa fa-chevron-right"></i></a></li>
</ul>
</div>
</div>
</div>
</div>

</asp:Content>
