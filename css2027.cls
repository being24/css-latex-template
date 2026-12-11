\ProvidesClass{css2027}[2026/12/11 Curling Science Symposium 2027]

% (u)pLaTeX非互換パッケージに対して互換させるパッチを読み込む
\RequirePackage{plautopatch}

% A4, 2段組, 本文10pt, 上下余白20mm, 左右余白18mm, 段間8mm, 行送り14.5pt
\LoadClass[
    twocolumn,
    paper=a4,
    fontsize=10pt,
    baselineskip=14.5pt,
    disablejfam,
    head_space=20mm,
    foot_space=20mm,
    gutter=18mm,
    fore-edge=18mm,
    column_gap=8mm
]{jlreq}

\RequirePackage{ifptex}
\RequirePackage{ifluatex}

\PassOptionsToPackage{hyphens}{url}
\RequirePackage{secdot}
\sectiondot{section}
\RequirePackage{here}
\RequirePackage{bm}
\RequirePackage[hyphens]{xurl}
\urlstyle{same}
\RequirePackage{paralist}
\RequirePackage{amssymb, amsmath}
\RequirePackage{mathtools}
\RequirePackage{newtxtext, newtxmath}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{siunitx}
\RequirePackage{indentfirst}
\RequirePackage{type1cm}

\ifluatex
    % LuaLaTeX用日本語設定（原ノ味フォント）
    \RequirePackage{luatexja}
    \RequirePackage{luatexja-fontspec}
    \RequirePackage[haranoaji, no-math, deluxe]{luatexja-preset}

    \RequirePackage{graphicx}
    \RequirePackage[unicode, hidelinks, pdfusetitle]{hyperref}
\else
    \ifuptex
        % upLaTeX用日本語設定（原ノ味フォント）
        \RequirePackage[deluxe]{otf}
        \RequirePackage[haranoaji, noalphabet]{pxchfon}

        \DeclareFontShape{JY2}{hmc}{b}{n}{<->ssub*hmc/bx/n}{}
        \DeclareFontShape{JT2}{hmc}{b}{n}{<->ssub*hmc/m/n}{}

        \RequirePackage{color}
        \RequirePackage[dvipdfmx]{graphicx}
        \RequirePackage[dvipdfmx, unicode, hidelinks, pdfusetitle]{hyperref}
    \else
        \ClassError{css2027}{This class file is for LuaLaTeX or upLaTeX only.}{Use LuaLaTeX or upLaTeX to compile this document.}
    \fi
\fi

% 参考文献（biblatex + biber）
\RequirePackage[
    bibstyle=bibliography,
    sorting=none,
    date=year,
    isbn=false,
    doi,
    giveninits,
    urldate=iso,
    seconds
]{biblatex}
\addbibresource{references.bib}

% ヘッダ（右上のみ・ページ番号なし。plainも統一して1ページ目にも適用）
\NewPageStyle{css2027}{
    running_head_position=top-right,
    odd_running_head={カーリング科学シンポジウム 2027},
    even_running_head={カーリング科学シンポジウム 2027},
    running_head_font={\small},
    nombre={}
}
\ModifyPageStyle{plain}{
    running_head_position=top-right,
    odd_running_head={カーリング科学シンポジウム 2027},
    even_running_head={カーリング科学シンポジウム 2027},
    running_head_font={\small},
    nombre={}
}
\pagestyle{css2027}

% 図表の余白とキャプション設定
\setlength{\intextsep}{6pt}
\RequirePackage{silence}
\WarningFilter{caption}{Unknown document class (or package)}
\RequirePackage{caption}
\RequirePackage{subcaption}
\captionsetup[figure]{labelsep=quad, labelformat=simple, name=\bfseries Fig., skip=5pt, belowskip=0pt}
\captionsetup[subfigure]{labelsep=space, labelformat=simple, name=\bfseries Fig., skip=3pt, belowskip=0pt}
\renewcommand*{\thesubfigure}{(\alph{subfigure})}
\captionsetup[table]{labelsep=quad, labelformat=simple, name=\bfseries Table, skip=5pt, belowskip=0pt}

% 図表・数式の参照用マクロ
\newcommand{\FigTableEq}[3][]{%
    \def\temp{#1}%
    \ifx\temp\empty
        {#2~\ref{#3}}%
    \else
        \textbf{#2~\ref{#3}}%
    \fi
}
\newcommand{\Fig}[2][]{\FigTableEq[#1]{Fig.}{#2}}
\newcommand{\Figure}[2][]{\FigTableEq[#1]{Figure}{#2}}
\newcommand{\Table}[2][]{\FigTableEq[#1]{Table}{#2}}
\newcommand{\Eq}[2][]{\FigTableEq[#1]{Eq.}{#2}}

% 見出しスタイル（左揃え・ゴシック体太字）
\RenewBlockHeading{section}{1}{
    font={\normalsize\sffamily\bfseries},
    after_label_space=0.3\jlreq@zw,
    before_space=8pt,
    after_space=4pt
}
\RenewBlockHeading{subsection}{2}{
    font={\normalsize\sffamily\bfseries},
    after_label_space=0.5\jlreq@zw,
    before_space=6pt,
    after_space=3pt
}
\RenewBlockHeading{subsubsection}{3}{
    font={\normalsize\sffamily\bfseries},
    after_label_space=0.5\jlreq@zw,
    before_space=4pt,
    after_space=2pt
}
\SetBlockHeadingSpaces{
    {_section{*},_subsection{before_space=0pt, after_space=3pt}}
    {_subsection{*},_subsubsection{before_space=0pt, after_space=2pt}}
}

% サブタイトル・所属・所属番号マクロ
\makeatletter
\newcommand{\@subtitle}{}
\newcommand{\subtitle}[1]{\renewcommand{\@subtitle}{#1}}
\newcommand{\@affiliation}{}
\newcommand{\affiliation}[1]{\renewcommand{\@affiliation}{#1}}
\newcommand{\affil}[1]{\texorpdfstring{\textsuperscript{#1}}{}}

% タイトル部（1段組全幅・中央揃え）
\renewcommand{\@maketitle}{%
    \thispagestyle{css2027}%
    \begin{center}%
        {\fontsize{14pt}{19pt}\selectfont\sffamily\bfseries \@title\par}%
        \ifx\@subtitle\@empty\else
            \vspace{4pt}%
            {\fontsize{10.5pt}{15pt}\selectfont ―\@subtitle―\par}%
        \fi
        \vspace{8pt}%
        {\fontsize{10.5pt}{15pt}\selectfont \@author\par}%
        \ifx\@affiliation\@empty\else
            \vspace{4pt}%
            {\fontsize{9.5pt}{13.5pt}\selectfont \@affiliation\par}%
        \fi
    \end{center}%
    \vspace{10pt}%
}
\makeatother
