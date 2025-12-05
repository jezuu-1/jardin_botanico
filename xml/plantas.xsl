<?xml version="1.0" encoding="UTF-8"?>
<!-- ============================================================
    Autor: Jesús M. Balseca Ortega
    Asignatura: LMGSI
    Tarea: Tarea evaluativa 02 - XSLT 
    URL pagina web:
    Fecha: 2025-12-05
==============================================================-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
    
    <xsl:template match="/">
        <html lang="es">
            <head>
                <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
                <meta charset="utf-8"/>
                <meta name="description" content="Página principal" />
                <title>Plantas - Jardín Botánico</title>
            </head>
            <body>
                <header>
                    <img src="../img/logotipo.png" alt="Reservas" />
                    <a href="jardinbotanico_zonas.xml">Zonas</a>
                    <a href="jardinbotanico_plantas.xml">Plantas</a>
                    <a href="jardinbotanico_actividades.xml">Actividades</a>
                </header>
                
                <main id="jardinbotanico">
                    <h1>PLANTAS</h1>
                    <xsl:apply-templates select="//planta"/>
                </main>
                
                <footer>
                    <address>&#169; Desarrollado por info@birt.eus</address>
                </footer>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="planta">
        <article class="articulo">
            <img class="imagen" src="../img/{@foto}" />
            <!-- Si la luminosidad es alta coloca un icono extra-->
            <xsl:if test="luminosidad='Alta'">
                <img src="../img/Alta.png" class="alta-icono"/>
            </xsl:if>
            <!-- Nombre común que queda enlazado a wikipedia por familia -->
            <h2>
                <a href="https://es.wikipedia.org/wiki/{@familia}" target="_blank">
                    <xsl:value-of select="nombreComun"/>
                </a>
            </h2>
            
            <h3>
                <xsl:value-of select="luminosidad"/>
            </h3>
        </article>
    </xsl:template>
    
</xsl:stylesheet>