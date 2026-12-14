#!/usr/bin/env perl

$do_cd = 1;

$latex    = 'uplatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
$dvipdf   = 'dvipdfmx %O -o %D %S';

$bibtex_use = 2;
$bibtex     = 'upbibtex %O %S';
$biber      = 'biber --bblencoding=utf8 -u -U --output_safechars %O %S';

$clean_ext = "$clean_ext run.xml bbl";

# 既定は upLaTeX(3)。LuaLaTeX を使う場合は 4 に変更する。
$pdf_mode   = 3;
$max_repeat = 10;
