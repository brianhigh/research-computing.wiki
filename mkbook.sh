#!/bin/sh

# Run this bash script to create ebook from Research Computing wiki.
#
# Tested on Ubuntu 14.04. Requires asciidoc and dblatex packages.
# Tested on OS X 10.9.5, using asciidoc and dblatex from MacPorts.
# Tested on Windows 7, using Cygwin and asciidoc, dblatex and texlive.
#
# Before running, clone the wiki prepository and enter that folder.
#  $ git clone https://github.com/brianhigh/research-computing.wiki.git
#  $ cd research-computing.wiki.git
#
# Also put a2x.conf in that folder. It contains the DBLATEX_OPTS.
#
# For this to make a decent book, the asciidoc pages from the wiki need
# to start with a blank line and need to *not* contain a level 0 header.

asciidoc_book='research_computing.asciidoc'
rm -f "$asciidoc_book"

git pull

perl -pi.bak -e 's/^:[a-z]+:.*//g' *.asciidoc

echo '= Research Computing =
:imagesdir: images

' > Header.asciidoc

cat Header.asciidoc \
    Home.asciidoc \
    infosystems.asciidoc \
    sysanal.asciidoc \
    networking.asciidoc \
    infosec.asciidoc \
    instint.asciidoc \
    resmgmt.asciidoc \
    datafiles.asciidoc \
    databases.asciidoc \
    > "$asciidoc_book"

for f in pdf epub; do \
#for f in epub; do \
    a2x --no-xmllint --conf-file=a2x.conf -d book \
        -f $f "$asciidoc_book"
done

for i in *.bak; do mv $i $(basename $i .bak); done
