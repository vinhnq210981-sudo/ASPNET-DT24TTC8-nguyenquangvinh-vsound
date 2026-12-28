using System;

public partial class MasterPage : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["TenDN"] != null)
        {
            lblUser.Text = "Xin chào, " + Session["TenDN"].ToString();
            lnkAuth.Text = "Đăng xuất";
        }
        else
        {
            lblUser.Text = "Khách";
            lnkAuth.Text = "Đăng nhập";
        }
    }

    protected void btnTimNhanh_Click(object sender, EventArgs e)
    {
        string q = txtTimNhanh.Text.Trim();
        Response.Redirect("~/TimKiem.aspx?q=" + Server.UrlEncode(q));
    }

    protected void lnkAuth_Click(object sender, EventArgs e)
    {
        if (Session["TenDN"] != null)
        {
            Session.Clear();
            Response.Redirect("~/Default.aspx");
        }
        else
        {
            Response.Redirect("~/DangNhap.aspx");
        }
    }
}
