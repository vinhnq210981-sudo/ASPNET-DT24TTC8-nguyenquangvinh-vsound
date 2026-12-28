using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class NgheNhac : System.Web.UI.Page
{
    string strConn = ConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int maBH;
            if (int.TryParse(Request.QueryString["MaBH"], out maBH))
            {
                TangLuotNghe(maBH);
                LoadThongTinBaiHat(maBH);
            }
            else
            {
                Response.Redirect("Default.aspx");
            }
        }
    }

    private void TangLuotNghe(int maBH)
    {
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            string sql = "UPDATE BaiHat SET LuotNghe = LuotNghe + 1 WHERE MaBH = @MaBH";
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@MaBH", maBH);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }

    private void LoadThongTinBaiHat(int maBH)
    {
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            string sql = @"SELECT b.TenBH, b.CaSi, c.TenCD, b.LinkMp3, b.AnhBia, b.LoiBaiHat, b.LuotNghe
                           FROM BaiHat b
                           INNER JOIN ChuDe c ON b.MaCD = c.MaCD
                           WHERE b.MaBH = @MaBH";
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@MaBH", maBH);
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTenBH.Text = dr["TenBH"].ToString();
                        lblCaSi.Text = dr["CaSi"].ToString();
                        lblChuDe.Text = dr["TenCD"].ToString();
                        lblLuotNghe.Text = dr["LuotNghe"].ToString();
                        lblLoiBaiHat.Text = dr["LoiBaiHat"].ToString().Replace("\n", "<br/>");
                        imgAnhBia.ImageUrl = dr["AnhBia"].ToString();
                        audioPlayer.Src = dr["LinkMp3"].ToString();
                    }
                    else
                    {
                        Response.Redirect("Default.aspx");
                    }
                }
            }
        }
    }
}
