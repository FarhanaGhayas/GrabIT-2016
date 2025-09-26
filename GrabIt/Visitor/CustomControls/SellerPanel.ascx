<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="SellerPanel.ascx.cs" Inherits="GrabIt.Visitor.Custom_Controls.SellerPanel" %>
<div class="collapse-box">
<h5 class="collapse-title"> My Ads <a href="#MyAds" data-toggle="collapse" class="pull-right"><i class="fa fa-angle-down"></i></a></h5>
<div class="panel-collapse collapse in" id="MyAds">
<ul class="acc-list">
<li><a href="MyAds.aspx"><i class="icon-docs"></i> My ads <span class="badge">
    <asp:Literal ID="lt_adcount" runat="server"></asp:Literal></span> </a></li>
<%--<li><a href="account-favourite-ads.html"><i class="icon-heart"></i> Favourite ads <span class="badge">42</span> </a></li>
<li><a href="account-saved-search.html"><i class="icon-star-circled"></i> Saved search <span class="badge">42</span> </a></li>--%>
<li><a href="CancelledRequests.aspx"><i class="icon-star-circled"></i> Cancelled Requests<span class="badge">
    <asp:Literal ID="lt_cancelledReqCount" runat="server"></asp:Literal></span></a></li>
<li><a href="PendingApproval.aspx"><i class="icon-hourglass"></i> Pending approval <span class="badge">
    <asp:Literal ID="lt_pendingcount" runat="server"></asp:Literal></span></a></li>
    <li><a href="BuyerQueries.aspx"><i class="icon-folder-close"></i> Buyer Queries <span class="badge">
    <asp:Literal ID="lt_queriescount" runat="server"></asp:Literal></span></a></li>
</ul>
</div>
</div>