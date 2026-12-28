<%@ Page Title="Nghe nhạc - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="NgheNhac.aspx.cs" Inherits="NgheNhac" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        body { padding-bottom: 96px; }
        .lyr div { padding: 4px 0; color: #a89b91; transition: color 0.2s; }
        .lyr div.on { color: #f2a33a; font-weight: 700; }
        #bar {
            position: fixed; left: 0; right: 0; bottom: 0; z-index: 50;
            background: #120d0bf5; border-top: 1px solid #352b26;
            padding: 10px 16px; display: flex; flex-wrap: wrap;
            align-items: center; gap: 14px;
        }
        #bar .mini { display: flex; align-items: center; gap: 10px; width: 250px; min-width: 0; }
        #bar .mini img { width: 48px; height: 48px; border-radius: 8px; object-fit: cover; }
        #bar .mini div { min-width: 0; }
        #bar .mini b, #bar .mini small { display: block; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        #bar .ctl { display: flex; align-items: center; gap: 8px; }
        #bar .ctl a, #bar .ctl button {
            width: 40px; height: 40px; border-radius: 50%; padding: 0;
            background: #2b211c; color: #f4ece4; font-size: 17px;
            display: grid; place-items: center; border: 0; cursor: pointer; text-decoration: none;
        }
        #bar .ctl #pp { background: #f2a33a; color: #1a1209; width: 46px; height: 46px; }
        #bar .sk { flex: 1; min-width: 170px; display: flex; align-items: center; gap: 8px; font-size: 12px; color: #a89b91; }
        #bar input[type=range] { accent-color: #f2a33a; padding: 0; border: 0; background: none; }
        #sk { flex: 1; }
        #vol { width: 90px; }
    </style>

    <div class="box" style="display:flex;gap:18px;flex-wrap:wrap;align-items:center;">
        <asp:Image ID="imgBia" runat="server" Width="190px" Height="190px" style="border-radius:14px;object-fit:cover;box-shadow:0 8px 24px #0008;" />
        <div style="flex:1;min-width:220px;">
            <div style="color:#f2a33a;font-size:13px;font-weight:700;">ĐANG PHÁT</div>
            <h2 style="margin:6px 0;"><asp:Label ID="lblTenBH" runat="server"></asp:Label></h2>
            <div>Ca sĩ: <b><asp:Label ID="lblCaSi" runat="server"></asp:Label></b></div>
            <div>Chủ đề: <asp:Label ID="lblChuDe" runat="server"></asp:Label></div>
            <div>Lượt nghe: <b><asp:Label ID="lblLuotNghe" runat="server"></asp:Label></b></div>
        </div>
    </div>

    <div class="box lyr">
        <h3 style="margin-top:0;color:#f2a33a;">Lời bài hát</h3>
        <div id="lyr">
            <asp:Literal ID="litLoi" runat="server"></asp:Literal>
        </div>
    </div>

    <div class="box">
        <h3 style="margin-top:0;color:#f2a33a;">Phát tiếp theo - Gợi ý cho bạn</h3>
        <asp:DataList ID="dlGoiY" runat="server" Width="100%">
            <ItemTemplate>
                <div style="display:flex;align-items:center;gap:10px;padding:8px 0;border-bottom:1px solid #352b26;">
                    <img src='<%# ResolveUrl("~/images/" + Eval("HinhAnh")) %>' onerror="this.src='images/default.jpg'" style="width:44px;height:44px;border-radius:8px;object-fit:cover;" />
                    <div style="flex:1;">
                        <a href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'><b><%# Eval("TenBH") %></b></a><br />
                        <span class="ca"><%# Eval("TenCS") %> &middot; <%# Eval("LuotNghe") %> lượt nghe</span>
                    </div>
                    <a class="btn" href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'>&#9654; Phát</a>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>

    <!-- Thanh công cụ Play cố định phía footer giống bản demo -->
    <div id="bar">
        <div class="mini">
            <img id="pi" runat="server" src="~/images/default.jpg" alt="" />
            <div>
                <b id="pt" runat="server">V-Sound Music</b>
                <small id="pa" runat="server" style="color:#a89b91;"></small>
            </div>
        </div>
        <div class="ctl">
            <a id="lnkPrev" runat="server" title="Bài trước">&#9198;</a>
            <button type="button" id="pp" title="Phát / Tạm dừng">&#9654;</button>
            <a id="lnkNext" runat="server" title="Bài sau">&#9197;</a>
        </div>
        <div class="sk">
            <span id="t1">0:00</span>
            <input type="range" id="sk" min="0" max="1000" value="0" />
            <span id="t2">0:00</span>
        </div>
        <div class="sk" style="flex:none;">
            &#128266; <input type="range" id="vol" min="0" max="100" value="80" />
        </div>
    </div>

    <audio id="au" preload="auto" autoplay="autoplay" runat="server"></audio>

    <script>
        (function () {
            var au = document.getElementById('<%= au.ClientID %>');
            var pp = document.getElementById('pp');
            var sk = document.getElementById('sk');
            var vol = document.getElementById('vol');
            var t1 = document.getElementById('t1');
            var t2 = document.getElementById('t2');
            var nextUrl = '<%= lnkNext.HRef %>';

            au.volume = 0.8;

            function fmt(s) {
                if (!isFinite(s)) return '0:00';
                var m = Math.floor(s / 60), x = Math.floor(s % 60);
                return m + ':' + (x < 10 ? '0' : '') + x;
            }
            function ui() {
                pp.innerHTML = au.paused ? '&#9654;' : '&#10074;&#10074;';
            }

            pp.onclick = function () {
                if (au.paused) au.play();
                else au.pause();
            };

            au.addEventListener('play', ui);
            au.addEventListener('pause', ui);
            au.addEventListener('loadedmetadata', function () { t2.textContent = fmt(au.duration); });
            au.addEventListener('timeupdate', function () {
                if (au.duration) sk.value = Math.round(au.currentTime / au.duration * 1000);
                t1.textContent = fmt(au.currentTime);

                // Tô sáng từng dòng lời bài hát theo thời gian phát
                var ly = document.querySelectorAll('#lyr div[data-i]');
                if (ly.length && au.duration) {
                    var k = Math.min(ly.length - 1, Math.floor(au.currentTime / au.duration * ly.length));
                    for (var i = 0; i < ly.length; i++) {
                        ly[i].className = (i === k) ? 'on' : '';
                    }
                }
            });
            au.addEventListener('ended', function () {
                if (nextUrl) window.location.href = nextUrl;
            });

            sk.oninput = function () {
                if (au.duration) au.currentTime = this.value / 1000 * au.duration;
            };
            vol.oninput = function () {
                au.volume = this.value / 100;
            };
            ui();
        })();
    </script>
</asp:Content>
