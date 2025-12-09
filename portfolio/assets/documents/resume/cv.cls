\ProvidesClass{cv}
\LoadClass[12pt, a4paper]{article} % Font size and paper type

\usepackage[parfill]{parskip} % Remove paragraph indentation
\usepackage{array} % Required for boldface (\bf and \bfseries) tabular columns
\usepackage{ifthen} % Required for ifthenelse statements
\usepackage{makecell}
\pagestyle{empty} % Suppress page numbers
\usepackage{xcolor}
\definecolor{customblue}{RGB}{70, 120, 200} % Define custom blue color using RGB values

%--------------------------------------------------------
%	HEADINGS COMMANDS: Commands for printing name and address
%--------------------------------------------------------

\def \name#1{\def\@name{#1}} % Defines the \name command to set name
\def \@name {} % Sets \@name to empty by default
\def \addressSep {$\mid$} % Set default address separator to a line

% \printname is used to style the name as a page header
\def \printname {
  \begingroup
    \hfil{\namesize\bf\@name}\hfil
    \nameskip\break
  \endgroup
}

% \printaddress is used to style an address line (given as input)
\def \printaddress #1{
  \begingroup
    \def \\ {\addressSep\ }
    \centerline{#1}
  \endgroup
  \par
  \addressskip
}

% \address command can be used to set the first, second, and third address (last 2 optional)
\def \address #1{
  \@ifundefined{@addressone}
    {\def \@addressone {#1}}
    {\@ifundefined{@addresstwo}
      {\def \@addresstwo {#1}}
      {\@ifundefined{@addressthree}
        {\def \@addressthree {#1}}
      }
    }
}

%--------------------------------------------------------
%	PRINT THE HEADING LINES
%--------------------------------------------------------

\let\ori@document=\document
\renewcommand{\document}{
  \ori@document  % Begin document
  \printname % Print the name specified with \name
  \@ifundefined{@addressone}{}{ % Print the first address if specified
    \printaddress{\@addressone}}
  \@ifundefined{@addresstwo}{}{ % Print the second address if specified
    \printaddress{\@addresstwo}}
     \@ifundefined{@addressthree}{}{ % Print the third address if specified
    \printaddress{\@addressthree}}
}

%--------------------------------------------------------
%	SECTION FORMATTING
%--------------------------------------------------------

% Defines the rSection environment for the large sections within the CV
\newenvironment{rSection}[1]{ % 1 input argument - section name
  \skipbeforesection
  {\scshape\large#1} % Section title
  \skipbeforeline
  \hrule height 0.02cm % Horizontal line
  
  \small % Smaller font for bullet point content
  
  \begin{list}{}{ % List for each individual item in the section
    \setlength{\leftmargin}{0em} % Margin within the section
    \skipafterline % Minus space after the Horizontal line
  }
  \item[]
}{
  \end{list} 
}

%--------------------------------------------------------
%	WORK EXPERIENCE FORMATTING
%--------------------------------------------------------

\newenvironment{rSubsection}[6]{ % 6 input arguments - company name, year(s) employed, two job titles, and two locations

    \ifthenelse{\equal{#1}{} \AND \equal{#2}{}}{ % If both the first and second arguments are not specified, skip this block
        \vspace{0.5em} % Add vertical space when no company name (i.e., continuing under same company)
    }{
        \begin{list}{$\vcenter{\hbox{$\bullet$}}$}{\leftmargin=1em} % Bullet for the company name line
            \item % Bullet for the company name line
        {\bf #1} \hfill {\bf #2}% Bold company name and date on the right
        \end{list}
    }

    \ifthenelse{\equal{#3}{}}{}{ % If the third argument is specified, print the first job title and location line
        \begin{list}{$\vcenter{\hbox{$$}}$}{\leftmargin=1em}
            \item
        {\em #3} \hfill {\em #4}% Italic first job title and location
        \end{list}
    }

    \ifthenelse{\equal{#5}{}}{}{ % If the fifth argument is specified, print the second job title and location line
        \begin{list}{$\vcenter{\hbox{$$}}$}{\leftmargin=1em}
            \item
        {\em #5} \hfill {\em #6}% Italic second job title and location
        \end{list}
    } 

    \begin{list}{$\vcenter{\hbox{$\circ$}}$}{\leftmargin=3.4em\topsep=0pt\partopsep=0pt\parsep=0pt\itemsep=0pt} % Bullet for line items with a different style
        \item[\phantom{$\circ$}]\vspace{-\baselineskip} % Add invisible default item that takes no space
}{
    \end{list}
}

% The below commands define the whitespace after certain things in the document - they can be \smallskip, \medskip or \bigskip
\def\namesize{\Large} % Size of the name at the top of the document
\def\addressskip{} % The space between the two address (or phone/email) lines
\def\nameskip{\smallskip} % The space after name at the top

\def\skipbeforesection{\vspace{0em}} % The space above each main section
\def\skipbeforeline{\smallskip} % The space above the horizontal line
\def\skipafterline{\vspace{-0.5em}} % The space after the horizontal line 
