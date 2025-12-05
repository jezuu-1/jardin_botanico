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
                <title>Zonas - Jardín Botánico</title>
            </head>
            <body>
                <header>
                    <img src="../img/logotipo.png" alt="Reservas" />
                    <a href="jardinbotanico_zonas.xml">Zonas</a>
                    <a href="jardinbotanico_plantas.xml">Plantas</a>
                    <a href="jardinbotanico_actividades.xml">Actividades</a>
                </header>
                
                <main>
                    <h1>ZONAS</h1>
                    <table>
                        <tr>
                            <th>ZONA</th>
                            <th>Ubicación</th>
                            <th>Horario</th>
                        </tr>
                        <!-- Solo se muestra las zonas con apertura <=10 -->
                        <xsl:apply-templates select="//zona[number(substring-before(horarioapertura, ':')) &lt;= 10]"/>
                    </table>
                </main>
                
                <footer>
                    <address>&#169; Desarrollado por info@birt.eus</address>
                </footer>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="zona">
        <tr>
            <td><xsl:value-of select="nombre"/></td>
            <td>
                <xsl:choose>
                    <!-- Si contiene exterior lo marca en azul -->
                    <xsl:when test="contains(ubicacion, 'Exterior')">
                        <xsl:attribute name="class">azul</xsl:attribute>
                    </xsl:when>
                </xsl:choose>
                <xsl:value-of select="ubicacion"/>
            </td>
            <td>
                <xsl:value-of select="horarioapertura"/> - <xsl:value-of select="horariocierre"/>
            </td>
        </tr>
    </xsl:template>
    
</xsl:stylesheet>