<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPagePanel.Master" AutoEventWireup="true" CodeBehind="AdPost.aspx.cs" Inherits="GrabIt.Visitor.AdPost" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="col-sm-9 page-content">
<div class="inner-box">
<div class="row">
    <div class="inner-box category-content">
    <h2 class="title-2 uppercase"><strong> <i class="icon-docs"></i> Post a Free Classified Ad</strong> </h2>
        <div class="row">
        <div class="col-sm-12">

        <div class="form-group">
        <label class="col-md-3 control-label">Category</label>
        <div class="col-md-8">
            <asp:DropDownList ID="ddl_Categ" runat="server" class="form-control"></asp:DropDownList>
       <%-- <select name="category-group" id="category-group" class="form-control">
        <option value="0" selected="selected"> Select a category... </option>
        </select>--%>
        </div>
            
        </div>

    <br /><br />
     <%--   <div class="form-group">
        <label class="col-md-3 control-label">Add Type</label>
        <div class="col-md-8">
                <label class="radio-inline" for="radios-0">
                <input name="radios" id="radios-0" value="Private" checked="checked" type="radio">
                Private </label>
                <label class="radio-inline" for="radios-1">
                <input name="radios" id="radios-1" value="Business" type="radio">
                Business </label>
        </div>
            <br />
        </div>--%>
        <div class="form-group">
        <label class="col-md-3 control-label" for="Adtitle">Ad title</label>
        <div class="col-md-8">
            <asp:TextBox ID="txt_title" runat="server" placeholder="Ad title" class="form-control input-md" ></asp:TextBox>
        <span class="help-block">A great title needs at least 60 characters. </span> </div>
        </div>
    <br /><br />
    
        <div class="form-group">
        <label class="col-md-3 control-label" for="textarea">Describe ad </label>
        <div class="col-md-8">
            <asp:TextBox ID="txt_desc"  class="form-control" runat="server" TextMode="MultiLine" placeholder="Describe what makes your ad unique" ></asp:TextBox>
        
        </div>
        </div>

     <div class="form-group">
        <label class="col-md-3 control-label">Condition</label>
        <div class="col-md-8">
            <asp:DropDownList ID="dl_cond" runat="server"  class="form-control">
                <asp:ListItem>New</asp:ListItem>
                <asp:ListItem>Used</asp:ListItem>
            </asp:DropDownList>
      
     
        </div>
            
        </div>
     <br /><br />  <br />
        <div class="form-group">
        <label class="col-md-3 control-label" for="Price">Price</label>
        <div class="col-md-4">
        <div class="input-group"> <span class="input-group-addon">$</span>
            <asp:TextBox ID="txt_price" runat="server" class="form-control"></asp:TextBox>
      
        </div>
        </div>
      
        </div>

            <div class="form-group">
        <label class="col-md-3 control-label" for="textarea">Quantity </label>
        <div class="col-md-8">
            <asp:TextBox ID="txtQuan"  class="form-control" runat="server" ></asp:TextBox>
        
        </div>
        </div>
  <br /><br />
          <br />  <p class="control-label"> <b> &nbsp;&nbsp; Upload the Front Picture first </b></p>
           
        <div class="form-group">
        <label class="col-md-3 control-label" for="textarea"> Pictures </label>
        <div class="col-md-8">
        <div class="mb10">
            <asp:FileUpload ID="fu_1" runat="server" />
        <%--<input id="input-upload-img1" type="file" class="file" data-preview-file-type="text">--%>
        </div>
        <div class="mb10">
        <asp:FileUpload ID="fu_2" runat="server" />
        </div>
        <div class="mb10">
        <asp:FileUpload ID="fu_3" runat="server" />
        </div>
        <%--<div class="mb10">
        <asp:FileUpload ID="fu_4" runat="server" />
        </div>
        <div class="mb10">
        <asp:FileUpload ID="fu_5" runat="server" />
        </div>--%>
        <p class="help-block">Add up to 3 photos. Use a real image of your product, not catalogs.</p>
        </div>
        </div>

     <br /><br /> <br /><br /><br /><br /> <br /><br />
    <div class="well">
<h3><i class=" icon-certificate icon-color-1"></i> Mark No of Days </h3>
<p>Premium ads help sellers promote their product or service by getting their ads more visibility with more
buyers and sell what they want faster. <a href="help.html">Learn more</a></p>
<div class="form-group">
<table class="table table-hover checkboxtable">

    <%--<asp:Repeater ID="rpr_adPrice" runat="server">
        <ItemTemplate>
        <tr>
            <td>
                <div class="radio">
                <label>
                    <asp:RadioButton ID="rb_price1" runat="server" ValidationGroup="type"  GroupName="type" Text='<%# DataBinder.Eval(Container.DataItem,"pr_days") %>'/>
                     <strong>
                         <asp:Literal ID="lt_prID" Visible="false" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"pr_ID") %>'></asp:Literal> </strong> </label>
                </div>

            </td>
            <td>
                <p>
                    <asp:Literal ID="Literal1" runat="server" Text='<%# DataBinder.Eval(Container.DataItem,"pr_price") %>'></asp:Literal></p>
            </td>
        </tr>
            </ItemTemplate>
    </asp:Repeater>--%>

    <asp:RadioButtonList ID="rdPrice" runat="server"></asp:RadioButtonList>


<%--<tr>
<td><div class="radio">
<label>
<asp:RadioButton ID="rb_price2" runat="server" GroupName="type"/>
<strong>Urgent Ad </strong> </label>
</div></td>
<td><p>$10.00</p></td>
</tr>
<tr>
<td><div class="radio">
<label>
<asp:RadioButton ID="rb_price3" runat="server" GroupName="type"/>
<strong>Top of the Page Ad </strong> </label>
</div></td>
<td><p>$20.00</p></td>
</tr>
<tr>
<td><div class="radio">
<label>
<asp:RadioButton ID="rb_price4" runat="server" GroupName="type"/>
<strong>Top of the Page Ad + Urgent Ad </strong> </label>
</div></td>
<td><p>$40.00</p></td>
</tr>--%>
<tr>
<td><div class="form-group">
<div class="col-md-8">
<select class="form-control" name="Method" id="PaymentMethod">
<option value="2">Select Payment Method</option>
<option value="3">Credit / Debit Card </option>
<option value="5">Paypal</option>
</select>
</div>
</div></td>
<td><p> <strong>Payable Amount : $40.00</strong></p></td>
</tr>
</table>
</div>
</div>

 
<div class="form-group">
<label class="col-md-3 control-label"></label>
<div class="col-md-8">
    <asp:LinkButton ID="lnk_adpost" runat="server" class="btn btn-success btn-lg" OnClick="lnk_adpost_Click">Submit</asp:LinkButton>
     </div>
</div>
</div></div>
    </div>
    </div></div>



</asp:Content>
