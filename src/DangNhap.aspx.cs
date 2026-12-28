using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;

public partial class DangNhap : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Request.Cookies["vsd_user"] != null)
        {
            txtTenDN.Text = Request.Cookies["vsd_user"].Value;
            chkGhiNho.Checked = true;
        }
    }

    protected void btnDangNhap_Click(object sender, EventArgs e)
    {
        string u = txtTenDN.Text.Trim();
        string p = txtMatKhau.Text.Trim();

        string strConn = ConfigurationManager.ConnectionStrings["strVSound"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(strConn))
        {
            string sql = "SELECT Quyen FROM tblUser WHERE TenDN = @TenDN AND MatKhau = @MatKhau";
            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@TenDN", u);
            cmd.Parameters.AddWithValue("@MatKhau", p);

            conn.Open();
            object result = cmd.ExecuteScalar();
            if (result != null)
            {
                Session["TenDN"] = u;
                Session["Quyen"] = Convert.ToInt32(result);

                if (chkGhiNho.Checked)
                {
                    HttpCookie ck = new HttpCookie("vsd_user", u);
                    ck.Expires = DateTime.Now.AddDays(7);
                    Response.Cookies.Add(ck);
                }
                else
                {
                    HttpCookie ck = new HttpCookie("vsd_user", "");
                    ck.Expires = DateTime.Now.AddDays(-1);
                    Response.Cookies.Add(ck);
                }

                Response.Redirect("~/Default.aspx");
            }
            else
            {
                lblThongBao.Text = "Sai tên đăng nhập hoặc mật khẩu!";
            }
        }
    }
}
