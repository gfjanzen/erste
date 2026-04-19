# Erzeugt kapitel-01-erste-schritte.odt (OpenDocument Text) ohne externe Tools.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = $PSScriptRoot
$build = Join-Path $root "_build_odt"
Remove-Item $build -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path (Join-Path $build "META-INF") | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding $false

function Write-Utf8NoBom([string]$Path, [string]$Text) {
  [System.IO.File]::WriteAllText($Path, $Text, $utf8)
}

# mimetype: unkomprimiert, ohne abschließenden Zeilenumbruch (ODF-Empfehlung)
Write-Utf8NoBom (Join-Path $build "mimetype") "application/vnd.oasis.opendocument.text"

Write-Utf8NoBom (Join-Path $build "META-INF\manifest.xml") @"
<?xml version="1.0" encoding="UTF-8"?>
<manifest:manifest xmlns:manifest="urn:oasis:names:tc:opendocument:xmlns:manifest:1.0" manifest:version="1.2">
 <manifest:file-entry manifest:full-path="/" manifest:version="1.2" manifest:media-type="application/vnd.oasis.opendocument.text"/>
 <manifest:file-entry manifest:full-path="content.xml" manifest:media-type="text/xml"/>
 <manifest:file-entry manifest:full-path="styles.xml" manifest:media-type="text/xml"/>
 <manifest:file-entry manifest:full-path="meta.xml" manifest:media-type="text/xml"/>
</manifest:manifest>
"@

Write-Utf8NoBom (Join-Path $build "meta.xml") @"
<?xml version="1.0" encoding="UTF-8"?>
<office:document-meta xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0"
 xmlns:meta="urn:oasis:names:tc:opendocument:xmlns:meta:1.0"
 xmlns:dc="http://purl.org/dc/elements/1.1/"
 office:version="1.2">
 <office:meta>
  <meta:initial-creator>Retro-Code</meta:initial-creator>
  <meta:generator>buch/erste/build-kapitel1-odt.ps1</meta:generator>
  <dc:title>Erste Schritte — Kapitel 1 (Arbeitstitel)</dc:title>
  <dc:language>de</dc:language>
  <dc:subject>Einsteigerhandbuch; Fortran57; Retro-Code</dc:subject>
 </office:meta>
</office:document-meta>
"@

Write-Utf8NoBom (Join-Path $build "styles.xml") @"
<?xml version="1.0" encoding="UTF-8"?>
<office:document-styles xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0"
 xmlns:style="urn:oasis:names:tc:opendocument:xmlns:style:1.0"
 xmlns:fo="urn:oasis:names:tc:opendocument:xmlns:xsl-fo-compatible:1.0"
 office:version="1.2">
 <office:font-face-decls/>
 <office:styles>
  <style:default-style style:family="paragraph">
   <style:paragraph-properties fo:line-height="115%"/>
   <style:text-properties style:font-name="Liberation Serif" fo:font-size="12pt"/>
  </style:default-style>
  <style:style style:name="Standard" style:family="paragraph" style:class="text"/>
  <style:style style:name="Heading_20_1" style:display-name="Heading 1" style:family="paragraph">
   <style:paragraph-properties fo:margin-top="0.42cm" fo:margin-bottom="0.21cm" fo:keep-with-next="always"/>
   <style:text-properties fo:font-size="18pt" fo:font-weight="bold"/>
  </style:style>
  <style:style style:name="Heading_20_2" style:display-name="Heading 2" style:family="paragraph">
   <style:paragraph-properties fo:margin-top="0.35cm" fo:margin-bottom="0.18cm" fo:keep-with-next="always"/>
   <style:text-properties fo:font-size="14pt" fo:font-weight="bold"/>
  </style:style>
 </office:styles>
 <office:automatic-styles/>
 <office:master-styles/>
</office:document-styles>
"@

$content = @"
<?xml version="1.0" encoding="UTF-8"?>
<office:document-content xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0"
 xmlns:style="urn:oasis:names:tc:opendocument:xmlns:style:1.0"
 xmlns:text="urn:oasis:names:tc:opendocument:xmlns:text:1.0"
 xmlns:fo="urn:oasis:names:tc:opendocument:xmlns:xsl-fo-compatible:1.0"
 xmlns:xlink="http://www.w3.org/1999/xlink"
 office:version="1.2">
 <office:scripts/>
 <office:font-face-decls/>
 <office:automatic-styles/>
 <office:body>
  <office:text>
   <text:h text:outline-level="1" text:style-name="Heading_20_1">Kapitel 1 — Erste Schritte</text:h>
   <text:p text:style-name="Standard">Willkommen. Dieses Dokument ist <text:span text:style-name="T1">Kapitel 1</text:span> des geplanten Einsteigerhandbuchs zum Projekt <text:span text:style-name="T1">Retro-Code</text:span> (Interpreter Fortran57 / Fortran I). Der Buchtitel <text:span text:style-name="T1">Erste Schritte</text:span> ist ein <text:span text:style-name="T1">Arbeitstitel</text:span> und kann sich vor der Veröffentlichung noch ändern.</text:p>
   <text:h text:outline-level="2" text:style-name="Heading_20_2">1.1 Worum es geht</text:h>
   <text:p text:style-name="Standard">Sie lernen, Programme im Stil von <text:span text:style-name="T1">Fortran I (1957)</text:span> zu schreiben und mit dem Interpreter <text:span text:style-name="T1">f57</text:span> unter Microsoft Windows auszuführen. Das Buch richtet sich an Einsteigerinnen und Einsteiger: Sie brauchen keine Vorkenntnisse in diesem historischen Sprachdialekt; Grundverständnis für Dateien und eine ruhige Arbeitsweise beim Befolgen der Spaltenregeln genügen, um loszulegen.</text:p>
   <text:h text:outline-level="2" text:style-name="Heading_20_2">1.2 Dieses Handbuch und die Sprachreferenz</text:h>
   <text:p text:style-name="Standard">Die ausführliche <text:span text:style-name="T1">Sprachreferenz</text:span> (Fortran57) bleibt die technische Norm für Syntax, Metazeilen und Fehlermeldungen. Dieses Einsteigerbuch führt ein, erklärt Arbeitsweisen und Zusammenhänge und verweist dort, wo Details nachgeschlagen werden. So vermeiden wir doppelte Pflege und halten den Einstieg schlank.</text:p>
   <text:h text:outline-level="2" text:style-name="Heading_20_2">1.3 Voraussetzungen</text:h>
   <text:p text:style-name="Standard">Für die mit Retro-Code bereitgestellten Pakete ist ein <text:span text:style-name="T1">Windows-PC mit 64-Bit (x64)</text:span> vorgesehen. Sie benötigen einen Texteditor (optional das gebündelte Geany-Paket) und den Interpreter <text:span text:style-name="T1">f57</text:span> aus dem Download <text:span text:style-name="T1">fortran57-interpreter.zip</text:span>. Eine Internetverbindung hilft beim Herunterladen und beim Lesen der Website <text:a xlink:type="simple" xlink:href="https://retro-code.net/">retro-code.net</text:a>; zum Programmieren selbst ist sie nicht durchgehend nötig.</text:p>
   <text:h text:outline-level="2" text:style-name="Heading_20_2">1.4 eBook und Print</text:h>
   <text:p text:style-name="Standard">Das Manuskript soll später sowohl als <text:span text:style-name="T1">E-Book</text:span> als auch in <text:span text:style-name="T1">gedruckter Form</text:span> erscheinen. Schreiben Sie mit Blick auf beide Medien: kurze Absätze, klare Überschriftenebenen und Abbildungen, die sich auf dem Bildschirm und auf Papier gleichermaßen eignen. Den endgültigen Satz (Schrift, Ränder, Kolumnen) legt die Verlags- oder Selbstverlagsproduktion fest; diese Vorlage ist bewusst neutral gehalten.</text:p>
   <text:h text:outline-level="2" text:style-name="Heading_20_2">1.5 Wie Sie weiterarbeiten</text:h>
   <text:p text:style-name="Standard">Lesen Sie die Kapitel der Reihe nach oder springen Sie zu den Übungen, sobald Sie die ersten Begriffe (Fixed Form, Statement-Nummer, <text:span text:style-name="T1">FORMAT</text:span>) kennen. Rückmeldungen und Korrekturhinweise zum Einsteigerbuch können an die auf der Website angegebene Kontaktadresse gesendet werden.</text:p>
   <text:p text:style-name="Standard">Die folgenden Kapitel (Arbeitsplan) werden in späteren Manuskriptdateien ergänzt — etwa Installation der Werkzeuge, das erste lauffähige Programm und der Umgang mit typischen Fehlermeldungen.</text:p>
  </office:text>
 </office:body>
</office:document-content>
"@

# Text-Char-Style T1 für hervorgehobene Begriffe (Standard fett simulieren)
$content = $content.Replace(
  '<office:automatic-styles/>',
  @"
 <office:automatic-styles>
  <style:style style:name="T1" style:family="text">
   <style:text-properties fo:font-weight="bold"/>
  </style:style>
 </office:automatic-styles>
"@.TrimEnd())

Write-Utf8NoBom (Join-Path $build "content.xml") $content

$out = Join-Path $root "kapitel-01-erste-schritte.odt"
if (Test-Path $out) { Remove-Item $out -Force }

$zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Create)

function Add-ZipEntry([string]$RelPath, [string]$FullPath, [bool]$NoCompress) {
  $level = if ($NoCompress) {
    [System.IO.Compression.CompressionLevel]::NoCompression
  } else {
    [System.IO.Compression.CompressionLevel]::Optimal
  }
  $entry = $zip.CreateEntry($RelPath, $level)
  $bytes = [System.IO.File]::ReadAllBytes($FullPath)
  $s = $entry.Open()
  try { $s.Write($bytes, 0, $bytes.Length) }
  finally { $s.Dispose() }
}

# ODF: mimetype zuerst, unkomprimiert
Add-ZipEntry "mimetype" (Join-Path $build "mimetype") $true
Add-ZipEntry "content.xml" (Join-Path $build "content.xml") $false
Add-ZipEntry "styles.xml" (Join-Path $build "styles.xml") $false
Add-ZipEntry "meta.xml" (Join-Path $build "meta.xml") $false
Add-ZipEntry "META-INF/manifest.xml" (Join-Path $build "META-INF\manifest.xml") $false

$zip.Dispose()

Remove-Item $build -Recurse -Force
Write-Host "OK: $out"
