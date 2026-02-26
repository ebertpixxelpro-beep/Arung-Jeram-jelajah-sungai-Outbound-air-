<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
                xmlns:html="http://www.w3.org/TR/REC-html40"
                xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"
                xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html xmlns="http://www.w3.org/1999/xhtml">
      <head>
        <title>XML Sitemap - Outbound Jelajah Sungai</title>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=Outfit:wght@600;700&amp;display=swap" rel="stylesheet" />
        <style type="text/css">
          body {
            font-family: 'Inter', Helvetica, Arial, sans-serif;
            font-size: 14px;
            color: #334155;
            background-color: #f1f5f9;
            margin: 0;
            padding: 50px;
          }
          .container {
             max-width: 1000px;
             margin: 0 auto;
             background-color: #ffffff;
             padding: 40px;
             border-radius: 12px;
             box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
          }
          h1 {
            color: #0f172a;
            font-size: 28px;
            margin-bottom: 5px;
            font-family: 'Outfit', sans-serif;
          }
          p {
            margin-top: 5px;
            color: #64748b;
            line-height: 1.6;
          }
          table {
            border: none;
            border-collapse: collapse;
            width: 100%;
            margin-top: 30px;
          }
          th {
            background-color: #0ea5e9;
            color: #ffffff;
            text-align: left;
            padding: 15px 20px;
            font-size: 14px;
            font-weight: 600;
            border-radius: 4px;
          }
          tr:nth-child(even) {
            background-color: #f8fafc;
          }
          td {
            padding: 15px 20px;
            font-size: 14px;
            border-bottom: 1px solid #e2e8f0;
          }
          td:first-child {
            font-weight: 500;
          }
          a {
            color: #0ea5e9;
            text-decoration: none;
            transition: color 0.3s ease;
          }
          a:hover {
            color: #0284c7;
            text-decoration: underline;
          }
          .badge {
            background-color: #dbeafe;
            color: #1e3a8a;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
          }
          .footer {
             margin-top: 40px;
             text-align: center;
             font-size: 12px;
             color: #94a3b8;
             border-top: 1px solid #e2e8f0;
             padding-top: 20px;
          }
        </style>
      </head>
      <body>
        <div class="container">
            <h1>Sitemap Index (Google Bot)</h1>
            <p>Peta situs (Sitemap) ini diperuntukkan agar mesin perayap seperti Google dan Bingbot dapat dengan mudah merayapi (crawling) struktur URL website <strong>Outbound Jelajah Sungai</strong> Anda.</p>
            <p>Ditemukan keberadaan total <span class="badge"><xsl:value-of select="count(sitemap:urlset/sitemap:url)"/> Halaman</span> mendetail yang siap dan valid untuk diindeks di hasil penelusuran search engine (SERP).</p>
            
            <table>
            <tr>
                <th>Lokasi Halaman Valid (URL Loc)</th>
                <th>Bobot Prioritas</th>
                <th>Frekuensi Terupdate</th>
                <th>Revisi Terakhir (Lastmod)</th>
            </tr>
            <xsl:for-each select="sitemap:urlset/sitemap:url">
                <tr>
                <td>
                    <a href="{sitemap:loc}"><xsl:value-of select="sitemap:loc"/></a>
                </td>
                <td><xsl:value-of select="sitemap:priority"/></td>
                <td><span class="badge" style="background-color: #fef3c7; color: #92400e;"><xsl:value-of select="sitemap:changefreq"/></span></td>
                <td><xsl:value-of select="substring(sitemap:lastmod, 0, 11)"/></td>
                </tr>
            </xsl:for-each>
            </table>

            <div class="footer">
                <p>karya stylesheet website: Adiel Ebert Nakula Shandy | Validasi XML Versi 1.0 Strict SEO</p>
            </div>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
