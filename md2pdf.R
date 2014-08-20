# pandoc.exe [OPTIONS] [FILES]
# Input formats:  docbook, haddock, html, json, latex, markdown, markdown_github,
# markdown_mmd, markdown_phpextra, markdown_strict, mediawiki,
# native, opml, org, rst, textile
# Output formats: asciidoc, beamer, context, docbook, docx, dzslides, epub, epub3,
# fb2, html, html5, icml, json, latex, man, markdown,
# markdown_github, markdown_mmd, markdown_phpextra,
# markdown_strict, mediawiki, native, odt, opendocument, opml,
# org, pdf*, plain, revealjs, rst, rtf, s5, slideous, slidy,
# texinfo, textile
# [*for pdf output, use latex or beamer and -o FILENAME.pdf]
# Options:
#   -f FORMAT, -r FORMAT  --from=FORMAT, --read=FORMAT
# -t FORMAT, -w FORMAT  --to=FORMAT, --write=FORMAT
# -o FILENAME           --output=FILENAME
# --data-dir=DIRECTORY
# --strict
# -R                    --parse-raw
# -S                    --smart
# --old-dashes
# --base-header-level=NUMBER
# --indented-code-classes=STRING
# -F PROGRAM            --filter=PROGRAM
# --normalize
# -p                    --preserve-tabs
# --tab-stop=NUMBER
# -s                    --standalone
# --template=FILENAME
# -M KEY[:VALUE]        --metadata=KEY[:VALUE]
# -V KEY[:VALUE]        --variable=KEY[:VALUE]
# -D FORMAT             --print-default-template=FORMAT
# --print-default-data-file=FILE
# --no-wrap
# --columns=NUMBER
# --toc, --table-of-contents
# --toc-depth=NUMBER
# --no-highlight
# --highlight-style=STYLE
# -H FILENAME           --include-in-header=FILENAME
# -B FILENAME           --include-before-body=FILENAME
# -A FILENAME           --include-after-body=FILENAME
# --self-contained
# --offline
# -5                    --html5
# --html-q-tags
# --ascii
# --reference-links
# --atx-headers
# --chapters
# -N                    --number-sections
# --number-offset=NUMBERS
# --no-tex-ligatures
# --listings
# -i                    --incremental
# --slide-level=NUMBER
# --section-divs
# --default-image-extension=extension
# --email-obfuscation=none|javascript|references
# --id-prefix=STRING
# -T STRING             --title-prefix=STRING
# -c URL                --css=URL
# --reference-odt=FILENAME
# --reference-docx=FILENAME
# --epub-stylesheet=FILENAME
# --epub-cover-image=FILENAME
# --epub-metadata=FILENAME
# --epub-embed-font=FILE
# --epub-chapter-level=NUMBER
# --latex-engine=PROGRAM
# --bibliography=FILE
# --csl=FILE
# --citation-abbreviations=FILE
# --natbib
# --biblatex
# -m[URL]               --latexmathml[=URL], --asciimathml[=URL]
# --mathml[=URL]
# --mimetex[=URL]
# --webtex[=URL]
# --jsmath[=URL]
# --mathjax[=URL]
# --gladtex
# --trace
# --dump-args
# --ignore-args
# -v                    --version
# -h                    --help

pandoc <- 'pandoc -o SeqPlots.tex -t latex --latex-engine=xelatex -RSs --reference-links --chapters --number-sections --toc --normalize --self-contained --csl=apa.csl -H margins.sty -V papersize:"a4paper" --highlight-style=tango'
md <- c('h.md', 'HomeNoTOC.md', 'QuickStart.md', 'Install_OSX.md', 'Install_R.md', 'Install_server.md',
        'Files.md', 'PlotSets.md', 'Plotting.md', 'Heatmaps.md', 'Outputs.md', 'SaveAndLoad.md',
        'AdvOup.md', 'Errors.md', 'Versions.md', 'Terms.md')
#cat(paste(pandoc, paste0('"', md, '"', collapse=' ')))
system( paste(pandoc, paste0('"', md, '"', collapse=' ')), intern = TRUE )
writeLines(gsub('\\\\begin\\{figure\\}\\[htbp\\]', '\\\\begin{figure}[H]', readLines('SeqPlots.tex')), 'SeqPlotsH.tex')

pandocPDF <- 'pandoc -o SeqPlots2.pdf -t latex --latex-engine=xelatex -RSs --reference-links --chapters --number-sections --toc --normalize --self-contained -H margins.sty -V papersize:"a4paper" --highlight-style=tango'
system( paste(pandocPDF, paste0('"', md, '"', collapse=' ')), intern = TRUE )

##Rmd for vignette
system( paste('pandoc -o SeqPlotsAll.Rmd', paste0('"', md, '"', collapse=' ')), intern = TRUE )

##Tex for wignette
system( paste('pandoc -o SeqPlotsVignette.tex -t latex -RSs --self-contained --toc', paste0('"', md[-4], '"', collapse=' ')), intern = TRUE )
writeLines(gsub('\\\\begin\\{figure\\}\\[htbp\\]', '\\\\begin{figure}[H]', readLines('SeqPlotsVignette.tex')), 'SeqPlotsVignette.Rnw')

cat(paste(pandoc, paste0('"', md[1:2], '"', collapse=' ')))
openURL('SeqPlots3.pdf')
library(knitr)
writeLines(c('R:', 'S:', 's:', 'reference-links:', 'chapters:', 'number-sections:', 'toc:', 'listings:', 'normalize:', 'self-contained:'), con='config.txt')

pandoc(md, format='latex', ext='pdf', config = 'config.txt')

mogrify -density 150 -units PixelsPerInch myimage.png
