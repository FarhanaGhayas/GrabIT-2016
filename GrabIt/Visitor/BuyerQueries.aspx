<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPagePanel.Master" AutoEventWireup="true" CodeBehind="BuyerQueries.aspx.cs" Inherits="GrabIt.Visitor.BuyerQueries" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="col-sm-9 page-content">
<div class="inner-box">
<h2 class="title-2"><i class="icon-folder-close"></i> Buyer Queries </h2>
<div class="table-responsive">
<%--<div class="table-action">
    <label for="checkAll">
<input type="checkbox" onclick="checkAll(this)" id="checkAll"/>
Select: All | <a href="#" class="btn btn-xs btn-danger">Delete <i class="glyphicon glyphicon-remove "></i></a> </label>
<div class="table-search pull-right col-xs-7">
<div class="form-group">
<label class="col-xs-5 control-label text-right">Search <br/>
<a title="clear filter" class="clear-filter" href="#clear">[clear]</a> </label>
<div class="col-xs-7 searchpan">
<input type="text" class="form-control" id="filter" />
</div>
</div>
</div>
</div>--%>
<table id="addManageTable" class="table table-striped table-bordered add-manage-table table demo" data-filter="#filter" data-filter-text-only="true">
<thead>
<tr>
<th data-type="numeric" data-sort-initial="true"> </th>
<th> Advertise </th>
<th data-sort-ignore="true"> User Query</th>
<th data-type="numeric"> Response </th>

</tr>
</thead>
<tbody>
    
    <asp:Repeater ID="rpr_quries" runat="server">
    <ItemTemplate>
    <%--tr>
        <td style="width:2%" class="add-img-selector">
            <div class="checkbox">
            <label>
            <input type="checkbox">
            </label>
            </div>
        </td>--%>
        <td style="width:14%" class="add-img-td">

            <asp:LinkButton ID="img_ad" runat="server" class="thumbnail  img-responsive" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click"  >
                <asp:Image ID="Image1" runat="server" ImageUrl='<%#GetFirstImage(Convert.ToInt32(Eval("ad_ID"))) %>'/>
            </asp:LinkButton>
        
        </td>
        <td style="width:58%" class="ads-details-td">
            <div>
            <p><strong>
             <asp:LinkButton ID="lnk_adName" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" Text='<%# DataBinder.Eval(Container.DataItem,"subject") %>' ></asp:LinkButton></strong></p>
            <p>
                <asp:Literal ID="lt_msg" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"body") %>'></asp:Literal></p>
                <p> <strong> Posted On </strong>:
            <asp:Literal ID="lt_date" Text='<%# DataBinder.Eval(Container.DataItem,"date") %>' runat="server"></asp:Literal><asp:Literal ID="lt_time" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"time") %>'></asp:Literal></p>
            <p> <strong>Visitor Name </strong>: <asp:Literal ID="Literal1" Text='<%# DataBinder.Eval(Container.DataItem,"twt_Name") %>' runat="server"></asp:Literal>  </p>
            </div>
        </td>
        <td style="width:10%" class="action-td">
            <div>
            <p>
                <asp:LinkButton ID="lnk_reply" class="btn btn-primary btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" CommandName="Reply"><i class="fa fa-edit" ></i>Reply</asp:LinkButton>
                <%--<a class="btn btn-primary btn-xs"> <i class="fa fa-edit"></i> Edit </a>--%>

            </p>
            
            <p>
                <asp:LinkButton ID="lnk_delete" class="btn btn-danger btn-xs" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>' OnClick="img_ad_Click" CommandName="Delete"> <i class=" fa fa-trash"></i> Delete</asp:LinkButton> 
                <%--<a class="btn btn-danger btn-xs"> <i class=" fa fa-trash"></i> Delete </a>--%>

            </p>
            </div>
        </td>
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
 


</asp:Content>
