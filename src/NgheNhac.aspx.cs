using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web;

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
                    string tenBH = r["TenBH"].ToString();
                    string tenCS = r["TenCS"].ToString();
                    string luotNghe = r["LuotNghe"].ToString();
                    string hinhAnh = r["HinhAnh"].ToString();
                    string fileNhac = r["FileNhac"].ToString();
                    string loi = r["LoiBaiHat"].ToString();
                    maCD = r["MaCD"].ToString();

                    lblTenBH.Text = tenBH;
                    lblCaSi.Text = tenCS;
                    lblChuDe.Text = r["TenCD"].ToString();
                    lblLuotNghe.Text = luotNghe;
                    imgBia.ImageUrl = "~/images/" + hinhAnh;

                    // Đẩy dữ liệu xuống thanh Play dưới footer
                    pt.InnerText = tenBH;
                    pa.InnerText = tenCS + " - " + luotNghe + " lượt nghe";
                    pi.Src = ResolveUrl("~/images/" + hinhAnh);
                    au.Src = ResolveUrl("~/music/" + fileNhac);

                    // Tách lời bài hát thành từng dòng để JavaScript tô sáng theo nhịp phát
                    if (!string.IsNullOrWhiteSpace(loi))
                    {
                        string[] lines = loi.Replace("\r\n", "\n").Split('\n');
                        StringBuilder sb = new StringBuilder();
                        for (int i = 0; i < lines.Length; i++)
                        {
                            sb.AppendFormat("<div data-i=\"{0}\">{1}</div>", i, HttpUtility.HtmlEncode(lines[i]));
                        }
                        litLoi.Text = sb.ToString();
                    }
                    else
                    {
                        litLoi.Text = "<i>Chưa có lời bài hát.</i>";
                    }
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
            }

            // Gắn link bài Trước / bài Sau
            SqlCommand cmdPrev = new SqlCommand("SELECT TOP 1 MaBH FROM tblBaiHat WHERE MaBH < @MaBH ORDER BY MaBH DESC", conn);
            cmdPrev.Parameters.AddWithValue("@MaBH", maBH);
            object prevObj = cmdPrev.ExecuteScalar();
            lnkPrev.HRef = prevObj != null ? "NgheNhac.aspx?MaBH=" + prevObj.ToString() : "NgheNhac.aspx?MaBH=" + maBH;

            SqlCommand cmdNext = new SqlCommand("SELECT TOP 1 MaBH FROM tblBaiHat WHERE MaBH > @MaBH ORDER BY MaBH ASC", conn);
            cmdNext.Parameters.AddWithValue("@MaBH", maBH);
            object nextObj = cmdNext.ExecuteScalar();
            lnkNext.HRef = nextObj != null ? "NgheNhac.aspx?MaBH=" + nextObj.ToString() : "NgheNhac.aspx?MaBH=" + maBH;

            // Gợi ý phát tiếp theo
            string sqlGoiY = @"SELECT TOP 6 b.MaBH, b.TenBH, c.TenCS, b.HinhAnh, b.LuotNghe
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
