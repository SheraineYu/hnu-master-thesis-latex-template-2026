\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{hnuthesis}
    [2017/07/19 v0.1 HNU thesis template]

% 变量
\newif\if@hnu@doctor
\newif\if@hnu@numerical
\newif\if@hnu@super
\newif\if@hnu@pdf
\newif\ifhnublind
\hnublindfalse
\DeclareOption{master}{\@hnu@doctorfalse}
\DeclareOption{doctor}{\@hnu@doctortrue}
\DeclareOption{print}{\@hnu@pdffalse}
\DeclareOption{pdf}{\@hnu@pdftrue}
\DeclareOption{super}{\@hnu@numericaltrue\@hnu@supertrue}
\DeclareOption{numbers}{\@hnu@numericaltrue\@hnu@superfalse}
\DeclareOption{authoryear}{\@hnu@numericalfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ExecuteOptions{master,chinese,print,super}
\ProcessOptions\relax
\newif\if@hnu@addtocspace
\if@hnu@pdf
  \PassOptionsToClass{oneside}{book}
\fi
\PassOptionsToPackage{no-math}{fontspec}
\LoadClass[UTF8, a4paper, openany, zihao=-4]{ctexbook}[2015/05/14]
\RequirePackage{etoolbox}
\@ifclasslater{ctexbook}{2015/05/14}{}{%
    \ClassError{hnuthesis}{%
        Requiring ctex 2.0 or later version!\MessageBreak
        Please update the package using your\MessageBreak
        TeX package manager or from CTAN
    }{%
        See logs for more details.
    }
}
\defaultfontfeatures{Ligatures=TeX}
\IfFontExistsTF{Times New Roman}{%
  % HNU requires English letters and numbers to use Times New Roman.
  \setmainfont{Times New Roman}%
  \IfFontExistsTF{Arial}{%
    \setsansfont{Arial}%
  }{%
    \setsansfont{Times New Roman}%
  }%
  \IfFontExistsTF{Courier New}{%
    \setmonofont{Courier New}%
  }{%
    \setmonofont{Times New Roman}%
  }%
}{%
  \IfFileExists{fonts/mscore/times.ttf}{%
    \setmainfont{times.ttf}[%
      Path = fonts/mscore/,
      BoldFont = timesbd.ttf,
      ItalicFont = timesi.ttf,
      BoldItalicFont = timesbi.ttf]%
    \setsansfont{arial.ttf}[%
      Path = fonts/mscore/,
      BoldFont = arialbd.ttf,
      ItalicFont = ariali.ttf,
      BoldItalicFont = arialbi.ttf]%
    \setmonofont{cour.ttf}[%
      Path = fonts/mscore/,
      BoldFont = courbd.ttf,
      ItalicFont = couri.ttf,
      BoldItalicFont = courbi.ttf]%
  }{%
    \setmainfont{DejaVu Serif}%
    \setsansfont{DejaVu Sans}%
    \setmonofont{DejaVu Sans Mono}%
  }%
}
\IfFileExists{simsun.ttc}{%
  \setCJKmainfont{simsun.ttc}%
  \setCJKfamilyfont{hnusong}{simsun.ttc}%
  \renewcommand\songti{\CJKfamily{hnusong}}%
  \IfFileExists{simhei.ttf}{%
    \setCJKsansfont{simhei.ttf}[ItalicFont=simhei.ttf,BoldFont=simhei.ttf,BoldItalicFont=simhei.ttf]%
    \setCJKfamilyfont{hnuhei}{simhei.ttf}[ItalicFont=simhei.ttf,BoldFont=simhei.ttf,BoldItalicFont=simhei.ttf]%
    \renewcommand\heiti{\CJKfamily{hnuhei}}%
  }{}%
}{%
  \IfFileExists{fonts/noto-cjk/NotoSerifCJKsc-Regular.otf}{%
    \setCJKmainfont{NotoSerifCJKsc-Regular.otf}[%
      Path = fonts/noto-cjk/,
      BoldFont = NotoSerifCJKsc-Bold.otf]%
    \setCJKsansfont{NotoSansCJKsc-Regular.otf}[%
      Path = fonts/noto-cjk/,
      BoldFont = NotoSansCJKsc-Bold.otf]%
    \setCJKfamilyfont{hnusong}{NotoSerifCJKsc-Regular.otf}[%
      Path = fonts/noto-cjk/,
      BoldFont = NotoSerifCJKsc-Bold.otf]%
    \setCJKfamilyfont{hnuhei}{NotoSansCJKsc-Regular.otf}[%
      Path = fonts/noto-cjk/,
      BoldFont = NotoSansCJKsc-Bold.otf]%
    \renewcommand\songti{\CJKfamily{hnusong}}%
    \renewcommand\heiti{\CJKfamily{hnuhei}}%
  }{%
    \IfFontExistsTF{SimSun}{%
      \setCJKmainfont{SimSun}%
      \setCJKfamilyfont{hnusong}{SimSun}%
      \renewcommand\songti{\CJKfamily{hnusong}}%
    }{}%
    \IfFontExistsTF{SimHei}{%
      \setCJKsansfont{SimHei}[ItalicFont=SimHei,BoldFont=SimHei,BoldItalicFont=SimHei]%
      \setCJKfamilyfont{hnuhei}{SimHei}[ItalicFont=SimHei,BoldFont=SimHei,BoldItalicFont=SimHei]%
      \renewcommand\heiti{\CJKfamily{hnuhei}}%
    }{}%
  }{}%
}
\RequirePackage{hyperref}
\hypersetup{
    bookmarksopen=true,
    bookmarksnumbered=true,
    bookmarksopenlevel=1,
    CJKbookmarks=true,
    pdfborder=0 0 0,
    unicode=true,
    linktoc=all,
}
\if@hnu@pdf
    \hypersetup{
        colorlinks=true,
        allcolors=blue,
    }
\fi

\AtBeginDocument{
    \hypersetup{
        pdftitle={\hnu@title},
        pdfauthor={\hnu@author}
    }
}

\RequirePackage{xparse}
\NewDocumentCommand\setfontsize{mo}{\IfValueTF{#2}{\fontsize{#1}{#2}}{\fontsize{#1}{2\dimexpr#1}}\linespread{1}\selectfont\relax}
\newcommand\zhspace[1][1]{\hspace{#1\ccwd}}
\newcommand\hnu@underline[2][6em]{%
    \hskip1pt\underline{\hb@xt@ #1{#2\hss}}\hskip3pt\relax
}
\def\hnu@define@term#1{
    \expandafter\gdef\csname #1\endcsname##1{
        \expandafter\gdef\csname hnu@#1\endcsname{##1}
    }
    \csname #1\endcsname{}
}
\hnu@define@term{hnucode}
\hnu@define@term{hnuname}
\hnu@define@term{title}
\hnu@define@term{clc}
\hnu@define@term{secrettext}
\hnu@define@term{author}
\hnu@define@term{authorid}
\hnu@define@term{college}
\hnu@define@term{major}
\hnu@define@term{workon}
\hnu@define@term{supervisor}
\hnu@define@term{cosupervisor}
\hnu@define@term{submitdate}
\hnu@define@term{defensedate}
\hnu@define@term{chair}
\hnu@define@term{entitle}
\hnu@define@term{enauthor}
\hnu@define@term{enmajor}
\hnu@define@term{endoctor}
\hnu@define@term{enmaster}
\hnu@define@term{enbachelor}
\hnu@define@term{enhnuname}
\hnu@define@term{ensupervisor}
\hnu@define@term{endate}

\if@hnu@doctor
  \newcommand\hnu@thesisname{博士学位论文}%
\else
  \newcommand\hnu@thesisname{硕士学位论文}%
\fi

% 表格：
% 三线表
\RequirePackage{booktabs}
\RequirePackage{multirow}
% 跨页表格
% \RequirePackage{longtable}



% 题注、标题
\renewcommand\listfigurename{插图索引}
\renewcommand\listtablename{附表索引}
\newcommand\hnu@notesname{\textbf{注}：}
\newcommand\hnu@enabstractname{Abstract}
\newcommand\hnu@abstractname{摘\quad 要}
\newcommand\hnu@acknowledgementsname{致\quad 谢}
\newcommand\hnu@tocname{目\quad 录}
\newcommand\hnu@summaryname{结论}
\newcommand\hnu@notationname{符号说明}
\def\equationautorefname~#1\null{公式~(#1)\null}%
\def\footnoteautorefname{脚注}%
\def\itemautorefname~#1\null{第~#1~项\null}%
\def\figureautorefname{图}%
\def\tableautorefname{表}%
\def\partautorefname~#1\null{第~#1~部分\null}%
\def\appendixautorefname{}%
\def\chapterautorefname~#1\null{第~#1~章\null}%
\def\sectionautorefname~#1\null{第~#1~节\null}%
\def\subsectionautorefname~#1\null{第~#1~小节\null}%
\def\subsubsectionautorefname~#1\null{第~#1~小小节\null}%
\def\paragraphautorefname~#1\null{第~#1~段\null}%
\def\subparagraphautorefname~#1\null{第~#1~小段\null}%
\def\theoremautorefname{定理}%
\def\pageautorefname~#1\null{第~#1~页\null}%

% 页面设置
\RequirePackage{geometry}
\geometry{
    paper=a4paper,
    top=2.5cm, bottom=2.5cm,
    left=3cm, right=3cm,
    headheight=0.5cm, headsep=1.2cm,
    footskip=1cm}
\RequirePackage{fancyhdr}
\renewcommand{\headrulewidth}{0.4pt}
\fancypagestyle{hnu@headings}{%
  \fancyhf{}%
  \fancyhead[CE]{\raisebox{7mm}[0pt][0pt]{\songti\setfontsize{9pt}[9pt]\hnu@title}}%
  \fancyhead[CO]{\raisebox{7mm}[0pt][0pt]{\songti\setfontsize{9pt}[9pt]\hnu@hnuname\hnu@thesisname}}
  \fancyfoot[C]{\rmfamily\setfontsize{9pt}[9pt]\thepage}
  \fancyheadoffset[LO,LE]{3mm}
  \fancyheadoffset[RO,RE]{-3mm}
  \makeatletter
  \def\headrule{
    \if@fancyplain\let\headrulewidth\plainheadrulewidth\fi%
    \vskip-7mm
    \hrule\@height 1.0pt \@width\headwidth\vskip 1pt %上面线为1pt粗
    \hrule\@height 0.5pt \@width\headwidth  %下面0.5pt粗
    \vskip-2\headrulewidth\vskip-1pt}      %两条线的距离1pt
}%

\fancypagestyle{hnu@notation}{\fancyfoot{}}
\pagestyle{hnu@headings}
\patchcmd\chaptermark{#1}{\protect\spacetitle{#1}}{}{}
\renewcommand*{\cleardoublepage}{\clearpage\if@twoside \ifodd\c@page\else
  \hbox{}\thispagestyle{empty}\newpage\if@twocolumn\hbox{}\newpage\fi\fi\fi}
\g@addto@macro\frontmatter{%
  \pagenumbering{Roman}%
}
\renewcommand\mainmatter{%
  \clearpage
  \pagenumbering{arabic}%
  \@mainmattertrue
}

% 列表
\RequirePackage{enumitem}
\setitemize{leftmargin=3em,itemsep=0em,partopsep=0em,parsep=0em,topsep=-0em}
\setenumerate{leftmargin=3em,itemsep=0em,partopsep=0em,parsep=0em,topsep=0em}

% 章节、段落、页眉、页脚
\renewcommand\chapter{%
  \if@openright\cleardoublepage\else\clearpage\fi
  \setlength{\baselineskip}{20pt}
  \renewcommand{\CJKglue}{\hskip 0.5pt plus \baselineskip}
  \global\@topnum\z@
  \@afterindenttrue
  \secdef\@chapter\@schapter
}

\RequirePackage{pifont}
\def\hnu@textcircled#1{%
  \ifnum\value{#1} >9
    \ClassError{hnuthesis}%
      {Too many footnotes in this page.}{Keep footnote less than 10.}
  \fi
  \ding{\the\numexpr\value{#1}+191\relax}
}

\RequirePackage{stringstrings}
\newcounter{titlelength}
\newcommand\spacetitle[1]{%
  \@getstringlength{#1}{titlelength}%
  \ifnum\thetitlelength=2{\ziju{2}#1}\else%
    \ifnum\thetitlelength=3{\ziju{1}#1}\else%
      \ifnum\thetitlelength=4{\ziju{0.5}#1}\else#1%
      \fi
    \fi
  \fi
}
\setcounter{secnumdepth}{5}
\ctexset{
    chapter = {
        format      = \centering\heiti\setfontsize{18pt}[20pt],
        nameformat  = {},
        % titleformat = \spacetitle,
        number      = \thechapter,
        aftername   = \hspace{\ccwd},
        beforeskip  = 10bp,
        afterskip   = 30bp,
        % fixskip   = true, % will be used in future version
    },
    section = {
        format     = \heiti\setfontsize{15pt}[20pt],
        aftername  = \hspace{\ccwd},
        beforeskip = 12pt,
        afterskip  = 12pt,
    },
    subsection = {
        format     = \heiti\setfontsize{14pt}[20pt],
        aftername  = \hspace{\ccwd},
        % indent     = 2\ccwd,
        beforeskip = 6pt,
        afterskip  = 6pt,
    },
    subsubsection = {
        format    = \heiti\setfontsize{12pt}[20pt],
        number    = (\arabic{subsubsection}),
        % aftername = \hspace{\ccwd},
        beforeskip = 6pt,
        afterskip  = 6pt,
        % indent    = 3\ccwd,
    },
    paragraph = {
        format    = \heiti\setfontsize{12pt}[20pt],
        number    = (\arabic{paragraph}),
        aftername = \hspace{\ccwd},
        % indent    = 3\ccwd,
    },
    subparagraph = {
        format    = \heiti\setfontsize{12pt}[20pt],
        number    = \hnu@textcircled{subparagraph},
        aftername = \hspace{\ccwd},
        % indent    = 3\ccwd,
    },
}

% 书签
\newcounter{hnu@pdfbookmark}
\NewDocumentCommand\hnu@chapter{o m}{%
  \addtocounter{hnu@pdfbookmark}\@ne
  \IfValueTF{#1}{%
    \pdfbookmark[0]{#1}{hnuchapter.\thehnu@pdfbookmark}%
    \chaptermark{#1}%
  }{%
    \pdfbookmark[0]{#2}{hnuchapter.\thehnu@pdfbookmark}%
    \chaptermark{#2}%
  }%
  \chapter*{#2}
}

% 封面
\renewcommand\maketitle{%
    \newgeometry{
        top=2.5cm, bottom=2.5cm,
        left=3cm, right=3cm,
        headheight=0cm, headsep=0cm,
        footskip=1cm}
    \pagenumbering{gobble}
    \pdfbookmark[0]{封面}{titlepage}
    \make@cntitle
    \pdfbookmark[0]{Title page}{entitlepage}
    \make@entitle
    \restoregeometry
    \pdfbookmark[0]{原创性声明}{statement}
    \make@statement
}

\newcommand\hnu@supervisorline{%
  \ifx\hnu@encosupervisor\@empty%
    Supervisor: \hnu@ensupervisor%
  \else%
    Supervisors: \hnu@ensupervisor, \hnu@encosupervisor%
  \fi}

\RequirePackage{tikz}
\newcommand\vpostext[2]{%
  \tikz[remember picture,overlay]%
      \node [yshift=-#1] at (current page.north) [below,align=flush center]%
          {\parbox{\textwidth}{\centering#2}};
}

\newcommand\linetext[3]{%
  \underline{\makebox[#1][#2]{#3}}
}

\newcommand\hnu@covertagname{作\hspace{0.9em}者\hspace{0.9em}姓\hspace{0.9em}名}
\newcommand\hnu@covertagsupervisor{指\hspace{0.9em}导\hspace{0.9em}教\hspace{0.9em}师}
\newcommand\hnu@covertagcollege{培\hspace{0.9em}养\hspace{0.9em}单\hspace{0.9em}位}
\newcommand\hnu@covertagmajor{学\hspace{0.9em}科\hspace{0.9em}专\hspace{0.9em}业}
\newcommand\hnu@covertagworkon{研\hspace{0.9em}究\hspace{0.9em}方\hspace{0.9em}向}
\newcommand\hnu@covertagsubmit{论\hspace{0.5em}文\hspace{0.5em}提\hspace{0.5em}交\hspace{0.5em}日\hspace{0.5em}期}
\newcommand\hnu@covertagdefense{论\hspace{0.5em}文\hspace{0.5em}答\hspace{0.5em}辩\hspace{0.5em}日\hspace{0.5em}期}
\newcommand\hnu@covertagchair{答辩委员会主席}

\newcommand\hnu@checkedbox{%
  （√）}


% 中文封面
\RequirePackage{tabularx}
\newcommand\make@cntitle{%
  \ifhnublind
    \begin{titlepage}%
        \thispagestyle{empty}%
        \vpostext{7.60cm}{{\heiti\setfontsize{22pt}[28pt]\hnu@thesisname}}%
        \vpostext{11.30cm}{{\heiti\setfontsize{26pt}[38pt]\parbox{11.7cm}{\centering\hnu@title}}}%
        \vpostext{19.70cm}{{\setfontsize{12pt}[23pt]%
        \parbox{\textwidth}{\hspace*{4.55cm}%
        \begin{tabular}{@{}>{\heiti}p{8.3em}@{\hspace{0.5em}}>{\songti}p{6.2cm}@{}}%
          学\hspace{1em}科\hspace{1em}专\hspace{1em}业 & \hnu@major
        \end{tabular}}}}%
        \clearpage
        \thispagestyle{empty}%
        \vspace*{4.05cm}%
        \begin{center}
          {\songti\setfontsize{18pt}[24pt]\parbox{12cm}{\centering\hnu@thesisname}\par}%
          \vspace{2.90cm}%
          {\heiti\setfontsize{22pt}[34pt]\parbox{12cm}{\centering\hnu@title}\par}%
          \vspace{4.10cm}%
          {\songti\setfontsize{12pt}[24pt]\parbox{12cm}{%
          \def\hnu@innerline##1##2{%
            \hnu@underline[12cm]{\heiti\makebox[8.0em][l]{##1}\songti##2}%
          }%
          \begin{tabular}{@{}l@{}}%
            \hnu@innerline{学\hspace{1em}科\hspace{1em}专\hspace{1em}业：}{\zhspace[3]\hnu@major}
          \end{tabular}}\par}%
        \end{center}
    \end{titlepage}%
  \else
    \begin{titlepage}%
        \thispagestyle{empty}%
        \vpostext{5.22cm}{\includegraphics[width=8.6cm]{figures/hnu-logo.jpg}}%
        \vpostext{9.85cm}{{\heiti\setfontsize{22pt}[28pt]\hnu@thesisname}}%
        \vpostext{13.64cm}{{\heiti\setfontsize{26pt}[38pt]\parbox{11.7cm}{\centering\hnu@title}}}%
        \vpostext{19.86cm}{{\setfontsize{12pt}[23pt]%
        \parbox{\textwidth}{\hspace*{3.84cm}%
        \begin{tabular}{@{}>{\heiti}p{9.1em}@{\hspace{0.3em}}>{\songti}p{6.8cm}@{}}%
          作\hspace{1em}者\hspace{1em}姓\hspace{1em}名 & \hnu@author \\
          指\hspace{1em}导\hspace{1em}教\hspace{1em}师 & \hnu@supervisor \\
          \ifx\hnu@cosupervisor\@empty\else
            & \hnu@cosupervisor \\
          \fi
          培\hspace{1em}养\hspace{1em}单\hspace{1em}位 & \hnu@college \\
          学\hspace{1em}科\hspace{1em}专\hspace{1em}业 & \hnu@major \\
          研\hspace{1em}究\hspace{1em}方\hspace{1em}向 & \hnu@workon
        \end{tabular}}}}%
        \clearpage
        \thispagestyle{empty}%
        {\heiti\setfontsize{12pt}[23pt]%
          \def\hnu@toplabel##1{%
            \makebox[0pt][l]{\hspace{1.5em}##1}%
            \hspace{6.4em}%
          }%
          \hnu@toplabel{学校代码}\hnu@underline[7em]{\zhspace[2]\hnu@hnucode}\par
          \hnu@toplabel{学\hspace{2em}号}\hnu@underline[7em]{\zhspace[1]\hnu@authorid}\par
          \hnu@toplabel{密\hspace{2em}级}%
          \ifdefempty{\hnu@secrettext}{%
            \hnu@underline[7em]{}%
          }{%
            \hnu@underline[7em]{\zhspace[2]\hnu@secrettext}%
          }\par}%

        \vspace*{2.11cm}%
        \begin{center}
          {\songti\setfontsize{18pt}[24pt]\parbox{12cm}{\raggedright\hnu@hnuname\hnu@thesisname}\par}%
          \vspace{2.90cm}%
          {\heiti\setfontsize{22pt}[34pt]\parbox{12cm}{\raggedright\hnu@title}\par}%
          \vspace{3.35cm}%
          {\songti\setfontsize{12pt}[24pt]\parbox{12cm}{%
          \def\hnu@innerline##1##2{%
            \hnu@underline[12cm]{\heiti\makebox[8.0em][l]{##1}\songti##2}%
          }%
          \begin{tabular}{@{}l@{}}%
            \hnu@innerline{作\hspace{1em}者\hspace{1em}姓\hspace{1em}名：}{\zhspace[3]\hnu@author} \\
            \hnu@innerline{指\hspace{1em}导\hspace{1em}教\hspace{1em}师：}{\zhspace[3]\hnu@supervisor} \\
            \hnu@innerline{培\hspace{1em}养\hspace{1em}单\hspace{1em}位：}{\zhspace[3]\hnu@college} \\
            \hnu@innerline{学\hspace{1em}科\hspace{1em}专\hspace{1em}业：}{\zhspace[3]\hnu@major} \\
            \hnu@innerline{研\hspace{1em}究\hspace{1em}方\hspace{1em}向：}{\zhspace[3]\hnu@workon} \\
            \hnu@innerline{论\hspace{0.2em}文\hspace{0.2em}提\hspace{0.2em}交\hspace{0.2em}日\hspace{0.2em}期：}{\zhspace[3]\hnu@submitdate} \\
            \hnu@innerline{论\hspace{0.2em}文\hspace{0.2em}答\hspace{0.2em}辩\hspace{0.2em}日\hspace{0.2em}期：}{\zhspace[3]\hnu@defensedate} \\
            \hnu@innerline{答辩委员会主席：}{\zhspace[3]\hnu@chair}
          \end{tabular}}\par}%
        \end{center}
    \end{titlepage}
  \fi
}
\newcommand\make@entitle{%
    \begin{titlepage}%
        \vpostext{3.9cm}{\setfontsize{15pt}\parbox{14cm}{\centering\hnu@entitle}}%
        \ifhnublind\else
          \vpostext{6.5cm}{\setfontsize{12.5pt}by}%
          \vpostext{7.5cm}{\setfontsize{12.5pt}\hnu@enauthor}%
          \vpostext{8.5cm}{\setfontsize{12.5pt}\hnu@enbachelor}%
        \fi
        \if@hnu@doctor
        \vpostext{10cm}{\setfontsize{12.5pt}A dissertation submitted in partial fulfillment of the}%
        \else
        \vpostext{10cm}{\setfontsize{12.5pt}A thesis submitted in partial fulfillment of the}%
        \fi
        \vpostext{11cm}{\setfontsize{12.5pt}requirements for the degree of}%
        \if@hnu@doctor
        \vpostext{12cm}{\setfontsize{12.5pt}\hnu@endoctor}%
        \else
        \vpostext{12cm}{\setfontsize{12.5pt}\hnu@enmaster}%
        \fi
        \vpostext{13cm}{\setfontsize{12.5pt}in}%
        \vpostext{14cm}{\setfontsize{12.5pt}\hnu@enmajor}%
        \ifhnublind\else
          \vpostext{15cm}{\setfontsize{12.5pt}in the}%
          \vpostext{16cm}{\setfontsize{12.5pt}Graduate School}%
          \vpostext{17cm}{\setfontsize{12.5pt}of}%
          \vpostext{18 cm}{\setfontsize{12.5pt}\hnu@enhnuname}%
          \vpostext{21cm}{\setfontsize{12.5pt}Supervisor}%
          \vpostext{22cm}{\setfontsize{12.5pt}\hnu@ensupervisor}%
        \fi
        \vpostext{23cm}{\setfontsize{12.5pt}\hnu@endate}%
    \end{titlepage}
}

% 声明
\newcommand{\hnu@declaretext} {
本人郑重声明：所呈交的论文是本人在导师的指导下独立进行研究所取得的研究成果。除了文中特别加以标注引用的内容外，本论文不包含任何其他个人或集体已经发表或撰写的成果作品。对本文的研究做出重要贡献的个人和集体，均已在文中以明确方式标明。本人完全意识到本声明的法律后果由本人承担。
}

\newcommand{\hnu@authorization}{
本学位论文作者完全了解学校有关保留、使用学位论文的规定，同意学校保留并向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。本人授权湖南大学可以将本学位论文的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制手段保存和汇编本学位论文。

涉密学位论文在解密后适用本授权书。
}
\newcommand{\hnu@authorizationblind}{
本学位论文作者完全了解学校有关保留、使用学位论文的规定，同意学校保留并向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。本人授权学校可以将本学位论文的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制手段保存和汇编本学位论文。

涉密学位论文在解密后适用本授权书。
}
\newcommand\make@statement{
    \newgeometry{
      top=2.5cm, bottom=2.5cm,
      left=3cm, right=3cm,
      headheight=0cm, headsep=0cm,
      footskip=1cm}
    \thispagestyle{empty}
    {\songti\setfontsize{12pt}[20pt]
    \begin{center}
      \ifhnublind\else
        {\heiti\setfontsize{18pt}[24pt]\hnu@hnuname\par}
        \vspace{0.15cm}
      \fi
      {\heiti\setfontsize{18pt}[24pt]学位论文原创性声明\par}
    \end{center}
    \vskip 0.55cm

    \hnu@declaretext\par

    \vskip 0.95cm
    作者签名：\qquad\qquad\qquad\qquad\qquad\quad 日期：\qquad\quad 年\qquad 月\qquad 日
    \vskip 3.0cm

    \begin{center}
      {\heiti\setfontsize{18pt}[24pt]学位论文版权使用授权书\par}
    \end{center}
    \vskip 0.55cm

    \ifhnublind
      \hnu@authorizationblind\par
    \else
      \hnu@authorization\par
    \fi
    \vskip 0.95cm

    作者签名：\qquad\qquad\qquad\qquad\qquad\quad 日期：\qquad\quad 年\qquad 月\qquad 日
    
    导师签名：\qquad\qquad\qquad\qquad\qquad\quad 日期：\qquad\quad 年\qquad 月\qquad 日
    }
    \restoregeometry
}

% 摘要、关键字
\newenvironment{abstract}{%
    \hnu@chapter{\hnu@abstractname}%
    \addcontentsline{toc}{chapter}{\hnu@abstractname}
    \pagenumbering{Roman}
    \setcounter{page}{1}
  }{}
\newenvironment{enabstract}{%
    \hnu@chapter[Abstract]{\hnu@enabstractname}
    \addcontentsline{toc}{chapter}{\hnu@enabstractname}
  }{}

\newenvironment{summary}{%
    \hnu@chapter{\hnu@summaryname}%
    \addcontentsline{toc}{chapter}{\hnu@summaryname}
}{}
\newenvironment{acknowledgements}{%
  \hnu@chapter{\hnu@acknowledgementsname}%
  \addcontentsline{toc}{chapter}{\hnu@acknowledgementsname}
}{}
\newenvironment{publications}{%
  \hnu@chapter{攻读学位期间的学术成果}%
  \addcontentsline{toc}{chapter}{攻读学位期间的学术成果}
}{}
\newenvironment{defensecommittee}{%
  \clearpage
  \thispagestyle{hnu@headings}%
  \pdfbookmark[0]{答辩委员会名单}{hnu.defensecommittee}%
  \addcontentsline{toc}{chapter}{答辩委员会名单}%
  \vspace*{-1.0cm}%
  \begin{center}
    {\heiti\setfontsize{18pt}[20pt]答辩委员会名单\par}%
  \end{center}
    \vspace*{0.36cm}%
  }{}

\newcommand\keywords[1]{%
  \par\phantom{empty}\par\noindent\hangindent=4\ccwd\relax%
  {\heiti\setfontsize{12bp}[20bp]关键词：}{\songti\setfontsize{12bp}[20bp]#1}}
\newcommand\enkeywords[1]{%
  \par\phantom{empty}\par\noindent\hangindent=5.3em\relax%
  {\rmfamily\bfseries\setfontsize{12bp}[20bp]Key Words: }{\rmfamily\setfontsize{12bp}[20bp]#1}}

% 目录
\renewcommand\tableofcontents{%
    \setcounter{tocdepth}{2}
    % \addcontentsline{toc}{chapter}{\hnu@tocname}
    \hnu@chapter{\hnu@tocname}%
    \@starttoc{toc}
}

\RequirePackage{titletoc}
\newcommand\hnu@leaders{\titlerule*[0.5pc]{$\cdot$}}
  \titlecontents{chapter}[0bp]
    {\addvspace{6bp}\heiti\setfontsize{12pt}[20pt]}
    {\contentspush{\thecontentslabel\unskip\hskip\ccwd\relax}}
    {}{\hnu@leaders\setfontsize{12.5pt}[12.5pt]\contentspage}
  \titlecontents{section}
      [2\ccwd]
      {\songti\setfontsize{12pt}[20pt]}
      {\contentspush{\thecontentslabel\hskip\ccwd\relax}}
      {}{\hnu@leaders\setfontsize{12.5pt}[12.5pt]\contentspage}
  \titlecontents{subsection}
      [4\ccwd]
      {\songti\setfontsize{12pt}[20pt]}
      {\contentspush{\thecontentslabel\hskip\ccwd\relax}}
      {}{\hnu@leaders\setfontsize{12.5pt}[12.5pt]\contentspage}

  \titlecontents{figure}[0bp]
      {\setfontsize{12.5pt}}
      {\figureautorefname\hspace*{0.5em}\thecontentslabel\quad}
      {}{\hnu@leaders\contentspage}
  \titlecontents{table}[0bp]
      {\setfontsize{12.5pt}}
      {\tableautorefname\hspace*{0.5em}\thecontentslabel\quad}
      {}{\hnu@leaders\contentspage}
      % 为了让图目录另页起，重新定义 \cs{listoffigures}
\renewcommand\listoffigures{%
    \hnu@chapter{\listfigurename}%
    \addcontentsline{toc}{chapter}{\listfigurename}%
    \begingroup
    \def\addvspace##1{}%
    \@starttoc{lof}%
    \endgroup}
    % 表目录同样
\renewcommand\listoftables{%
    \hnu@chapter{\listtablename}%
    \addcontentsline{toc}{chapter}{\listtablename}%
    \begingroup
    \def\addvspace##1{}%
    \@starttoc{lot}%
    \endgroup}

\newenvironment{notation}{%
    \ctexset{chapter/format = \centering\rmfamily\setfontsize{12bp}}
    \hnu@chapter{\hnu@notationname}
    \addcontentsline{toc}{chapter}{\hnu@notationname}
    \thispagestyle{hnu@headings}
    \setfontsize{10.5bp}[16bp]
    \setlength{\itemsep}{0bp}}{}
\newdimen\bp@ \bp@=1bp

\renewcommand\normalsize{%
  \@setfontsize\normalsize{12\bp@}{20\bp@}%
  \abovedisplayskip 12\bp@ \@plus3\bp@ \@minus7\bp@
  \abovedisplayshortskip \z@ \@plus3\bp@
  \belowdisplayshortskip 6.5\bp@ \@plus3.5\bp@ \@minus3\bp@
  \belowdisplayskip \abovedisplayskip
  \let\@listi\@listI}
\normalsize
  \renewcommand\small{%
     \@setfontsize\small{10.5\bp@}{17.5\bp@}%
     \abovedisplayskip 10.5\bp@ \@plus3\bp@ \@minus6\bp@
     \abovedisplayshortskip \z@ \@plus3\bp@
     \belowdisplayshortskip 6.5\bp@ \@plus3.5\bp@ \@minus3\bp@
     \def\@listi{\leftmargin\leftmargini
                 \topsep 9\bp@ \@plus3\bp@ \@minus5\bp@
                 \parsep 4.5\bp@ \@plus2\bp@ \@minus\bp@
                 \itemsep \parsep}%
     \belowdisplayskip \abovedisplayskip
  }
  \renewcommand\footnotesize{%
     \@setfontsize\footnotesize{9\bp@}{12\bp@}
     \abovedisplayskip 9\bp@ \@plus2\bp@ \@minus5\bp@
     \abovedisplayshortskip \z@ \@plus3\bp@
     \belowdisplayshortskip 6\bp@ \@plus3\bp@ \@minus3\bp@
     \def\@listi{\leftmargin\leftmargini
                 \topsep 6\bp@ \@plus2\bp@ \@minus2\bp@
                 \parsep 3\bp@ \@plus2\bp@ \@minus\bp@
                 \itemsep \parsep}%
     \belowdisplayskip \abovedisplayskip
  }
  \renewcommand\scriptsize{\@setfontsize\scriptsize{7.5\bp@}{12.5\bp@}}
  \renewcommand\tiny{\@setfontsize\tiny{6.5\bp@}{10.83\bp@}}
  \renewcommand\large{\@setfontsize\large{15\bp@}{25\bp@}}
  \renewcommand\Large{\@setfontsize\Large{18\bp@}{30\bp@}}
  \renewcommand\LARGE{\@setfontsize\LARGE{22\bp@}{36.67\bp@}}
  \renewcommand\huge{\@setfontsize\huge{24\bp@}{40\bp@}}
  \renewcommand\Huge{\@setfontsize\Huge{26\bp@}{43.33\bp@}}

% 排版风格，标题，图表
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{\z@}
\RequirePackage{upgreek}
\renewcommand\pi{\uppi}
\RequirePackage{amssymb}
\renewcommand\le{\leqslant}
\renewcommand\leq{\leqslant}
\renewcommand\ge{\geqslant}
\renewcommand\geq{\geqslant}
\DeclareMathSizes{10.5bp}{10.5bp}{7.35bp}{5.25bp}
\renewcommand{\topfraction}{.85}
\renewcommand{\bottomfraction}{.65}
\renewcommand\textfraction{.15}
\renewcommand{\floatpagefraction}{.6}
\setlength{\heavyrulewidth}{1.5bp}
\setlength{\lightrulewidth}{0.75bp}
\setlength{\cmidrulewidth}{0.75bp}
\RequirePackage{caption}
\RequirePackage{calc}
\DeclareCaptionLabelSeparator{zhspace}{\hspace{\ccwd}}
\DeclareCaptionFont{hnucaption}{\heiti\small}
\captionsetup{
    format = plain,
    font = hnucaption,
    labelsep = zhspace,
    justification = centering,
    singlelinecheck = false,
}
\captionsetup[figure]{
    position = bottom,
    aboveskip = 6bp,
    belowskip = {12bp-\intextsep},
}
\captionsetup[table]{
    position = top,
    aboveskip = 6bp,
    belowskip = 6bp,
}
\newcommand\note[1]{%
    \captionsetup{position = bottom, font = small}
    \caption*{\hangindent=2\ccwd\relax\hnu@notesname\rmfamily#1}}
\renewcommand{\thefootnote}{\hnu@textcircled{footnote}}
\renewcommand\footnoterule{%
  \kern-3\p@
  \hrule\@width.25\textwidth
  \kern2.6\p@}
\renewcommand\@makefntext[1]{%
  \parindent 2\ccwd%
  \noindent
  \hb@xt@2\ccwd{\hss\@makefnmark}#1}
\RequirePackage[sort&compress]{natbib}
\newcommand\bibstyle@super{\bibpunct{[}{]}{,}{s}{,}{\textsuperscript{,}}}
\newcommand\bibstyle@numbers{\bibpunct{[}{]}{,}{n}{,}{,}}
\newcommand\bibstyle@authoryear{\bibpunct{(}{)}{;}{a}{,}{,}}
\def\tmp@numerical{numerical}
\def\tmp@authoryear{authoryear}
\newcommand\hnubibstyle[1]{%
  \def\tmp@gbt{#1}%
  \ifx\tmp@gbt\tmp@numerical%
    \bibliographystyle{gbt7714-numerical}%
  \fi%
}

\if@hnu@numerical
  \if@hnu@super
    \citestyle{super}
  \else
    \citestyle{numbers}
  \fi
  \bibliographystyle{gbt7714-numerical}%
\else
  \citestyle{authoryear}
  \bibliographystyle{gbt7714-author-year}%
\fi

% 引用
\patchcmd\NAT@citexnum{%
  \@ifnum{\NAT@ctype=\z@}{%
    \if*#2*\else\NAT@cmt#2\fi
  }{}%
  \NAT@mbox{\NAT@@close}%
}{%
  \NAT@mbox{\NAT@@close}%
  \@ifnum{\NAT@ctype=\z@}{%
    \if*#2*\else\textsuperscript{#2}\fi
  }{}%
}{}{}
\renewcommand\NAT@citesuper[3]{\ifNAT@swa
\if*#2*\else#2\NAT@spacechar\fi
\unskip\kern\p@\textsuperscript{\NAT@@open#1\NAT@@close\if*#3*\else#3\fi}%
   \else #1\fi\endgroup}
\renewcommand\NAT@citenum%
    [3]{\ifNAT@swa\NAT@@open\if*#2*\else#2\NAT@spacechar\fi
        #1\NAT@@close\if*#3*\else\textsuperscript{#3}\fi\else#1\fi\endgroup}
\patchcmd{\NAT@citex}{%
  \if*#2*\else\NAT@cmt#2\fi
  \if\relax\NAT@date\relax\else\NAT@@close\fi
}{%
  \if\relax\NAT@date\relax\else\NAT@@close\fi
  \if*#2*\else\textsuperscript{#2}\fi
}{}{}
\renewcommand\NAT@cite%
    [3]{\ifNAT@swa\NAT@@open\if*#2*\else#2\NAT@spacechar\fi
        #1\NAT@@close\if*#3*\else\textsuperscript{#3}\fi\else#1\fi\endgroup}
\renewcommand\bibfont{\setfontsize{10.5bp}[20bp]}
\setlength{\bibsep}{0bp}
\setlength{\bibhang}{2\ccwd}
\renewcommand\@biblabel[1]{[#1]\hfill}
\urlstyle{same}
\g@addto@macro\UrlBreaks{%
  \do\a\do\b\do\c\do\d\do\e\do\f\do\g\do\h\do\i\do\j%
  \do\k\do\l\do\m\do\n\do\o\do\p\do\q\do\r\do\s\do\t%
  \do\u\do\v\do\w\do\x\do\y\do\z%
  \do\A\do\B\do\C\do\D\do\E\do\F\do\G\do\H\do\I\do\J%
  \do\K\do\L\do\M\do\N\do\O\do\P\do\Q\do\R\do\S\do\T%
  \do\U\do\V\do\W\do\X\do\Y\do\Z%
  \do\1\do\2\do\3\do\4\do\5\do\6\do\7\do\8\do\9\do\0%
}
\renewcommand\bibsection{%
    \hnu@chapter{\bibname}%
    \addcontentsline{toc}{chapter}{\bibname}%
}

% 数学符号：
\RequirePackage{amsmath,amsthm}
\@addtoreset{equation}{chapter}
\renewcommand{\theequation}{\thechapter.\arabic{equation}}
\@addtoreset{figure}{chapter}
\renewcommand{\thefigure}{\thechapter.\arabic{figure}}
\@addtoreset{table}{chapter}
\renewcommand{\thetable}{\thechapter.\arabic{table}}
\makeatletter
\g@addto@macro\normalsize{%
  \setlength\abovedisplayskip{16pt}
  \setlength\belowdisplayskip{16pt}
  \setlength\abovedisplayshortskip{16pt}
  \setlength\belowdisplayshortskip{16pt}
}
% \newcommand\eu{\mathrm{e}}
% \newcommand\iu{\mathrm{i}}
%\newcommand*{\diff}{\mathop{}\!\mathrm{d}}
%\DeclareMathOperator*{\argmax}{arg\,max}
%\DeclareMathOperator*{\argmin}{arg\,min}
% 数学定理：
% 以下定义数学定理环境默认风格为 hnuplain。
\newtheoremstyle{hnuplain}%
    {}{}%
    {}{2\ccwd}%
    {\bfseries}{}%
    {\ccwd}{}
\theoremstyle{hnuplain}
% 定义新的定理

\newcommand\hnu@assertionname{断言}
\newcommand\hnu@axiomname{公理}
\newcommand\hnu@corollaryname{推论}
\newcommand\hnu@definitionname{定义}
\newcommand\hnu@examplename{例}
\newcommand\hnu@lemmaname{引理}
\newcommand\hnu@proofname{证明}
\newcommand\hnu@propositionname{命题}
\newcommand\hnu@remarkname{注}
\newcommand\hnu@theoremname{定理}
\newtheorem{theorem}                {\hnu@theoremname}     [chapter]
\newtheorem{assertion}  [theorem]   {\hnu@assertionname}
\newtheorem{axiom}      [theorem]   {\hnu@axiomname}
\newtheorem{corollary}  [theorem]   {\hnu@corollaryname}
\newtheorem{lemma}      [theorem]   {\hnu@lemmaname}
\newtheorem{proposition}[theorem]   {\hnu@propositionname}
\newtheorem{definition}             {\hnu@definitionname}  [chapter]
\newtheorem{example}                {\hnu@examplename}     [chapter]
\newtheorem*{remark}                {\hnu@remarkname}
% \pkg{amsthm} 单独定义了 proof 环境，这里重新定义以满足格式要求。
% 原本模仿 \pkg{amsthm} 写成 |\item[\hskip\labelsep\hskip2\ccwd #1\hskip\ccwd]|，
% 但是却会多出一些间隙。
\renewenvironment{proof}[1][\proofname]{\par
    \pushQED{\qed}%
    \normalfont \topsep6\p@\@plus6\p@\relax
    \trivlist
        \item\relax\hskip2\ccwd
        \textbf{#1}
        \hskip\ccwd\ignorespaces
    }{%
    \popQED\endtrivlist\@endpefalse
}
\renewcommand\proofname\hnu@proofname

% 算法和代码：
% 算法环境
\RequirePackage[algoruled, algochapter, lined, linesnumbered]{algorithm2e}
\renewcommand{\algorithmcfname}{算法}
\RequirePackage{listings}
\lstset{
    basicstyle=\small\ttfamily,
    xleftmargin=2pc,
    xrightmargin=2pc,
    frame=single,
    columns=flexible,
    numbers=left,
}
\newcommand{\rememberlines}{\xdef\rememberedlines{\number\value{AlgoLine}}}
\newcommand{\resumenumbering}{\setcounter{AlgoLine}{\rememberedlines}}

\RequirePackage[skins]{tcolorbox}
\newtcolorbox{talgorithm}[2][]{%
  blanker,float=tbp,grow to left by=#2,grow to right by=#2,
  before upper={\begin{algorithm}[H]},
  after upper={\end{algorithm}},
  #1
}
