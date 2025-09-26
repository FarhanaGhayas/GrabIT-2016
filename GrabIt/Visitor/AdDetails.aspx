<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPage.Master" AutoEventWireup="true" CodeBehind="AdDetails.aspx.cs" Inherits="GrabIt.Visitor.AdDetails" %>
    <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    
<div class="main-container">
    
    <div class="container">
        
      
        <ol class="breadcrumb pull-left">
        <li><a href="#"><i class="icon-home fa"></i></a></li>
        <li><a href="CategoryDetails.aspx">All Ads</a></li>
        <li><a href="CategoryDetails.aspx">Electronics</a></li>
        </ol>
    <div class="pull-right backtolist"><a href="CategoryDetails.aspx"> <i class="fa fa-angle-double-left"></i> Back to Results</a></div>
    </div>
    <div class="container">
    <div class="row">
    <div class="col-sm-9 page-content col-thin-right">
    <div class="inner inner-box ads-details-wrapper">
    <h2>
   <asp:Literal ID="lt_adName" runat="server"></asp:Literal> <small class="label label-default adlistingtype">Company ad</small> </h2>
    <span class="info-row"> <span class="date"><i class=" icon-clock"> </i> Today 1:21 pm </span> - <span class="category"> <asp:Literal ID="lt_categ" runat="server"></asp:Literal></span>- <span class="item-location"><i class="fa fa-map-marker"></i> <asp:Literal ID="lt_loc" runat="server"></asp:Literal> </span> </span>
    <div class="ads-image">
    <h1 class="pricetag"> <asp:Literal ID="lt_price" runat="server"></asp:Literal></h1>
    <ul class="bxslider">
    <li>
        <asp:Image ID="Image1" runat="server" /></li>
    <li><asp:Image ID="Image2" runat="server" /></li>
    <li><asp:Image ID="Image3" runat="server" /></li>
    </ul>
    <div id="bx-pager">
    <a class="thumb-item-link" data-slide-index="0" href="#"><asp:Image ID="Image4" runat="server" /></a>
    <a class="thumb-item-link" data-slide-index="1" href="#"><asp:Image ID="Image5" runat="server" /></a>
    <a class="thumb-item-link" data-slide-index="2" href="#"><asp:Image ID="Image6" runat="server" /></a>
    </div>
    </div>
 
    <div class="Ads-Details">
    <h5 class="list-title"><strong>Ads Detsils</strong></h5>
    <div class="row">
    <div class="ads-details-info col-md-8">
    <p>
        <asp:Literal ID="lt_desc" runat="server"></asp:Literal></p>
   
    
    </div>


    <div class="col-md-4">
        <aside class="panel panel-body panel-details">
            <ul>
            <li>
            <p class=" no-margin "><strong>Price:</strong> <asp:Literal ID="lt_price2" runat="server"></asp:Literal></p>
            </li>
            <li>
            <p class="no-margin"><strong>Type:</strong> <asp:Literal ID="lt_categ2" runat="server"></asp:Literal></p>
            </li>
            <li>
            <p class="no-margin"><strong>Location:</strong> <asp:Literal ID="lt_loc2" runat="server"></asp:Literal> </p>
            </li>
            <li>
            <p class=" no-margin "><strong>Condition:</strong> <asp:Literal ID="lt_cond" runat="server"></asp:Literal></p>
            </li>
            <li>
            <p class="no-margin"><strong>Brand:</strong> <asp:Literal ID="lt_comp" runat="server"></asp:Literal></p>
            </li>
            </ul>
        </aside>
        <div class="ads-action">
            <ul class="list-border">
            <li>
                <asp:LinkButton ID="lnk_adsbyuser" runat="server" class=" fa fa-user">More ads by User</asp:LinkButton>
           </li>
            <li>
                <asp:LinkButton ID="lnk_savead" runat="server" class=" fa fa-heart" OnClick="lnk_savead_Click">Save ad </asp:LinkButton>
                </li>
              
            <li>
                <asp:LinkButton ID="lnk_Sharead" runat="server" class="fa fa-share-alt" OnClick="lnk_Sharead_Click">Share ad</asp:LinkButton>
             </li>
            <li><a href="#reportAdvertiser" data-toggle="modal"> <i class="fa icon-info-circled-alt"></i> Report abuse </a> </li>
            </ul>
        </div>
    </div>
    </div>
    <div class="content-footer text-left"> <a class="btn  btn-default" data-toggle="modal" href="#contactAdvertiser"><i class=" icon-mail-2"></i> Send a message </a> <a class="btn  btn-info"><i class=" icon-phone-1"></i> 01680 531 352 </a> </div>
    </div>
    </div>
 
    </div>
 
    <div class="col-sm-3  page-sidebar-right">
    <aside>
    <div class="panel sidebar-panel panel-contact-seller">
    <div class="panel-heading">Contact Seller</div>
    <div class="panel-content user-info">
    <div class="panel-body text-center">
    <div class="seller-info">
    <h3 class="no-margin">Richard Aki</h3>
    <p>Location: <strong>New York</strong></p>
    <p> Joined: <strong>12 Mar 2009</strong></p>
    </div>
    <div class="user-ads-action"> <a href="#contactAdvertiser" data-toggle="modal" class="btn   btn-default btn-block"><i class=" icon-mail-2"></i> Send a message </a> <a class="btn  btn-info btn-block"><i class=" icon-phone-1"></i> 01680 531 352 </a> </div>
    </div>
    </div>
    </div>
    <div class="panel sidebar-panel">
    <div class="panel-heading">Safety Tips for Buyers</div>
    <div class="panel-content">
    <div class="panel-body text-left">
    <ul class="list-check">
    <li> Meet seller at a public place </li>
    <li> Check the item before you buy</li>
    <li> Pay only after collecting the item</li>
    </ul>
    <p><a class="pull-right" href="#"> Know more <i class="fa fa-angle-double-right"></i> </a></p>
    </div>
    </div>
    </div>
 
    </aside>
    </div>
  
    </div>

       
    </div> 
    
</div>
 
 <%-- ********** Modal*************** --%>
     <%-- Modal For Share--%>
          <asp:Button ID="btnForModal" runat="server"  Text="click"  style ="display:none"/>
          <asp:Panel ID="Panel2" runat="server" CssClass="modalPopup" align="center" Width="500px" Height="250px" style ="display:none">
            <div class="modal-content">
            <div class="modal-header">
            <asp:Button ID="btncancl" runat="server" Text="Close"  class="btn btn-success pull-right" />
            <h4 class="modal-title"><i class=" icon-mail-2"></i>Share you ad  </h4>
            </div>
            <div class="modal-body">
               <div class="form-group">
                   <asp:ImageButton ID="im_facebook" runat="server" ImageUrl="~/images/fa.jpg" PostBackUrl="http://www.facebook.com/sharer.php?u=https://allaussiehiphop.files.wordpress.com/2014/05/grabit-logo-final.jpg" />
                   <asp:ImageButton ID="im_twitter" runat="server" ImageUrl="~/images/tw.jpg" PostBackUrl="http://twitter.com/share?url=https://allaussiehiphop.files.wordpress.com/2014/05/grabit-logo-final.jpg"/>
                   <asp:ImageButton ID="im_linkedin" runat="server" ImageUrl="~/images/li.jpg" PostBackUrl="http://www.facebook.com/sharer.php?u=https://allaussiehiphop.files.wordpress.com/2014/05/grabit-logo-final.jpg"/>
                   <asp:ImageButton ID="im_googleplus" runat="server" ImageUrl="~/images/go.jpg" PostBackUrl="http://www.facebook.com/sharer.php?u=https://allaussiehiphop.files.wordpress.com/2014/05/grabit-logo-final.jpg"/>
                </div>
            </div>
           
            <%--<div class="modal-footer">
                <asp:Button ID="btnLoginTwitter" runat="server" Text="Login With Twitter " class="btn btn-success pull-right"  OnClick="btnLoginTwitter_Click"/> 
                &nbsp; &nbsp; &nbsp; <asp:Button ID="btnSignin" runat="server" Text="Sign Up   " PostBackUrl="~/Visitor/Signup.aspx" class="btn btn-success pull-right" />
              
         
            </div> --%> 
            </div>
          </asp:Panel>
        <asp:ModalPopupExtender ID="Modal_Share" runat="server" PopupControlID="Panel2"  TargetControlID="btnForModal" 
    CancelControlID="btncancl" BackgroundCssClass="modalBackground" BehaviorID="modalpopup"> </asp:ModalPopupExtender>

    <%-- Modal for reposrt issue --%>
<div class="modal fade" id="reportAdvertiser" tabindex="-1" role="dialog">
<div class="modal-dialog">
<div class="modal-content">
<div class="modal-header">
<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">Close</span></button>
<h4 class="modal-title"><i class="fa icon-info-circled-alt"></i> There's something wrong with this ads? </h4>
</div>
<div class="modal-body">

<div class="form-group">
<label for="report-reason" class="control-label">Reason:</label>
    <asp:DropDownList ID="ddlreportreason" runat="server" class="form-control">
        <asp:ListItem>Select a reason</asp:ListItem>
        <asp:ListItem>Item unavailable</asp:ListItem>
        <asp:ListItem>Fraud</asp:ListItem>
        <asp:ListItem>Duplicate</asp:ListItem>
        <asp:ListItem>Spam</asp:ListItem>
        <asp:ListItem>Wrong category</asp:ListItem>
        <asp:ListItem>Other</asp:ListItem>
    </asp:DropDownList>
<%--<select name="report-reason" id="report-reason" class="form-control">
<option value="">Select a reason</option>
<option value="soldUnavailable">Item unavailable</option>
<option value="fraud">Fraud</option>
<option value="duplicate">Duplicate</option>
<option value="spam">Spam</option>
<option value="wrongCategory">Wrong category</option>
<option value="other">Other</option>
</select>--%>
</div>
<div class="form-group">
<label for="recipient-email" class="control-label">Your Name</label>
    <asp:TextBox ID="txtreportemail" runat="server"  maxlength="60" class="form-control" ></asp:TextBox>

</div>
<div class="form-group">
<label for="message-text2" class="control-label">Message <span class="text-count">(300) </span>:</label>
    <asp:TextBox ID="txtreport" runat="server" class="form-control" TextMode="MultiLine"></asp:TextBox>

</div>

</div>
<div class="modal-footer">
<button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>
    <asp:Button ID="btnreport" runat="server" Text="Send Report"  class="btn btn-success pull-right" OnClick="btnreport_Click"/>

</div>
</div>
</div>
</div>
 
     <%-- Modal for Contact adviser --%>
<div class="modal fade" id="contactAdvertiser" tabindex="-1" role="dialog">
<div class="modal-dialog">
<div class="modal-content">
<div class="modal-header">
<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">Close</span></button>
<h4 class="modal-title"><i class=" icon-mail-2"></i> Contact advertiser </h4>
</div>
<div class="modal-body">

<div class="form-group">
<label for="recipient-name" class="control-label">Name:</label>
    <asp:TextBox ID="txtmsgname" class="form-control required" runat="server" placeholder="Your name" data-placement="top" data-trigger="manual" data-content="Must be at least 3 characters long, and must only contain letters."></asp:TextBox>

<div class="form-group">
<label for="message-text" class="control-label">Message <span class="text-count">(300) </span>:</label>
    <asp:TextBox ID="txtmsg" runat="server" class="form-control"  placeholder="Your message here.." data-placement="top" data-trigger="manual"></asp:TextBox>
<%--<textarea class="form-control" id="message-text" placeholder="Your message here.." data-placement="top" data-trigger="manual"></textarea>--%>
</div>
<div class="form-group">
<p class="help-block pull-left text-danger hide" id="form-error">&nbsp; The form is not valid. </p>
</div>

</div>
<div class="modal-footer">
<button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>
    <asp:Button ID="btnSendMsg" runat="server" Text="Send Message!" class="btn btn-success pull-right" OnClick="btnSendMsg_Click"/>
<%--<button type="submit" class="btn btn-success pull-right">Send message!</button>--%>
</div>
</div>
</div>
</div>
 
 </div>
 

 
</asp:Content>
