using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

public partial class _Default : System.Web.UI.Page
{
    string connStr = WebConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string maChuDe = Request.QueryString["chude"];
            LoadBaiHat(maChuDe);
        }
    }

    private void LoadBaiHat(string maChuDe)
    {
        using (SqlConnection cnn = new SqlConnection(connStr))
        {
            string sql = @"SELECT b.MaBH, b.TenBH, c.TenCaSi, b.HinhAnh, b.LuotNghe 
                           FROM tblBaiHat b INNER JOIN tblCaSi c ON b.MaCaSi = c.MaCaSi";
            if (!string.IsNullOrEmpty(maChuDe))
                sql += " WHERE b.MaChuDe = @chude";

            SqlCommand cmd = new SqlCommand(sql, cnn);
            if (!string.IsNullOrEmpty(maChuDe))
                cmd.Parameters.Add("@chude", SqlDbType.VarChar).Value = maChuDe;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            dlBaiHat.DataSource = ds;
            dlBaiHat.DataBind();
        }
    }
}
