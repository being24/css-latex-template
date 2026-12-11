#!/usr/bin/env perl

$do_cd = 1;

$latex    = 'uplatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
$dvipdf   = 'dvipdfmx %O -o %D %S';

$bibtex_use = 2;
$bibtex     = 'upbibtex %O %S';
$biber      = 'biber --bblencoding=utf8 -u -U --output_safechars %O %S';

$clean_ext = "$clean_ext run.xml bbl";

# 既定は LuaLaTeX (4)。upLaTeX を使う場合は 3 に変更するか、latexmk -pdfdvi を実行してください。
$pdf_mode   = 4;
$max_repeat = 10;
