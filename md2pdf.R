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

pandoc <- 'pandoc -o SeqPlots.tex -t latex --latex-engine=xelatex -RSs --reference-links --chapters --number-sections --toc --listings --normalize --self-contained --csl=apa.csl -H margins.sty -V papersize:"a4paper"'
md <- c('Home.md', 'Quick Start.md', 'Installation - Mac OS X app.md', 'Installation - R package.md', 'Installation - Deployment on the server.md',
        'Adding and managing files.md', 'Creating new plot sets.md', 'Viewing and manipulating plots.md', 'Heatmaps.md', 'Outputs.md', 
        'AdvOup.md', 'Errors explained.md', 'Version History.md', 'Terms.md')
cat(paste(pandoc, paste0('"', md[1:6], '"', collapse=' ')))
system( paste(pandoc, paste0('"', md[1:6], '"', collapse=' ')), intern = TRUE )
writeLines(gsub('\\\\begin\\{figure\\}\\[htbp\\]', '\\\\begin{figure}[H]', readLines('SeqPlots.tex')), 'SeqPlotsH.tex')

pandocPDF <- 'pandoc -o SeqPlots.pdf -t latex --latex-engine=xelatex -RSs --reference-links --chapters --number-sections --toc --listings --normalize --self-contained --csl=apa.csl -H margins.sty -V papersize:"a4paper"'
system( paste(pandocPDF, paste0('"', md[1:6], '"', collapse=' ')), intern = TRUE )




cat(paste(pandoc, paste0('"', md[1:2], '"', collapse=' ')))
openURL('SeqPlots3.pdf')
library(knitr)
writeLines(c('R:', 'S:', 's:', 'reference-links:', 'chapters:', 'number-sections:', 'toc:', 'listings:', 'normalize:', 'self-contained:'), con='config.txt')

pandoc(md, format='latex', ext='pdf', config = 'config.txt')

mogrify -density 96 -units PixelsPerInch myimage.png
