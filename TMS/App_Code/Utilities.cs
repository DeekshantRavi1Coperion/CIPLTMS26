using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Helper
/// </summary>
public static class Utilities
{
	public static SMTPSettings GetSMTP()
    {
       string Host= Convert.ToString(System.Configuration.ConfigurationManager.AppSettings["Host"]);
       int Port= Convert.ToInt32(System.Configuration.ConfigurationManager.AppSettings["Port"]);

        SMTPSettings sMTPSettings = new SMTPSettings();
        sMTPSettings.Host = Host;
        sMTPSettings.Port = Port;

        return sMTPSettings;
    }



    public static string GetFormattedDateGSTR(string rawDate)
    {
        string formattedDate = "";
        string[] parts = rawDate.Contains("/") ? rawDate.Split('/') : rawDate.Split('-');
        string formattedDay = GetDay(Convert.ToString(parts[0]));
        string formattedMonth = GetMonth(Convert.ToString(parts[1]));
        string formattedYear = GetYear(Convert.ToString(parts[2]));

        if (parts.Length == 3)
        {
            if (Convert.ToInt32(parts[0]) > 12)
                formattedDate = formattedYear + "-" + formattedMonth + "-" + formattedDay;
            else if (Convert.ToInt32(parts[1]) > 12)
                formattedDate = formattedYear + "-" + formattedDay + "-" + formattedMonth;
        }


        return formattedDate;
    }

    public static string GetDay(string v)
    {
        if (v.Length < 2) return "0" + v;
        return v;
    }

    public static string GetMonth(string v)
    {
        if (v.Length < 2) return "0" + v;
        return v;
    }

    public static string GetYear(string v)
    {
        int currentYear = DateTime.Now.Year;
        if (v.Length < 4) return currentYear.ToString().Substring(0, 2) + v;
        return v;
    }

}