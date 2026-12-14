<?xml version="1.0" encoding="windows-1252"?>
<!-- writes search-index.js: the data of the name search in the web version

     input document: help-index (the pages which were actually written)
     the entries are taken from the model (ext:get('g-root')): groups, articles,
     classes and class members; an item is included only when its page exists

     each entry is [name, kind, owner, detail, brief, file]
  -->
<xsl:stylesheet
    version="1.0"
    xmlns:ext="urn:gehtsoft-exslt"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" />
    <xsl:namespace-alias stylesheet-prefix="ext" result-prefix="#default"/>

    <!-- written pages, looked up in the help-index document -->
    <xsl:key name="page" match="/root/key" use="@local" />
    <!-- groups, looked up in the model document -->
    <xsl:key name="group" match="/root/group" use="@key" />

    <xsl:template match="/" >
        <xsl:variable name="pages" select="/" />
var searchStrings = {
    found: "<xsl:call-template name="js-string"><xsl:with-param name="s" select="ext:get('_string_searchfound')" /></xsl:call-template>",
    shown: "<xsl:call-template name="js-string"><xsl:with-param name="s" select="ext:get('_string_searchshown')" /></xsl:call-template>",
    none: "<xsl:call-template name="js-string"><xsl:with-param name="s" select="ext:get('_string_searchnone')" /></xsl:call-template>"
};
var searchIndex = [
<xsl:for-each select="ext:get('g-root')/group | ext:get('g-root')/article | ext:get('g-root')/class | ext:get('g-root')/class/member">
    <xsl:variable name="item" select="." />
    <xsl:variable name="file">
        <xsl:choose>
            <xsl:when test="name(.)='member'"><xsl:value-of select="concat(../@key, '.', ./@key, '.html')" /></xsl:when>
            <xsl:otherwise><xsl:value-of select="concat(./@key, '.html')" /></xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <xsl:variable name="name">
        <xsl:choose>
            <xsl:when test="name(.)='group' or name(.)='article'"><xsl:value-of select="ext:removehtml(string(ext:parsebbcode(./@title)))" /></xsl:when>
            <xsl:otherwise><xsl:value-of select="ext:removehtml(string(ext:parsebbcode(./@name)))" /></xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <xsl:variable name="kind">
        <xsl:choose>
            <xsl:when test="name(.)='class'">
                <xsl:variable name="class-type" select="ext:get('g-classes-groups')/classes-groups/class-group/type[./@name=$item/@type]" />
                <xsl:choose>
                    <xsl:when test="count($class-type/@display) > 0"><xsl:value-of select="$class-type/@display" /></xsl:when>
                    <xsl:otherwise><xsl:value-of select="./@type" /></xsl:otherwise>
                </xsl:choose>
            </xsl:when>
            <xsl:when test="name(.)='member'"><xsl:value-of select="./@type" /></xsl:when>
            <xsl:otherwise><xsl:value-of select="name(.)" /></xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <xsl:variable name="owner">
        <xsl:choose>
            <xsl:when test="name(.)='member'"><xsl:value-of select="ext:removehtml(string(ext:parsebbcode(../@name)))" /></xsl:when>
            <xsl:otherwise><xsl:value-of select="ext:removehtml(string(ext:parsebbcode(string(key('group', ./@in-group)/@title))))" /></xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <xsl:variable name="detail">
        <xsl:if test="name(.)='member' and (./@type='method' or ./@type='function' or ./@type='constructor') and count(./declaration) > 0">
            <xsl:value-of select="concat('(', string(ext:parsebbcode(./declaration[1]/@params)), ')')" />
        </xsl:if>
    </xsl:variable>
    <xsl:for-each select="$pages">
        <xsl:if test="count(key('page', $file)) > 0 and string-length($name) > 0">
            <xsl:text>["</xsl:text>
            <xsl:call-template name="js-string"><xsl:with-param name="s" select="$name" /></xsl:call-template>
            <xsl:text>","</xsl:text>
            <xsl:call-template name="js-string"><xsl:with-param name="s" select="$kind" /></xsl:call-template>
            <xsl:text>","</xsl:text>
            <xsl:call-template name="js-string"><xsl:with-param name="s" select="$owner" /></xsl:call-template>
            <xsl:text>","</xsl:text>
            <xsl:call-template name="js-string"><xsl:with-param name="s" select="$detail" /></xsl:call-template>
            <xsl:text>","</xsl:text>
            <xsl:call-template name="js-string"><xsl:with-param name="s" select="ext:removehtml(string(ext:parsebbcode(string($item/@brief))))" /></xsl:call-template>
            <xsl:text>","</xsl:text>
            <xsl:call-template name="js-string"><xsl:with-param name="s" select="$file" /></xsl:call-template>
            <xsl:text>"],&#10;</xsl:text>
        </xsl:if>
    </xsl:for-each>
</xsl:for-each>
<xsl:text>];&#10;</xsl:text>
    </xsl:template>

    <!-- writes a string as the content of a double-quoted JavaScript string literal -->
    <xsl:template name="js-string">
        <xsl:param name="s" />
        <xsl:value-of select="ext:replace(ext:replace(ext:replace(ext:replace(ext:replace(ext:replace(ext:replace(string($s),
            '\', '\\'),
            '&quot;', '\&quot;'),
            '&#13;', ' '),
            '&#10;', ' '),
            '&#9;', ' '),
            '&#x2028;', ' '),
            '&#x2029;', ' ')" />
    </xsl:template>
</xsl:stylesheet>
