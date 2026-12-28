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
                HienLoi("Đường dẫn bài hát không hợp lệ.");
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
                        pnlError.Visible = false;
                        pnlPlayer.Visible = true;

                        lblTenBH.Text = dr["TenBH"].ToString();
                        lblCaSi.Text = dr["CaSi"].ToString();
                        lblChuDe.Text = dr["TenCD"].ToString();
                        lblLuotNghe.Text = dr["LuotNghe"].ToString();
                        lblNgayDang.Text = "Đang cập nhật";
                        lblLoiBaiHat.Text = dr["LoiBaiHat"].ToString().Replace("\n", "<br/>");
                        imgBia.ImageUrl = dr["AnhBia"].ToString();

                        string linkMp3 = Server.HtmlEncode(dr["LinkMp3"].ToString());
                        litAudioPlayer.Text = "<audio controls preload='metadata'><source src='" + linkMp3 + "' type='audio/mpeg'>Trình duyệt của bạn không hỗ trợ phát nhạc HTML5.</audio>";
                    }
                    else
                    {
                        HienLoi("Không tìm thấy bài hát yêu cầu.");
                    }
                }
            }
        }
    }

    private void HienLoi(string thongBao)
    {
        pnlPlayer.Visible = false;
        pnlError.Visible = true;
        lblError.Text = thongBao;
    }
}
