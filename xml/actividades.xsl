<?xml version="1.0" encoding="UTF-8"?>
<!-- ============================================================
    Autor: Jesús M. Balseca Ortega
    Asignatura: LMGSI
    Tarea: Tarea evaluativa 02 - XSLT 
    URL pagina web:
    Fecha: 2025-12-05
==============================================================-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
    
    <!-- Variable para el mes a filtrar -->
    <xsl:variable name="mes" select="11"/>
    
    <xsl:template match="/">
        <html lang="es">
            <head>
                <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
                <meta charset="utf-8"/>
                <meta name="description" content="Página principal" />
                <title>Actividades - Jardín Botánico</title>
            </head>
            <body>
                <header>
                    <img src="../img/logotipo.png" alt="Reservas" />
                    <a href="jardinbotanico_zonas.xml">Zonas</a>
                    <a href="jardinbotanico_plantas.xml">Plantas</a>
                    <a href="jardinbotanico_actividades.xml">Actividades</a>
                </header>
                
                <main>
                    <!-- Filtra actividades según mes = $mes -->
                    <h1>Actividades del mes <xsl:value-of select="$mes"/></h1>
                    <xsl:apply-templates select="//actividad[substring(fechaHora, 6, 2) = format-number($mes, '00')]">
                        <!-- Colocamos el descending para que ponga el orden que queremos -->
                        <xsl:sort select="fechaHora" order="descending"/>
                    </xsl:apply-templates>
                </main>
                
                <footer>
                    <address>&#169; Desarrollado por info@birt.eus</address>
                </footer>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="actividad">
        <article class="actividades">
            <h4>
                <xsl:value-of select="translate(titulo, 'abcdefghijklmnopqrstuvwxyzáéíóúñ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZÁÉÍÓÚÑ')"/> - 
                <xsl:value-of select="count(responsables/responsable)"/> 
                <xsl:choose>
                    <xsl:when test="count(responsables/responsable) = 1"> RESPONSABLE</xsl:when>
                    <xsl:otherwise> RESPONSABLES</xsl:otherwise>
                </xsl:choose>
            </h4>
            <h2>Fecha: <xsl:value-of select="substring(fechaHora, 1, 10)"/></h2>
            <h2>Hora: <xsl:value-of select="substring(fechaHora, 12, 5)"/></h2>
            <h2>Lugar: <xsl:value-of select="@sala"/></h2>
            <ul>
                <xsl:apply-templates select="responsables/responsable"/>
            </ul>
        </article>
    </xsl:template>
    
    <xsl:template match="responsable">
        <li>
            <xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/>
        </li>
    </xsl:template>
    
</xsl:stylesheet>