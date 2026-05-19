<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:key name="cities" match="item" use="@city"/>
<xsl:key name="orgs" match="item" use="concat(@city, '|', @org)"/>

<xsl:template match="/">

<html>

<head>
<meta charset="UTF-8"/>
<title>Организации</title>

<style>
body {
font-family: Arial;
}

table {
border-collapse: collapse;
margin-bottom: 20px;
}

th, td {
border: 1px solid black;
padding: 5px;
}
</style>

</head>

<body>

<h1>Организации и товары</h1>

<xsl:for-each select="orgs/item[
generate-id() =
generate-id(key('cities', @city)[1])
]">

<h2>
<xsl:value-of select="@city"/>
</h2>

<xsl:for-each select="/orgs/item[
@city = current()/@city and
generate-id() =
generate-id(
key('orgs', concat(@city, '|', @org))[1]
)
]">

<h3>
<xsl:value-of select="@org"/>
</h3>

<table>

<tr>
<th>Товар</th>
<th>Количество</th>
</tr>

<xsl:for-each select="/orgs/item[
@city = current()/@city and
@org = current()/@org
]">

<tr>

<td>
<xsl:value-of select="@title"/>
</td>

<td>
<xsl:value-of select="@value"/>
</td>

</tr>

</xsl:for-each>

</table>

</xsl:for-each>

</xsl:for-each>

</body>

</html>

</xsl:template>

</xsl:stylesheet>