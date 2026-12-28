using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class NgheNhac : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int maBH;
            if (int.TryParse(Request.QueryString["MaBH"], out maBH))
            {
                TangLuotNgheVaHienThi(maBH);
            }
            else
            {
                Response.Redirect("~/Default.aspx");
            }
        }
    }

    private void TangLuotNgheVaHienThi(int maBH)
    {
        string strConn = ConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            conn.Open();

            SqlCommand cmdUp = new SqlCommand("UPDATE tblBaiHat SET LuotNghe = LuotNghe + 1 WHERE MaBH = @MaBH", conn);
            cmdUp.Parameters.AddWithValue("@MaBH", maBH);
            cmdUp.ExecuteNonQuery();

            string sql = @"SELECT b.MaBH, b.TenBH, c.TenCS, d.TenCD, b.MaCD, b.HinhAnh, b.FileNhac, b.LoiBaiHat, b.LuotNghe
                           FROM tblBaiHat b
                           INNER JOIN tblCaSi c ON b.MaCS = c.MaCS
                           INNER JOIN tblChuDe d ON b.MaCD = d.MaCD
                           WHERE b.MaBH = @MaBH";
            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@MaBH", maBH);

            string maCD = "";
            using (SqlDataReader r = cmd.ExecuteReader())
            {
                if (r.Read())
                {
                    lblTenBH.Text = r["TenBH"].ToString();
                    lblCaSi.Text = r["TenCS"].ToString();
                    lblChuDe.Text = r["TenCD"].ToString();
                    lblLuotNghe.Text = r["LuotNghe"].ToString();
                    lblLoi.Text = r["LoiBaiHat"].ToString();
                    imgBia.ImageUrl = "~/images/" + r["HinhAnh"].ToString();
                    audioSource.Attributes["src"] = ResolveUrl("~/music/" + r["FileNhac"].ToString());
                    maCD = r["MaCD"].ToString();
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
            }

            string sqlGoiY = @"SELECT TOP 5 b.MaBH, b.TenBH, c.TenCS, b.HinhAnh, b.LuotNghe
                               FROM tblBaiHat b
                               INNER JOIN tblCaSi c ON b.MaCS = c.MaCS
                               WHERE b.MaBH <> @MaBH
                               ORDER BY CASE WHEN b.MaCD = @MaCD THEN 0 ELSE 1 END, b.LuotNghe DESC";
            SqlDataAdapter da = new SqlDataAdapter(sqlGoiY, conn);
            da.SelectCommand.Parameters.AddWithValue("@MaBH", maBH);
            da.SelectCommand.Parameters.AddWithValue("@MaCD", maCD);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dlGoiY.DataSource = dt;
            dlGoiY.DataBind();
        }
    }
}
