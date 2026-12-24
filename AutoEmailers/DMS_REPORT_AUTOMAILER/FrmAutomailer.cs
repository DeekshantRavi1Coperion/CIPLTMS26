using ClosedXML.Excel;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace DMS_REPORT_AUTOMAILER
{
    public partial class FrmAutomailer : Form
    {

        string subject = string.Empty;
        string body = string.Empty;
        string bodyLine = string.Empty;
        string salutation = string.Empty;
        string regards = string.Empty;
        string content = string.Empty;
        string fileName = string.Empty;


        string from = string.Empty;
        string to = string.Empty;
        string cc = string.Empty;
        string bcc = string.Empty;

        public FrmAutomailer()
        {
            InitializeComponent();
        }

        private void FrmAutomailer_Load(object sender, EventArgs e)
        {
            GetOTReportAndSendMail();
        }

        private void btnStart_Click(object sender, EventArgs e)
        {

        }

        private void GetOTReportAndSendMail()
        {
            try
            {
                DataSet dsReport = new DataSet();
                dsReport = GetDetails();

                string msg = string.Empty;
                if (dsReport.Tables.Count > 0)
                {
                    int val = CreateAttachmentsAndSendMail(dsReport);
                    if (val > 0)
                    {
                        Application.Exit();
                    }
                }
            }
            catch (Exception ex)
            {
                //SendErrorMail(ex.ToString(), DateTime.Now.ToString("dd-MMM-yyyy hh:mm:ss tt"));
                Application.Exit();
            }
            finally
            {
                Application.Exit();
            }
        }


        #region SEND_MAIL[==============]

        private int CreateAttachmentsAndSendMail(DataSet dsReports)
        {
            try
            {
                int sendMailValue = 0;
                int retVal = 0;

                if (dsReports.Tables.Count > 0 && dsReports.Tables[0].Rows.Count > 0)
                {
                    DataTable dtReport = dsReports.Tables[0];
                    DataTable dtCotent = dsReports.Tables[1];
                    DataTable dtReceivers = dsReports.Tables[2];

                    //subject
                    subject = dtCotent.Rows[0]["SUBJECT"].ToString();

                    //body line
                    bodyLine = dtCotent.Rows[0]["BODY_LINE"].ToString();

                    //salutation
                    salutation = dtCotent.Rows[0]["SALUTATION"].ToString();

                    //regards
                    regards = dtCotent.Rows[0]["REGARDS"].ToString();

                    //fileName
                    fileName = dtCotent.Rows[0]["FILE_NAME"].ToString();


                    //TO
                    cc = string.Empty;
                    foreach (DataRow dr2 in dtReceivers.Select("TYPE_ID= 1"))
                    {
                        to += Convert.ToString(dr2["EMAIL_ID"]) + ";";
                    }

                    //CC
                    cc = string.Empty;
                    foreach (DataRow dr2 in dtReceivers.Select("TYPE_ID= 2"))
                    {
                        cc += Convert.ToString(dr2["EMAIL_ID"]) + ";";
                    }

                    //BCC
                    cc = string.Empty;
                    foreach (DataRow dr2 in dtReceivers.Select("TYPE_ID= 3"))
                    {
                        bcc += Convert.ToString(dr2["EMAIL_ID"]) + ";";
                    }

                    Stream reportStream = CreateAttachment(dsReports.Tables[0]);

                    if (reportStream != null)
                    {
                        sendMailValue = SendMail
                           (
                              subject
                            , bodyLine
                            , salutation
                            , regards
                            , to
                            , cc
                            , bcc
                            , reportStream
                            , fileName
                            );
                    }
                    else
                        retVal = 0;

                    if (sendMailValue > 0)
                        retVal = 1;
                }

                return retVal;
            }
            catch (Exception ex)
            {
                //SendErrorMail(ex.Message, DateTime.Now.ToString());

                return 0;

            }
        }

        private Stream CreateAttachment(DataTable dt)
        {
            try
            {   // Create a new Excel workbook
                var workbook = new XLWorkbook();

                // Add a worksheet
                var worksheet = workbook.Worksheets.Add("DMS_Report");

                for (int i = 1; i <= dt.Columns.Count; i++)
                {
                    // Add Column names to worksheet
                    worksheet.Cell(1, i).Value = dt.Columns[i - 1].ColumnName;
                    worksheet.Cell(1, i).Style.Fill.BackgroundColor = XLColor.LightBlue;
                    worksheet.Cell(1, i).Style.Font.Bold = true;
                }

                int k = 0;
                //Looping Rows
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    k++;
                    //Looping Columns
                    for (int j = 0; j < dt.Columns.Count; j++)
                    {
                        string txt = Convert.ToString(dt.Rows[i][j]);
                        txt = txt.Replace(',', ' ');
                        txt = txt.TrimEnd('\r', ' ');
                        txt = txt.TrimEnd('\n', ' ');
                        txt = txt.Replace('\r', ' ');
                        txt = txt.Replace('\n', ' ');

                        worksheet.Cell(k + 1, j + 1).Value = txt;
                    }
                }

                worksheet.Rows().AdjustToContents();
                worksheet.Columns().AdjustToContents();

                var stream = new System.IO.MemoryStream();

                workbook.SaveAs(stream);
                stream.Position = 0;

                return stream;
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        private int SendMail(
                             string subject
                           , string bodyLine
                           , string salutation
                           , string closingLine
                           , string to
                           , string cc
                           , string bcc
                           , Stream stream
                           , string fileName
            )
        {
            string from = "ithelpdesk@coperion.com";
            int returnVal = 0;
            SmtpClient SmtpServer = new SmtpClient();
            SmtpServer.Host = "eusmtp.hi.corp";
            SmtpServer.Port = 25;
            SmtpServer.DeliveryMethod = System.Net.Mail.SmtpDeliveryMethod.Network;

            MailMessage mail = new MailMessage();

            mail.Subject = subject;
            mail.From = new MailAddress(from);

            //to = "deekshant.ravi1@coperion.com";
            //cc = "deekshant.ravi1@coperion.com";
            
            if (!string.IsNullOrEmpty(to))
            {
                to = to.TrimEnd(';');
                string[] strTo = to.Split(';');
                foreach (string item in strTo)
                {
                    if (!string.IsNullOrEmpty(item))
                    {
                        mail.To.Add(item);
                    }
                }
            }

            if (!string.IsNullOrEmpty(cc))
            {
                cc = cc.TrimEnd(';');
                string[] strCC = cc.Split(';');
                foreach (string item in strCC)
                {
                    if (!string.IsNullOrEmpty(item))
                    {
                        mail.CC.Add(item);
                    }
                }
            }

            if (!string.IsNullOrEmpty(bcc))
            {
                bcc = bcc.TrimEnd(';');
                string[] strBcc = bcc.Split(';');
                foreach (string item in strBcc)
                {
                    if (!string.IsNullOrEmpty(item))
                    {
                        mail.Bcc.Add(item);
                    }
                }
            }


            if (!string.IsNullOrEmpty(to))
            {
                if (stream != null)
                {
                    stream.Position = 0;
                    Attachment attachment = new Attachment(stream, fileName + ".xlsx", "application/excel");
                    mail.Attachments.Add(attachment);
                }

                mail.IsBodyHtml = true;
                StreamReader reader = new StreamReader(Application.StartupPath + @"\\EmailFormat.html");
                body = reader.ReadToEnd();

                body = body.Replace("{#salutation#}", salutation);
                body = body.Replace("{#bodyLine#}", bodyLine);
                body = body.Replace("{#content#}", content);
                body = body.Replace("{#closingLine#}", closingLine);

                mail.Body = body;

                try
                {
                    if (!string.IsNullOrEmpty(to))
                    {
                        SmtpServer.Send(mail);
                        returnVal = 1;
                    }
                    else
                        returnVal = 0;
                }
                catch (Exception ex)
                {
                    string exMsg = ex.ToString();
                    if (exMsg.Contains("Mailbox unavailable. The server response was: 5.7.1 Unable to relay"))
                        returnVal = 1;

                    else
                        returnVal = 0;
                }
            }
            else
                returnVal = 0;


            return returnVal;
        }


        #endregion




        #region BAL[====================]

        public DataSet GetDetails()
        {
            DataSet ds = new DataSet();
            string cipltmsconnectionstring = ConfigurationManager.ConnectionStrings["CIPLTMS"].ConnectionString;
            SqlConnection con = new SqlConnection(cipltmsconnectionstring);
            SqlCommand cmd = new SqlCommand();
            cmd.CommandText = "sp_get_dms_report_for_automailer";
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Connection = con;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
            if (ds != null)
                return ds;

            return null;
        }



        #endregion


    }
}
