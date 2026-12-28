using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class DangNhap : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnDangNhap_Click(object sender, EventArgs e)
    {
        string tenDN = txtTenDN.Text.Trim();
        string matKhau = txtMatKhau.Text.Trim();

        if (string.IsNullOrEmpty(tenDN) || string.IsNullOrEmpty(matKhau))
        {
            lblThongBao.Text = "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu!";
            return;
        }

        string strConn = ConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            string sql = "SELECT COUNT(*) FROM tblThanhVien WHERE TenDN = @TenDN AND MatKhau = @MatKhau";
            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@TenDN", tenDN);
            cmd.Parameters.AddWithValue("@MatKhau", matKhau);

            try
            {
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                if (count > 0)
                {
                    Session["TenDN"] = tenDN;
                    Response.Redirect("~/Default.aspx");
                }
                else
                {
                    lblThongBao.Text = "Sai tên đăng nhập hoặc mật khẩu!";
                }
            }
            catch (Exception ex)
            {
                lblThongBao.Text = "Lỗi kết nối CSDL: " + ex.Message;
            }
        }
    }
}
