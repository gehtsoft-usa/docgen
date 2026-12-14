<?xml version="1.0" encoding="windows-1252"?>
<!-- writes a TypeScript declaration
     param: ext:caller('curr-item') - a declaration to write

     method:
        [prefix ]name[name-suffix](params)[: return][ suffix]
        e.g. prefix=public static async, name-suffix=<T>, return=Promise<T>
     function:
        [prefix ]function name[name-suffix](params)[: return][ suffix]
        e.g. prefix=export
     constructor:
        [prefix ]constructor(params)[ suffix]
     field, property:
        [prefix ]name[name-suffix][: return][ suffix]
        e.g. prefix=readonly, name-suffix=?, return=number, suffix: = 0
  -->
<xsl:stylesheet
    version="1.0"
    xmlns:ext="urn:gehtsoft-exslt"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" />
    <xsl:namespace-alias stylesheet-prefix="ext" result-prefix="#default"/>
    <xsl:template match="/" >
        <xsl:value-of select="ext:let('transform', ext:caller('transform'))" />
        <xsl:apply-templates select="ext:caller('curr-item')" />
    </xsl:template>
    <xsl:template match="declaration" >
<!-- collect declaration data -->
<xsl:value-of select="ext:let('prefix', ./@prefix)" />
<xsl:value-of select="ext:let('return', ./@return)" />
<xsl:value-of select="ext:let('name', ./@name)" />
<xsl:value-of select="ext:let('name-suffix', ./@name-suffix)" />
<xsl:value-of select="ext:let('params', ./@params)" />
<xsl:value-of select="ext:let('suffix', ./@suffix)" />
<xsl:if test="ext:get('transform')='yes'" >
    <xsl:value-of select="ext:let('prefix', ext:call('write-bbcode.xsl', ext:parsebbcode(ext:get('prefix')))) "/>
    <xsl:value-of select="ext:let('return', ext:call('write-bbcode.xsl', ext:parsebbcode(ext:get('return')))) "/>
    <xsl:value-of select="ext:let('name',  ext:call('write-bbcode.xsl', ext:parsebbcode(ext:get('name')))) "/>
    <xsl:value-of select="ext:let('name-suffix',  ext:call('write-bbcode.xsl', ext:parsebbcode(ext:get('name-suffix')))) "/>
    <xsl:value-of select="ext:let('params',  ext:call('write-bbcode.xsl', ext:parsebbcode(ext:get('params')))) "/>
    <xsl:value-of select="ext:let('suffix',  ext:call('write-bbcode.xsl', ext:parsebbcode(ext:get('suffix')))) "/>
</xsl:if>
<xsl:if test="string-length(ext:get('prefix'))"><xsl:value-of select="ext:let('prefix', concat(ext:get('prefix'), ' ')) "/></xsl:if>
<xsl:if test="string-length(ext:get('suffix'))"><xsl:value-of select="ext:let('suffix', concat(' ', ext:get('suffix'))) "/></xsl:if>
<!-- build body depend on the member type -->
<xsl:value-of select="ext:let('type', '')" />
<xsl:if test="string-length(ext:get('return'))"><xsl:value-of select="ext:let('type', concat(': ', ext:get('return'))) "/></xsl:if>
<xsl:choose>
    <!-- constructor -->
    <xsl:when test="../@type='constructor'">
        <xsl:value-of select="ext:let('decl-body', concat(ext:get('prefix'), '&lt;b&gt;constructor&lt;/b&gt;(', ext:get('params'), ')', ext:get('suffix'))) " />
    </xsl:when>
    <!-- function -->
    <xsl:when test="../@type='function'">
        <xsl:value-of select="ext:let('decl-body', concat(ext:get('prefix'), 'function &lt;b&gt;', ext:get('name'), '&lt;/b&gt;', ext:get('name-suffix'), '(', ext:get('params'), ')', ext:get('type'), ext:get('suffix'))) " />
    </xsl:when>
    <!-- method -->
    <xsl:when test="../@type='method'">
        <xsl:value-of select="ext:let('decl-body', concat(ext:get('prefix'), '&lt;b&gt;', ext:get('name'), '&lt;/b&gt;', ext:get('name-suffix'), '(', ext:get('params'), ')', ext:get('type'), ext:get('suffix'))) " />
    </xsl:when>
    <!-- field or property -->
    <xsl:otherwise>
        <xsl:value-of select="ext:let('decl-body', concat(ext:get('prefix'), '&lt;b&gt;', ext:get('name'), '&lt;/b&gt;', ext:get('name-suffix'), ext:get('type'), ext:get('suffix'))) " />
    </xsl:otherwise>
</xsl:choose>
<!-- write declaration -->
<table class="decl">
 <tr><td>TypeScript</td></tr>
 <tr><td><code><xsl:value-of select="ext:get('decl-body')" disable-output-escaping="yes" /></code></td></tr>
 <xsl:if test="count(./body/*)>0">
    <xsl:value-of select="ext:let('curr-item', .)" />
    <tr><td><pre><xsl:value-of select="ext:call('write-description.xsl', /)" disable-output-escaping="yes" /></pre></td></tr>
 </xsl:if>
</table>
    </xsl:template>
</xsl:stylesheet>
