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
            string sql = "UPDATE tblBaiHat SET LuotNghe = LuotNghe + 1 WHERE MaBH = @MaBH";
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
            string sql = @"SELECT b.TenBH, cs.TenCaSi, c.TenChuDe, b.DuongDanMP3, 
                                  b.HinhAnh, b.LoiBaiHat, b.LuotNghe, b.NgayDang
                           FROM tblBaiHat b
                           INNER JOIN tblChuDe c ON b.MaChuDe = c.MaChuDe
                           INNER JOIN tblCaSi cs ON b.MaCaSi = cs.MaCaSi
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
                        lblCaSi.Text = dr["TenCaSi"].ToString();
                        lblChuDe.Text = dr["TenChuDe"].ToString();
                        lblLuotNghe.Text = dr["LuotNghe"].ToString();
                        lblNgayDang.Text = Convert.ToDateTime(dr["NgayDang"]).ToString("dd/MM/yyyy");

                        string loi = dr["LoiBaiHat"] != DBNull.Value ? dr["LoiBaiHat"].ToString() : "Chưa có lời bài hát.";
                        lblLoiBaiHat.Text = loi.Replace("\n", "<br/>");

                        imgBia.ImageUrl = dr["HinhAnh"] != DBNull.Value ? dr["HinhAnh"].ToString() : "";

                        string linkMp3 = Server.HtmlEncode(dr["DuongDanMP3"].ToString());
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
