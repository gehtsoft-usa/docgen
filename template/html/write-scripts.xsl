<?xml version="1.0" encoding="windows-1252"?>
<!-- writes scripts to the page header -->
<xsl:stylesheet
    version="1.0"
    xmlns:ext="urn:gehtsoft-exslt"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" />
    <xsl:namespace-alias stylesheet-prefix="ext" result-prefix="#default"/>
    <xsl:template match="/" >
<!-- highlighter scripts are loaded by loadStarted() in res/page-scripts.js -->
<xsl:if test="ext:exist('p-has-diagrams') and ext:caller('p-has-diagrams')">
    <script type="text/javascript" src="res/mermaid.min.js" />
</xsl:if>
<xsl:choose>
<xsl:when test="ext:exist('external-resources') and ext:get('external-resources') = 'yes'">
    <script type="text/javascript" src="settings.js" />
    <script type="text/javascript" src="res/page-scripts.js" />
</xsl:when>
<xsl:otherwise>
    <script type="text/javascript">
       <xsl:value-of select="ext:call('write-script-settings.xsl', /)" />
       <xsl:value-of select="ext:readAllText('res/page-scripts.js')" disable-output-escaping="yes" />
    </script>
</xsl:otherwise>
</xsl:choose>

<xsl:if test="ext:exist('add-custom-script') ">
    <xsl:element name="script">
        <xsl:attribute name="type">text/javascript</xsl:attribute>
        <xsl:attribute name="src"><xsl:value-of select="ext:get('add-custom-script')" /></xsl:attribute>
    </xsl:element>
</xsl:if>

<script type="text/javascript">
    loadStarted();
</script>
<xsl:if test="ext:exist('p-has-diagrams') and ext:caller('p-has-diagrams')">
    <script>mermaid.initialize({startOnLoad:true});</script>
</xsl:if>
</xsl:template>
</xsl:stylesheet>

