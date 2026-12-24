<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UploadDocs.aspx.cs"
    Inherits="VOUCHER_AUTH_UploadDocs" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>


    <script type="text/javascript">

        function ValidateVoucherNo() {
            var value = document.getElementById('<%=txtVoucherNoToAS.ClientID %>').value;
            if (value == '') {
                document.getElementById('<%=txtVoucherNoToAS.ClientID %>').style.borderColor = "#F7627F";
                return true;
            }
            else {
                document.getElementById('<%=txtVoucherNoToAS.ClientID %>').style.borderColor = "";
                return false;
            }
        }

        function ValidateUsers() {
            var value = document.getElementById('<%=ddlUserToAS.ClientID %>').selectedIndex;
            if (value == '' || value == '0') {
                document.getElementById('<%=ddlUserToAS.ClientID %>').style.borderColor = "#F7627F";
                return true;
            }
            else {
                document.getElementById('<%=ddlUserToAS.ClientID %>').style.borderColor = "";
                return false;
            }
        }




        function ValidateFileAttachment1() {
            var allowedFiles = [".dxf", ".dwg", ".DXF", ".DWG", ".jpg", ".jpeg", ".bmp", ".png", ".gif", ".pdf", ".JPG", ".JPEG", ".BMP", ".PNG", ".GIF", ".PDF"];
            var regex = new RegExp("([a-zA-Z0-9\s_\\.\-:])+(" + allowedFiles.join('|') + ")$");
            var FileAttachment1 = document.getElementById('<%=uploadFileAttachmentToAS1.ClientID %>').value;
            var divfileAttachmentToAS1 = document.getElementById("divfileAttachmentToAS1");
            var lblfileAttachmentToAS1 = document.getElementById('<%=lblfileAttachmentToAS1.ClientID %>');



            if (FileAttachment1 == '') {
                document.getElementById('<%=uploadFileAttachmentToAS1.ClientID %>').style.borderColor = "";
                divfileAttachmentToAS1.style.display = "none";
                lblfileAttachmentToAS1.innerHTML = "";
                return false;
            }
            else {

                FileAttachment1 = FileAttachment1.split(" ").join("")
                FileAttachment1 = FileAttachment1.split("(").join("")
                FileAttachment1 = FileAttachment1.split(")").join("")

                if (!regex.test(FileAttachment1.toLowerCase())) {
                    document.getElementById('<%=uploadFileAttachmentToAS1.ClientID %>').style.borderColor = "#F7627F";
                    divfileAttachmentToAS1.style.display = "block";
                    lblfileAttachmentToAS1.innerHTML = "Please enter only Pdf or Image file!";
                    return true;
                }
                else {
                    document.getElementById('<%=uploadFileAttachmentToAS1.ClientID %>').style.borderColor = "";
                    divfileAttachmentToAS1.style.display = "none";
                    lblfileAttachmentToAS1.innerHTML = "";
                    return false;
                }
            }
        }

        function ValidateFileAttachment2() {
            var allowedFiles = [".dxf", ".dwg", ".DXF", ".DWG", ".jpg", ".jpeg", ".bmp", ".png", ".gif", ".pdf", ".JPG", ".JPEG", ".BMP", ".PNG", ".GIF", ".PDF"];
            var regex = new RegExp("([a-zA-Z0-9\s_\\.\-:])+(" + allowedFiles.join('|') + ")$");
            var FileAttachment1 = document.getElementById('<%=uploadFileAttachmentToAS2.ClientID %>').value;
            var divfileAttachmentToAS2 = document.getElementById("divfileAttachmentToAS2");
            var lblfileAttachmentToAS2 = document.getElementById('<%=lblfileAttachmentToAS2.ClientID %>');



            if (FileAttachment1 == '') {
                document.getElementById('<%=uploadFileAttachmentToAS2.ClientID %>').style.borderColor = "";
                divfileAttachmentToAS2.style.display = "none";
                lblfileAttachmentToAS2.innerHTML = "";
                return false;
            }
            else {

                FileAttachment1 = FileAttachment1.split(" ").join("")
                FileAttachment1 = FileAttachment1.split("(").join("")
                FileAttachment1 = FileAttachment1.split(")").join("")

                if (!regex.test(FileAttachment1.toLowerCase())) {
                    document.getElementById('<%=uploadFileAttachmentToAS2.ClientID %>').style.borderColor = "#F7627F";
                    divfileAttachmentToAS2.style.display = "block";
                    lblfileAttachmentToAS2.innerHTML = "Please enter only Pdf or Image file!";
                    return true;
                }
                else {
                    document.getElementById('<%=uploadFileAttachmentToAS2.ClientID %>').style.borderColor = "";
                    divfileAttachmentToAS2.style.display = "none";
                    lblfileAttachmentToAS2.innerHTML = "";
                    return false;
                }
            }
        }

        function ValidateFileAttachment3() {
            var allowedFiles = [".dxf", ".dwg", ".DXF", ".DWG", ".jpg", ".jpeg", ".bmp", ".png", ".gif", ".pdf", ".JPG", ".JPEG", ".BMP", ".PNG", ".GIF", ".PDF"];
            var regex = new RegExp("([a-zA-Z0-9\s_\\.\-:])+(" + allowedFiles.join('|') + ")$");
            var FileAttachment1 = document.getElementById('<%=uploadFileAttachmentToAS3.ClientID %>').value;
            var divfileAttachmentToAS3 = document.getElementById("divfileAttachmentToAS3");
            var lblfileAttachmentToAS3 = document.getElementById('<%=lblfileAttachmentToAS3.ClientID %>');



            if (FileAttachment1 == '') {
                document.getElementById('<%=uploadFileAttachmentToAS3.ClientID %>').style.borderColor = "";
                divfileAttachmentToAS3.style.display = "none";
                lblfileAttachmentToAS3.innerHTML = "";
                return false;
            }
            else {

                FileAttachment1 = FileAttachment1.split(" ").join("")
                FileAttachment1 = FileAttachment1.split("(").join("")
                FileAttachment1 = FileAttachment1.split(")").join("")

                if (!regex.test(FileAttachment1.toLowerCase())) {
                    document.getElementById('<%=uploadFileAttachmentToAS3.ClientID %>').style.borderColor = "#F7627F";
                    divfileAttachmentToAS3.style.display = "block";
                    lblfileAttachmentToAS3.innerHTML = "Please enter only Pdf or Image file!";
                    return true;
                }
                else {
                    document.getElementById('<%=uploadFileAttachmentToAS3.ClientID %>').style.borderColor = "";
                    divfileAttachmentToAS3.style.display = "none";
                    lblfileAttachmentToAS3.innerHTML = "";
                    return false;
                }
            }
        }

        function ValidateFileAttachment4() {
            var allowedFiles = [".dxf", ".dwg", ".DXF", ".DWG", ".jpg", ".jpeg", ".bmp", ".png", ".gif", ".pdf", ".JPG", ".JPEG", ".BMP", ".PNG", ".GIF", ".PDF"];
            var regex = new RegExp("([a-zA-Z0-9\s_\\.\-:])+(" + allowedFiles.join('|') + ")$");
            var FileAttachment1 = document.getElementById('<%=uploadFileAttachmentToAS4.ClientID %>').value;
            var divfileAttachmentToAS4 = document.getElementById("divfileAttachmentToAS4");
            var lblfileAttachmentToAS4 = document.getElementById('<%=lblfileAttachmentToAS4.ClientID %>');



            if (FileAttachment1 == '') {
                document.getElementById('<%=uploadFileAttachmentToAS4.ClientID %>').style.borderColor = "";
                divfileAttachmentToAS4.style.display = "none";
                lblfileAttachmentToAS4.innerHTML = "";
                return false;
            }
            else {

                FileAttachment1 = FileAttachment1.split(" ").join("")
                FileAttachment1 = FileAttachment1.split("(").join("")
                FileAttachment1 = FileAttachment1.split(")").join("")

                if (!regex.test(FileAttachment1.toLowerCase())) {
                    document.getElementById('<%=uploadFileAttachmentToAS4.ClientID %>').style.borderColor = "#F7627F";
                    divfileAttachmentToAS4.style.display = "block";
                    lblfileAttachmentToAS4.innerHTML = "Please enter only Pdf or Image file!";
                    return true;
                }
                else {
                    document.getElementById('<%=uploadFileAttachmentToAS4.ClientID %>').style.borderColor = "";
                    divfileAttachmentToAS4.style.display = "none";
                    lblfileAttachmentToAS4.innerHTML = "";
                    return false;
                }
            }
        }

        function ValidateFileAttachment5() {
            var allowedFiles = [".dxf", ".dwg", ".DXF", ".DWG", ".jpg", ".jpeg", ".bmp", ".png", ".gif", ".pdf", ".JPG", ".JPEG", ".BMP", ".PNG", ".GIF", ".PDF"];
            var regex = new RegExp("([a-zA-Z0-9\s_\\.\-:])+(" + allowedFiles.join('|') + ")$");
            var FileAttachment1 = document.getElementById('<%=uploadFileAttachmentToAS5.ClientID %>').value;
            var divfileAttachmentToAS5 = document.getElementById("divfileAttachmentToAS5");
            var lblfileAttachmentToAS5 = document.getElementById('<%=lblfileAttachmentToAS5.ClientID %>');



            if (FileAttachment1 == '') {
                document.getElementById('<%=uploadFileAttachmentToAS5.ClientID %>').style.borderColor = "";
                divfileAttachmentToAS5.style.display = "none";
                lblfileAttachmentToAS5.innerHTML = "";
                return false;
            }
            else {

                FileAttachment1 = FileAttachment1.split(" ").join("")
                FileAttachment1 = FileAttachment1.split("(").join("")
                FileAttachment1 = FileAttachment1.split(")").join("")

                if (!regex.test(FileAttachment1.toLowerCase())) {
                    document.getElementById('<%=uploadFileAttachmentToAS5.ClientID %>').style.borderColor = "#F7627F";
                    divfileAttachmentToAS5.style.display = "block";
                    lblfileAttachmentToAS5.innerHTML = "Please enter only Pdf or Image file!";
                    return true;
                }
                else {
                    document.getElementById('<%=uploadFileAttachmentToAS5.ClientID %>').style.borderColor = "";
                    divfileAttachmentToAS5.style.display = "none";
                    lblfileAttachmentToAS5.innerHTML = "";
                    return false;
                }
            }
        }

        function ValidateAllFiles() {
            var check = true;


            if (ValidateVoucherNo()) {
                check = false;
            }

            if (ValidateUsers()) {
                check = false;
            }

            if (ValidateFileAttachment1()) {
                check = false;
            }

            if (ValidateFileAttachment2()) {
                check = false;
            }

            if (ValidateFileAttachment3()) {
                check = false;
            }

            if (ValidateFileAttachment4()) {
                check = false;
            }

            if (ValidateFileAttachment5()) {
                check = false;
            }



            if (check) {
                if (confirm("Would you upload doc?")) {
                    return true;
                }
                else {
                    return false;
                }
            }
            else {
                return false;
            }

            return check;
        }


    </script>

</head>
<body>
    <form id="form1" runat="server">
        <div style="width: 50%;">
            <table>
                <tr>
                    <td>Voucher Type:</td>
                    <td>
                        <asp:DropDownList ID="ddlVoucherTypeToAS" runat="server"
                            CssClass="form-control">
                        </asp:DropDownList>
                    </td>
                    <td>Voucher No:</td>
                    <td>
                        <asp:TextBox ID="txtVoucherNoToAS" runat="server"></asp:TextBox></td>
                    <td>User:</td>
                    <td>
                        <asp:DropDownList ID="ddlUserToAS" runat="server"
                            CssClass="form-control">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <div class="form-grid form-grid-2">

                            <div class="full-width button-group">

                                <table width="100%">
                                    <tr>
                                        <td>
                                            <label>Attachment1:</label>
                                            <asp:FileUpload ID="uploadFileAttachmentToAS1" runat="server"
                                                CssClass="form-control"
                                                BorderStyle="Groove" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div id="divfileAttachmentToAS1" style="display: none;">
                                                <asp:Label ID="lblfileAttachmentToAS1" runat="server" ForeColor="Red" />
                                            </div>
                                        </td>
                                    </tr>
                                </table>

                                <table width="100%">
                                    <tr>
                                        <td>
                                            <label>Attachment2:</label>
                                            <asp:FileUpload ID="uploadFileAttachmentToAS2" runat="server"
                                                CssClass="form-control"
                                                BorderStyle="Groove" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div id="divfileAttachmentToAS2" style="display: none;">
                                                <asp:Label ID="lblfileAttachmentToAS2" runat="server" ForeColor="Red" />
                                            </div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                            <div class="full-width button-group">
                                <table width="100%">
                                    <tr>
                                        <td>
                                            <label>Attachment3:</label>
                                            <asp:FileUpload ID="uploadFileAttachmentToAS3" runat="server"
                                                CssClass="form-control"
                                                BorderStyle="Groove" /></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div id="divfileAttachmentToAS3" style="display: none;">
                                                <asp:Label ID="lblfileAttachmentToAS3" runat="server" ForeColor="Red" />
                                            </div>
                                        </td>
                                    </tr>
                                </table>

                                <table width="100%">
                                    <tr>
                                        <td>
                                            <label>Attachment4:</label>
                                            <asp:FileUpload ID="uploadFileAttachmentToAS4" runat="server"
                                                CssClass="form-control"
                                                BorderStyle="Groove" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div id="divfileAttachmentToAS4" style="display: none;">
                                                <asp:Label ID="lblfileAttachmentToAS4" runat="server" ForeColor="Red" />
                                            </div>
                                        </td>
                                    </tr>
                                </table>

                            </div>

                            <div class="full-width button-group">

                                <table width="100%">
                                    <tr>
                                        <td>
                                            <label>Attachment5:</label>
                                            <asp:FileUpload ID="uploadFileAttachmentToAS5" runat="server"
                                                CssClass="form-control"
                                                BorderStyle="Groove" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div id="divfileAttachmentToAS5" style="display: none;">
                                                <asp:Label ID="lblfileAttachmentToAS5" runat="server" ForeColor="Red" />
                                            </div>
                                        </td>
                                    </tr>
                                </table>

                                <asp:Panel ID="pnlCloseMRNToAS" runat="server" Visible="false">
                                    <label>Close MRN:</label>
                                    <asp:CheckBox ID="chkCloseMRNToAS" runat="server" />
                                </asp:Panel>

                            </div>

                        </div>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click"
                            CssClass="button"
                            OnClientClick="return ValidateAllFiles();" />
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Panel ID="pnlMsg" Visible="false" runat="server" Height="50px">
                            <asp:Label ID="lblMsg" runat="server" Font-Bold="True" Font-Size="Large" />
                        </asp:Panel>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
