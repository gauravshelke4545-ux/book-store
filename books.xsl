<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" indent="yes"/>
  
  <xsl:template match="/">
    <html>
      <head>
        <title>Book Store</title>
        <style>
          body {
            font-family: Arial, sans-serif;
          }
          h1 {
            text-align: center;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            background-color: #f9f9f9; /* Light gray background for the entire table */
          }
          th, td {
            padding: 8px;
            text-align: left;
            border: 1px solid #ddd;
          }
          th {
            background-color: #4CAF50; /* Green background for table headers */
            color: white;
          }
          tr:nth-child(even) {
            background-color: #f2f2f2; /* Light gray background for even rows */
          }
          tr:hover {
            background-color: #ddd; /* Darker gray background when hovering over rows */
          }
        </style>
      </head>
      <body>
        <h1>Book Store</h1>
        <table>
          <tr>
            <th>Title</th>
            <th>Author</th>
            <th>Price</th>
            <th>Genre</th>
          </tr>
          <xsl:for-each select="books/book">
            <tr>
              <td><xsl:value-of select="title"/></td>
              <td><xsl:value-of select="author"/></td>
              <td><xsl:value-of select="price"/></td>
              <td><xsl:value-of select="genre"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
