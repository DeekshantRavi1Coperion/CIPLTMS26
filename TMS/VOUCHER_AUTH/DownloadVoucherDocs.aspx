<%@ Page Title="CIPLTMS - Download Voucher Docs" Language="C#" MasterPageFile="~/HOME.master"
    AutoEventWireup="true"
    CodeFile="DownloadVoucherDocs.aspx.cs" Inherits="VOUCHER_AUTH_DownloadVoucherDocs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <link rel="icon" href="../Images/Icons/Icon04.png" />

    <script src="../../../Scripts/NumericValidation.js" type="text/javascript"></script>
    <link href="../../../Styles/ClearCrossInTextbox.css" rel="stylesheet" />

    <link href="../../Styles/form.css" rel="stylesheet" />
    <link href="../../Styles/filter.css" rel="stylesheet" />
    <link href="../../Styles/grid.css" rel="stylesheet" />
    <link href="../../Styles/popup.css" rel="stylesheet" />

    <style type="text/css">
        .modalBackground {
            background-color: Gray;
            filter: alpha(opacity=80);
            opacity: 0.8;
            z-index: 1000;
        }
    </style>



    <script type="text/javascript">

        function ValidateVoucherNo() {
            var val = document.getElementById('<%=txtVoucherNumberToS.ClientID %>').value;
            if (val == '') {
                document.getElementById('<%=txtVoucherNumberToS.ClientID %>').style.borderColor = "#F7627F";
                return true;
            }
            else {
                document.getElementById('<%=txtVoucherNumberToS.ClientID %>').style.borderColor = "";
                return false;
            }
        }



        function ValidateAll() {

            var check = true;

            if (ValidateVoucherNo()) {
                return false
            }

            return check;
        }
    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <asp:ToolkitScriptManager ID="ScriptManager2" runat="server">
    </asp:ToolkitScriptManager>
    <asp:HiddenField ID="hdConfirmValue" runat="server" Value="0" />
    <%-- <asp:UpdatePanel ID="uppanel" runat="server">
        <contenttemplate>--%>


    <div class="page-layout">

        <div class="filter-grid-container">
            <fieldset class="filter-card">
                <legend>Filters</legend>

                <div class="form-filter-grid">

                    <label>Voucher Type:</label>
                    <asp:DropDownList ID="ddlVoucherTypeToS" runat="server"
                        CssClass="form-control">
                    </asp:DropDownList>

                    <label>Voucher Number:</label>
                    <asp:TextBox ID="txtVoucherNumberToS" runat="server"
                        CssClass="form-control"
                        TextMode="MultiLine" Rows="50">
                    </asp:TextBox>

                </div>

            </fieldset>
            <div class="full-width button-group">

                <asp:Button ID="btnSearch" CssClass="button" Width="100%" runat="server"
                    Text="Search"
                    OnClientClick="return ValidateAll();"
                    OnClick="btnSearch_Click" />

                <asp:CheckBox ID="chkSelectDeselectVouchers" Text="Tag All Vouchers"
                    runat="server" AutoPostBack="true"
                    OnCheckedChanged="chkSelectDeselectVouchers_CheckedChanged" />

                <asp:Button ID="btnDownloadAllSelected" CssClass="button" 
                    Width="100%" runat="server"
                    Text="Download Seleted"
                    OnClick="btnDownloadAllSelected_Click" />

            </div>
        </div>

        <fieldset class="employee-grid-fieldset">
            <legend>Download Vouchers:
                    <asp:Label ID="lblRecords" runat="server" Text="Records[0]" />
            </legend>

            <div class="employee-grid-container">
                <div align="center">
                    <asp:Panel ID="pnlMsg" Visible="false" runat="server">
                        <asp:Label ID="lblMsg" runat="server" Font-Bold="true" Font-Size="Large" />
                    </asp:Panel>
                </div>
                <asp:GridView
                    ID="gvVouchersList"
                    runat="server"
                    AutoGenerateColumns="false"
                    CellPadding="4"
                    CssClass="employee-grid"
                    ForeColor="#333333" GridLines="Both" Width="100%"
                    HorizontalAlign="Center"
                    OnRowCommand="gvVouchersList_RowCommand"
                    OnRowDataBound="gvVouchersList_RowDataBound">

                    <RowStyle BackColor="#E3EAEB" HorizontalAlign="Left" />
                    <RowStyle BackColor="#E3EAEB" HorizontalAlign="Left" />
                    <FooterStyle BackColor="#1C5E55" ForeColor="White" Font-Bold="True" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <EditRowStyle BackColor="#7C6F57" />
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>

                        <asp:TemplateField
                            HeaderText="Select"
                            HeaderStyle-HorizontalAlign="Center"
                            ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:CheckBox runat="server" ID="chkSelectVoucher" />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Sl No."
                            HeaderStyle-HorizontalAlign="Center"
                            ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblSlNo" runat="server" Text='<%# Eval("SR_NO") %>' />
                                <asp:Label ID="lblVoucherId" runat="server" Text='<%# Eval("PID") %>' Visible="false" />
                                <asp:Label ID="lblVoucherNo" runat="server" Text='<%# Eval("VOUCHER_NO") %>' Visible="false" />
                                <asp:Label ID="lblVoucherDate" runat="server" Text='<%# Eval("VOUCHER_DATE") %>' Visible="false" />
                                <asp:Label ID="lblVoucherTypeId" runat="server" Text='<%# Eval("TYPE_FID") %>' Visible="false" />
                                <asp:Label ID="lblDocCounts" runat="server" Text='<%# Eval("DOC_COUNTS") %>' Visible="false" />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Zoom" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>

                                <table width="10%" id="tblViewDetail" runat="server">
                                    <tr>
                                        <td>
                                            <asp:ImageButton ID="btnViewDetail" Height="20px" Width="20px"
                                                CommandArgument="ViewDETAIL"
                                                runat="server" ImageUrl="~/Images/viewdetails.png"
                                                ToolTip="View Details" />
                                        </td>
                                        <td><b>[<asp:Label ID="lblDocumentsCount" runat="server" Text='<%# Eval("DOC_COUNTS") %>' />]</b></td>
                                    </tr>
                                </table>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField
                            HeaderText="Download"
                            HeaderStyle-HorizontalAlign="Center"
                            ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:ImageButton ID="imgBtnDownloadAllDocuments"
                                    CommandArgument="DOWNLOAD_ALL_DOCUMENTS"
                                    runat="server"
                                    ImageUrl="~/Images/Download/download3.png"
                                    Height="20px"
                                    Width="20px"
                                    ToolTip="Download All Documents" />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="VOUCHER_NO" HeaderText="Voucher No." />
                        <asp:BoundField DataField="VOUCHER_DATE" HeaderText="Voucher Date" />
                        <asp:BoundField DataField="VOUCHER_TYPE" HeaderText="Voucher Type" />

                    </Columns>
                    <FooterStyle BackColor="#1C5E55" ForeColor="White" Font-Bold="True" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <EditRowStyle BackColor="#7C6F57" />
                    <AlternatingRowStyle BackColor="White" />
                </asp:GridView>


            </div>

        </fieldset>
    </div>






    <%-- SHOW & AUTHORIZE VOUCHER START--%>
    <asp:Button ID="btnShowAuthorizeVoucher" runat="server" Style="display: none" />
    <asp:ModalPopupExtender
        ID="mpeAuthorizeVoucher"
        runat="server"
        TargetControlID="btnShowAuthorizeVoucher"
        BehaviorID="mpeAuthorizeVoucherBID"
        PopupControlID="pnlViewAuthorizeVoucherPopup"
        CancelControlID="imgBtnCancelAuthorizeVoucher"
        BackgroundCssClass="modalBackground">
    </asp:ModalPopupExtender>
    <asp:Panel ID="pnlViewAuthorizeVoucherPopup" runat="server"
        CssClass="popup-edit">

        <table width="100%">
            <tr>
                <td align="right">
                    <asp:ImageButton ID="imgBtnCancelAuthorizeVoucher" ImageUrl="~/Images/cancelled_img.png" runat="server" />
                </td>
            </tr>
        </table>

        <div class="form-entry-container">
            <fieldset class="form-popup-card">

                <legend>Attached Files
                    [<asp:Label ID="lblVoucherNoToAS" runat="server" />]
                </legend>

                <div class="popup-grid-container">

                    <div id="divAttachedFiles" runat="server">
                        <asp:GridView
                            CssClass="popup-grid"
                            ID="gvAttachedFiles"
                            runat="server"
                            AutoGenerateColumns="false"
                            CellPadding="4"
                            ForeColor="#333333" GridLines="Both"
                            Width="100%"
                            HorizontalAlign="Center"
                            OnRowDataBound="gvAttachedFiles_RowDataBound"
                            OnRowCommand="gvAttachedFiles_RowCommand">
                            <RowStyle BackColor="#E3EAEB" HorizontalAlign="Left" />

                            <Columns>

                                <asp:TemplateField HeaderText="Sl No."
                                    HeaderStyle-HorizontalAlign="Center"
                                    ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSlNo" runat="server" Text='<%# Eval("SR_NO") %>' />
                                        <asp:Label ID="lblPID" runat="server" Text='<%# Eval("PID") %>' Visible="false" />

                                        <asp:Label ID="lblAttachedFileName" runat="server" Visible="false" Text='<%# Eval("FILE_NAME") %>' />

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField
                                    HeaderStyle-HorizontalAlign="Center"
                                    ItemStyle-HorizontalAlign="Center">

                                    <ItemTemplate>
                                        <asp:ImageButton ID="imgBtnAttachment1"
                                            Height="20px"
                                            Width="20px"
                                            CommandArgument="ViewATTACHMENT1"
                                            runat="server" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="FILE_NAME" HeaderText="File Name" />
                                <asp:BoundField DataField="ATTACHED_BY" HeaderText="Attached By" />
                                <asp:BoundField DataField="ATTACHED_ON" HeaderText="Attached On" />

                            </Columns>


                            <FooterStyle BackColor="#1C5E55" ForeColor="White" Font-Bold="True" />
                            <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                            <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                            <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                            <EditRowStyle BackColor="#7C6F57" />
                            <AlternatingRowStyle BackColor="White" />
                        </asp:GridView>

                    </div>

                </div>

            </fieldset>

        </div>

    </asp:Panel>
    <%-- SHOW & AUTHORIZE VOUCHER END--%>


    <asp:Button ID="btnShowImgFile" runat="server" Style="display: none" />
    <asp:ModalPopupExtender
        ID="ModalPopupExtender2"
        runat="server"
        TargetControlID="btnShowImgFile"
        PopupControlID="pnlViewImgFilePopup"
        CancelControlID="imgBtnCancelImgFile"
        BackgroundCssClass="modalBackground">
    </asp:ModalPopupExtender>
    <asp:Panel ID="pnlViewImgFilePopup" runat="server"
        CssClass="popup-pdf">
        <table width="100%">
            <tr>
                <td align="right">
                    <asp:ImageButton ID="imgBtnCancelImgFile" ImageUrl="~/Images/cancelled_img.png" runat="server" />
                </td>
            </tr>
        </table>
        <div class="popup-img">
            <asp:Image ID="imgFile" runat="server" />
        </div>
    </asp:Panel>


    <asp:Button ID="btnShowPDFFile" runat="server" Style="display: none" />
    <asp:ModalPopupExtender
        ID="ModalPopupExtender3"
        runat="server"
        TargetControlID="btnShowPDFFile"
        PopupControlID="pnlViewPDFFilePopup"
        CancelControlID="imgBtnCancelPDFFile"
        BackgroundCssClass="modalBackground">
    </asp:ModalPopupExtender>
    <asp:Panel ID="pnlViewPDFFilePopup" runat="server"
        CssClass="popup-pdf">
        <table width="100%">
            <tr>
                <td align="right">
                    <asp:ImageButton ID="imgBtnCancelPDFFile" ImageUrl="~/Images/cancelled_img.png" runat="server" />
                </td>
            </tr>
        </table>
        <iframe
            class="popup-iframe"
            id="iframeViewPDFFile"
            runat="server"></iframe>
    </asp:Panel>


    <asp:Button ID="btnViewInPDF" runat="server" Style="display: none" />
    <asp:ModalPopupExtender ID="mpeViewVoucherInPDF" runat="server" TargetControlID="btnViewInPDF"
        PopupControlID="pnlbtnViewInPDFPopup" CancelControlID="imgBtnViewInPDFPopup"
        BackgroundCssClass="modalBackground">
    </asp:ModalPopupExtender>
    <asp:Panel ID="pnlbtnViewInPDFPopup" runat="server"
        CssClass="popup-pdf">
        <table width="100%">
            <tr>
                <td align="right">
                    <asp:ImageButton ID="imgBtnViewInPDFPopup" ImageUrl="~/Images/cancelled_img.png"
                        runat="server" />
                </td>
            </tr>
        </table>
        <iframe
            class="popup-iframe"
            id="iframeVoucherInPDF"
            runat="server"></iframe>
    </asp:Panel>


    <%-- </contenttemplate>
    </asp:UpdatePanel>--%>
</asp:Content>
