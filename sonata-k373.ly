%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G minor"
  opus   = "K.373"
  source = "https://ks15.imslp.org/files/imglnks/usimg/a/a2/IMSLP899044-PMLP533051-Scarlatti,_Giuseppe_Domenico_-_Keyboard_Sonata_in_G_minor,_L98_or_K373.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -2.5) (0 . -1.7) (-0.5 . -0.7) (-0.5 . 0.5))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 1) (0 . -0.50))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . -0.5) (0 . 0.3) (0 . 0.5) (0 . 0)) \etc
slurShapeF = \shape #'((0.5 . -1.5) (0 . 0.5) (0 . 0.5) (0 . 0)) \etc
slurShapeG = \shape #'((0 . 2) (2 . 0) (0 . 15) (0.5 . 5.5)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2) (0.3 . 2) (0 . 2) (0 . 2))
                      ) \etc

tieShapeA = \shape #'((0 . -0.3) (0 . -0.5) (1 . -0.5) (1 . -0.3)) \etc
tieShapeB = \shape #'((0 . -0.3) (0 . -0.5) (1 . -0.5) (1 . -0.3)) \etc
tieShapeC = \shape #'((0 . 0) (0 . 0.3) (0 . 0.3) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key g \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    bf''8( a g f  ef d c bf |
    a8 g fs e  d c bf a |
    g2) r |
    R1 |
    r4 g''8( fs  g d bf g |
    ef'8 c d ef  d bf c a |
    bf1~ |
    bf4 c d ef |
    
    \barNumberCheck 9
    d4) g,8-\slurShapeB ( fs  g a bf g |
    a8 bf c a  bf g a fs |
    g1~ |
    g4 fs g a |
    bf8 a bf c  d c d ef |
    f8 d g f)  ef-\slurShapeA (\prall d ef f |
    \osp #'(0 . -0.5) <d) d'>8( c' bf a  g f ef d |
    c8 bf a g  f ef d c |
    
    \barNumberCheck 17
    bf2) r |
    R1 |
    r4 bf''8-\slurShapeC ( a  bf d, e f |
    e8 f g af  bf g f e) |
    \appoggiatura { e8 } f2 r8 f( g af) |
    af8( g) g( f)  f( ef!) ef( d |
    ef4) c'8( b  c e, fs g |
    fs8 g a bf  c a g fs) |
    
    \barNumberCheck 25
    \appoggiatura { fs8 } g2 r8 g( a bf) |
    bf8( a) a( g)  g( f) f( e |
    f4) d'8( cs  d bf c a |
    bf8 g a f  g e f d |
    cs8) a'( gs g  fs f e d |
    cs8 a gs g  fs f e d |
    cs8-.) r r4 r2 |
    R1 |
    
    \barNumberCheck 33
    r4 d''8-\slurShapeD ( cs  d a f d |
    bf'8 g a e  f d e cs |
    d8) a'( gs g  fs f e d |
    cs8 a gs g fs f e d |
    cs8-.) r r4 r2 |
    R1 |
    r4 d''8( cs  d a f d |
    bf'8 g a e  f d e cs |
    
    \barNumberCheck 41
    d8) cs'-\slurShapeE ( d a  bf g a e |
    f8 cs d a) \afterGrace 15/16 e'2-\slurShapeF (\trill { d16 e } |
    d8 cs d a  bf g a e |
    f8 cs d a) \afterGrace 15/16 e'2-\slurShapeG _(\trill { d16 e } |
    \alternative {
      { 
        d8 ef! d c 
        << 
          { \staffDown bf8 a g fs) | }
          \new Voice { r2 | } 
        >> 
      }
      { \staffUp d'1-\tieShapeA \repeatTie | }
    }
  }
  \repeat volta 2 {
    d8( d') d,( e  fs g a bf) |
    bf8( c) c,( d  e fs g a) |
    
    \barNumberCheck 49
    a8( bf) bf,( c  d e fs g) |
    g8( a) a,( bf  c d e fs) |
    fs8( g) g,( a  bf c d e |
    fs1) |
    ef'!1-> |
    d1-> |
    c1->-\tieShapeC ~ |
    c8 d( bf c \stemDown d bf a g |
    
    \barNumberCheck 57
    ef'8 c d bf c a bf g |
    fs8 a d fs,  g c g' c, |
    fs8 a, d fs  g g, c g' |
    fs8 a, d fs  g g, c g' |
    fs8 a, d fs  g g, c g' |
    a8)^\aTempo d( cs c  b bf a g |
    fs8 d cs c  b bf a g |
    \stemNeutral fs8-.) r r4 r2 |
    
    \barNumberCheck 65
    R1 |
    r4 g'8( fs  g d bf g |
    ef' c d a  bf g a fs |
    g8) d''-\slurShapeI ( cs c  b bf a g |
    fs8 d cs c \stemDown b bf a g |
    \stemNeutral fs8-.) r r4 r2 |
    R1 |
    r4 g'8( fs  g d bf g |
    
    \barNumberCheck 73
    ef' c d a  bf g a fs |
    g8) fs'( g d  ef c d a |
    bf fs g d) \afterGrace 15/16 a'2(\trill { g16 a } |
    g8 fs g d  ef c d a |
    bf fs g d) \afterGrace 15/16 a'2(\trill { g16 a } |
    g1) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \volta 1 { \unfolded r8 }
    \once \override Parentheses.font-size = #6
    \volta 2 { \moveRightParen #0.5 \parenthesize <g, g'>8_\secondTimeOnly }
      r r4 r2 |
    R1 |
    \clef treble bf''8_( a g f!  ef! d c bf |
    \clef bass a8 g fs e  d c bf a |
    g2.) g'4-. |
    c,4( c' fs,-.) d-. |
    g4-. g'8( fs  g d bf g |
    ef'8 c d ef  d bf c a |
    
    \barNumberCheck 9
    bf2.) g4( |
    c, ef d c |
    bf4-.) g'8( fs  g a bf g |
    a8 bf c a  bf g a fs |
    g4) g'( f! ef |
    d4 bf c f, |
    bf,2 d |
    ef2 f) |
    
    \barNumberCheck 17
    \clef treble d''8( c bf a  g f ef d |
    \clef bass c8 bf a g  f ef d c |
    bf2.) \clef treble <bf' bf'>4 |
    <c bf'>4 q q q |
    <c f af>4 q q q |
    <b f' g>4 q q q |
    <c g' c>4 <c c'> q q |
    <d c'>4 q q q |
    
    \barNumberCheck 25
    <d g bf>4 q q q |
    <cs g' a>4 q q q |
    <d a'>4 q q q |
    <g, d' g>4 q q q |
    <a a'>2 r |
    R1 |
    r8 \clef bass \osp #'(0 . -1) a( gs g  fs f e d |
    cs8 d c bf  a g f e |
    
    \barNumberCheck 33
    d2.) f'4( |
    \addStaccato { g4) g, a' a, } |
    d2 r |
    R1 |
    r8 a'( gs g  fs f e d |
    cs8 d c bf  a g f e |
    d2.) f'4( |
    \addStaccato { g4) g, a' a, } |
    
    \barNumberCheck 41
    \osp #'(-0.5 . 0) d4( f g-.) cs,-. |
    d4-. f-. g( a |
    \addStaccato { d,4) f g cs, } |
    d4-. f,-. g( a |
    \alternative {
      { d,2) s | }
      { d1-\tieShapeB \repeatTie | }
    }
  }
  \repeat volta 2 {
    d1 |
    << { c''4-. r r2 } \\ { d,1 } >> |
    
    \barNumberCheck 49
    << { bf'4-. r r2 } \\ { d,1 } >> |
    << { a'4-. r r2 } \\ { d,1 } >> |
    << { g4-. r r2 } \\ { d1 } >> |
    r8 d'( d, e  fs g a bf) |
    bf8( c) c,( d  e fs g a) |
    a8( bf) bf,( c  d e fs g) |
    g8( a) a,( bf  c d ef fs |
    g2.) g,4-. |
    
    \barNumberCheck 57
    c2( ef |
    d2) <ef c'>_( |
    \addStaccato {
      d4) d' ef, c' |
      d,4 d' ef, c' |
      d,4 d' ef, c' |
    }
    d,2 r |
    R1 |
    r8 d'-\slurShapeH ( cs c  b bf a g |
    
    \barNumberCheck 65
    fs8 g f ef  d c bf a |
    g2.) bf'4( |
    \addStaccato { c4) c, d' d, } |
    g2 r |
    R1 |
    r8 \osp #'(0 . -0.5) d'( cs c  b bf a g |
    fs g f ef  d c bf a |
    g2.) bf'4( |
    
    \barNumberCheck 73
    \addStaccato { 
      c4) c, d' d, |
      g,4 bf' c fs, |
    } 
    g4-. bf,-. c( d |
    \addStaccato { g,4) bf c fs, } |
    g4-. bf-. c( d |
    g,1) |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2\f s\dim |
    s2.. s8-\tag midi \p |
    s2\f s\dim
    s1 |
    s1\p |
    s1 |
    s4\f s2.-\tweak Y-offset #1 \p |
    s1 |
    
    \barNumberCheck 9
    s1 |
    s1\cresc |
    s4\mf s2.\p |
    s1 |
    s1-\tweak Y-offset #0.5 \cresc |
    s1 |
    s1\f |
    s2.. s8-\tag midi \p |
    
    \barNumberCheck 17
    s1\f |
    s1\dim |
    s4 s2.\p |
    s1 |
    s2 s8 s4\< s8\! |
    s4.\> s8\! s2 |
    s1*2 |
    
    \barNumberCheck 25
    s2 s8 s4\< s8\! |
    s4.\> s8\! s2 |
    s4 s2.\cresc |
    s1 |
    s8\f s-\tag layout \sf -\tag midi \fff s2.-\tag midi \f |
    s1*3 |
    
    \barNumberCheck 33
    s1*2 |
    s8 s2..\p |
    s1\cresc |
    s1*2 |
    s1\f |
    s1 |
    
    \barNumberCheck 41
    s1*4 |
    \alternative {
      { s1 | }
      { s1 | }
    }
  }
  \repeat volta 2 {
    s1-\tweak Y-offset #-2.5 \f |
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f |
    
    \barNumberCheck 49
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f |
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f | 
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f |
    s1 |
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f |
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f |
    s8-\tag layout \sf -\tag midi \fff s2..-\tag midi \f |
    s1 |
    
    \barNumberCheck 57
    s2..\> s8\! |
    s2\mf s\cresc |
    s1*2 |
    s2\f s^\pocoRit |
    s8 s-\tag layout \sf -\tag midi \fff s2.-\tag midi \f |
    s1*2 |
    
    \barNumberCheck 65
    s1*3 |
    s8 s2..\p |
    s1\cresc |
    s1*2 |
    s1\f |
    
    \barNumberCheck 73
    s1*6 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Presto" 2 = 144
    s1*40 |
    
    \barNumberCheck 41
    s1*4 |
    \set Score.tempoHideNote = ##t
    \alternative {
      { s4 \tempo 2 = 132 s \tempo 2 = 120 s \tempo 2 = 112 s | }
      { \tempo 2 = 112 s1 | }
    }
  }
  \repeat volta 2 {
    \tempo 2 = 144
    s1*2 |
    
    \barNumberCheck 49
    s1*8 |
    
    \barNumberCheck 57
    s1*4 |
    s4 \tempo 2 = 132 s \tempo 2 = 120 s \tempo 2 = 112 s |
    \tempo 2 = 144
    s1*3 |
    
    \barNumberCheck 65
    s1*8 |
    
    \barNumberCheck 73
    s1*4 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 132 s \tempo 2 = 120 s \tempo 2 = 112 s |
          \tempo 2 = 112 s1 |
        }
        {
          s4 \tempo 2 = 120 s \tempo 2 = 104 s \tempo 2 = 88 s |
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*4 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  \grace { s8 } s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*6 \break
  s1*6 \break
  s1*5 \pageBreak
  
  % page 3
  s1*5 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
