<?xml version="1.0" encoding="windows-1252"?>
<!-- writes the name search box of the web content pane (web-hhc.html)
     the box uses search-index.js (write-search-index.xsl) and res/search.js;
     while the results are shown, res/search.css hides the content tree of the pane
  -->
<xsl:stylesheet
    version="1.0"
    xmlns:ext="urn:gehtsoft-exslt"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" />
    <xsl:namespace-alias stylesheet-prefix="ext" result-prefix="#default"/>
    <xsl:template match="/" >
<div class="search" role="search" id="search-box" hidden="">
    <label class="search-label" for="search-input"><xsl:value-of select="ext:get('_string_search')" /></label>
    <xsl:element name="input">
        <xsl:attribute name="type">search</xsl:attribute>
        <xsl:attribute name="id">search-input</xsl:attribute>
        <xsl:attribute name="class">search-input</xsl:attribute>
        <xsl:attribute name="autocomplete">off</xsl:attribute>
        <xsl:attribute name="spellcheck">false</xsl:attribute>
        <xsl:attribute name="aria-controls">search-results</xsl:attribute>
        <xsl:attribute name="placeholder"><xsl:value-of select="ext:get('_string_search')" /></xsl:attribute>
    </xsl:element>
    <p class="search-status" id="search-status" role="status"></p>
    <ul class="search-results" id="search-results"></ul>
</div>
<script type="text/javascript" src="search-index.js" defer=""></script>
<script type="text/javascript" src="res/search.js" defer=""></script>
    </xsl:template>
</xsl:stylesheet>
