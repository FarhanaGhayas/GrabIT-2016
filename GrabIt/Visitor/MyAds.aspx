<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPagePanel.Master" AutoEventWireup="true" CodeBehind="MyAds.aspx.cs" Inherits="GrabIt.Visitor.MyAds" %>
    <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
<div class="col-sm-9 page-content">
<div class="inner-box">
<h2 class="title-2"><i class="icon-docs"></i> My Ads </h2>
<div class="table-responsive">
<div class="table-action">
<label for="checkAll">
<input type="checkbox" onclick="checkAll(this)" id="checkAll">
Select: All | <a href="#" class="btn btn-xs btn-danger">Delete <i class="glyphicon glyphicon-remove "></i></a> </label>
<div class="table-search pull-right col-xs-7">
<div class="form-group">
<label class="col-xs-5 control-label text-right">Search <br/>
<a title="clear filter" class="clear-filter" href="#clear">[clear]</a> </label>
<div class="col-xs-7 searchpan">
<input type="text" class="form-control" id="filter">
</div>
</div>
</div>
</div>
<table id="addManageTable" class="table table-striped table-bordered add-manage-table table demo" data-filter="#filter" data-filter-text-only="true">
<thead>
<tr>
<th data-type="numeric" data-sort-initial="true"> </th>
<th> Photo </th>
<th data-sort-ignore="true"> Adds Details </th>
<th data-type="numeric"> Price </th>
<th> Option </th>
</tr>
</thead>
<tbody>
    <asp:Repeater ID="rpr_myads" runat="server">
        <ItemTemplate>
<tr>
<td style="width:2%" class="add-img-selector"><div class="checkbox">
<label>
<input type="checkbox">
</label>
</div></td>
<td style="width:14%" class="add-img-td">

    <asp:LinkButton ID="img_ad" runat="server" class="thumbnail  img-responsive" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click"  >
        <asp:Image ID="Image1" runat="server" ImageUrl='<%#GetFirstImage(Convert.ToInt32(Eval("ad_ID"))) %>' />
    </asp:LinkButton>
   <%-- <a href="ads-details.html">
        <img class="thumbnail  img-responsive" src="images/item/FreeGreatPicture.com-46407-nexus-4-starts-at-199.jpg" alt="img"></a>--%></td>
<td style="width:58%" class="ads-details-td"><div>
<p><strong>
    <asp:LinkButton ID="lnk_adName" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" Text='<%# DataBinder.Eval(Container.DataItem,"ad_ProductName") %>' ></asp:LinkButton></strong></p>
<p> <strong> Item Quantity: </strong>:<asp:Literal ID="lt_quan" Text='<%#DataBinder.Eval(Container.DataItem,"ad_quan") %>' runat="server"></asp:Literal>
</p>
<p><strong> Posted On: </strong><asp:Literal ID="lt_country" Text='<%# DataBinder.Eval(Container.DataItem,"date") %>' runat="server"></asp:Literal>  </p></div></td>
<td style="width:16%" class="price-td"><div><strong>
    $<asp:Literal ID="lt_price" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"ad_price") %>' ></asp:Literal> </strong></div></td>
<td style="width:10%" class="action-td"><div>
<p>
    <%--<asp:LinkButton ID="lnk_edit" class="btn btn-primary btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" CommandName="Edit"><i class="fa fa-edit" ></i>Edit</asp:LinkButton>--%>
    <%--<a class="btn btn-primary btn-xs"> <i class="fa fa-edit"></i> Edit </a>--%>

</p>
<p> 
    <asp:LinkButton ID="lnk_share" class="btn btn-info btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" CommandName="Share"> <i class="fa fa-mail-forward"></i>Share</asp:LinkButton>
    <%--<a class="btn btn-info btn-xs"> <i class="fa fa-mail-forward"></i> Share </a>--%>

</p>
<p>
    <asp:LinkButton ID="lnk_delete" class="btn btn-danger btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" CommandName="Delete"> <i class=" fa fa-trash"></i> Delete</asp:LinkButton> 
    <%--<a class="btn btn-danger btn-xs"> <i class=" fa fa-trash"></i> Delete </a>--%>

</p>
</div></td>
</tr>
            </ItemTemplate>
    </asp:Repeater>
</tbody>
</table>
</div>
 
</div>
</div>

 

 

 
<script src="assets/js/footablecd98.js?v=2-0-1" type="text/javascript"></script>
<script src="assets/js/footable.filtercd98.js?v=2-0-1" type="text/javascript"></script>
<script type="text/javascript">
    $(function () {
        $('#addManageTable').footable().bind('footable_filtering', function (e) {
            var selected = $('.filter-status').find(':selected').text();
            if (selected && selected.length > 0) {
                e.filter += (e.filter && e.filter.length > 0) ? ' ' + selected : selected;
                e.clear = !e.filter;
            }
        });

        $('.clear-filter').click(function (e) {
            e.preventDefault();
            $('.filter-status').val('');
            $('table.demo').trigger('footable_clear_filter');
        });

    });
</script>
 
<script>

    function checkAll(bx) {
        var chkinput = document.getElementsByTagName('input');
        for (var i = 0; i < chkinput.length; i++) {
            if (chkinput[i].type == 'checkbox') {
                chkinput[i].checked = bx.checked;
            }
        }
    }

</script>
 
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

</asp:Content>
