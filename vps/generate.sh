#! /bin/bash

# Install first asciidoctor and asciidoctor diagram which are Ruby modules
# gem install asciidoctor-diagram

# Installation for qrcode generation (versions required by asciidoctor-diagram)
# gem install barby -v '~> 0.6.8'
# gem install rqrcode -v '~> 2.0'

# Installation for syntax highlighting
# gem install rouge -v '< 4.6'

# Installation for epub3 generation
# gem install asciidoctor-epub3

# The document name is taken from the directory of this script:
# vps/generate.sh builds vps/vps_installation.asc, and so on.
# The script can be launched from any directory.

set -ex
cd "$(dirname "$(realpath "$0")")"
doc="$(basename "$PWD")_installation"

asciidoctor -r asciidoctor-diagram -a toc -a data-uri -a allow-uri-read -a source-highlighter=rouge -b html "$doc.asc"
asciidoctor-pdf -r asciidoctor-diagram -a toc -a data-uri -a allow-uri-read -a source-highlighter=rouge -d book "$doc.asc"
asciidoctor-epub3 -r asciidoctor-diagram -a toc -a allow-uri-read "$doc.asc"
asciidoctor -r asciidoctor-diagram -a toc -a allow-uri-read -a source-highlighter=rouge -b docbook "$doc.asc"
pandoc -f docbook -t rst "$doc.xml" -o "$doc.tmp"
echo '
.. toctree::
   :maxdepth: 2
   :caption: Table des matières

' > "$doc.rst"
cat "$doc.tmp" >> "$doc.rst"
rm "$doc.tmp"

pip-compile --output-file=- > requirements.tmp && mv requirements.tmp requirements.txt
