%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in F major"
  opus   = "K.378"
  source = "https://ks15.imslp.org/files/imglnks/usimg/8/8f/IMSLP914445-PMLP534216-E4489_19-21-Scarlatti_-_Keyboard_Sonatas,_L.272-285.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -2.5) (0 . -2.5) (0 . -2.5) (0 . -2.5))
                      ) \etc
slurShapeC = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.3)) \etc
slurShapeE = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . -0.3)) \etc
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . -0.3)) \etc
slurShapeG = \shape #'(
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (1 . 1) (0 . -1))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 1) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . 0.5)) \etc
slurShapeJ = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeL = \shape #'((0 . 0.3) (0 . 0.3) (0 . 0) (0 . 0)) \etc
slurShapeM = \shape #'((0 . 2) (0 . 0) (0 . 0.5) (-0.5 . -1)) \etc
slurShapeN = \shape #'(
                        ((0 . 1) (0 . -1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . -1.5))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0.5) (0 . 1.75) (0 . 2.3))
                      ) \etc

movePrallA = \offset Y-offset #0.3 \etc 

%
% Music
%

global = {
  \time 2/2
  \key f \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r4 a''8( f  c4-.) a'-. |
    c,4-. a'-. \grace { c,16( } bf2)(\trill |
    a4-.) f'8( c  a4-.) f'-. |
    a,4-. f'-. \grace { a,16( } g2)(\trill |
    f4-.) r r2 |
    r4 c'2( d8 e |
    f2) r |
    r4 c4-. \grace { c16( } bf2)(\trill |
    
    \barNumberCheck 9
    a4-.) a'2-> f4->~ |
    f4 d2( c8 bf |
    a4-.) f'2-> c4->~ |
    c4 bf2( a8 g |
    f4-.) f'8-\slurShapeA ( c \stemDown d a bf g |
    \stemNeutral a4-.) c8( g  a f g e |
    f4-.) f'8( c \stemDown d a bf g |
    \stemNeutral a4-.) c8( g  a f g e |
    
    \barNumberCheck 17
    f8) c'( bf g  a f e g |
    f8 a e g  f a e g |
    f1)-\tag layout \prallprall -\tag midi \prall \fermata
    \bar "||"
    r4 c'2-\slurShapeC ( bf8 g |
    af4) f'2( e8 g |
    c,4-.) c'2( bf8 g |
    af4-.) f2( e8 g |
    c,4-.) c'2( bf8 g |
    
    \barNumberCheck 25
    af4-.) f2( ef8 g |
    d4-.) af'8( d,~  d b d f |
    d4-.) af'8( d,~  d b d f |
    d8 af' g f  ef d c b |
    c4-.) f4(~  f8 ef d b |
    c4-.) f4(~  f8 ef d b |
    c4-.) c'2( b8 g |
    af4-.) d,2( ef8 g |
    
    \barNumberCheck 33
    ef4-.) c'2( b8 g |
    af4-.) d,2( ef8 f |
    ef4-.)\prall d8( ef f4 g |
    af4) g8( f  ef d c b |
    c4-.) c'2( b8 g |
    af4-.) d,2( ef8 f |
    ef4-.) c'2( b8 g |
    af4-.) d,2( ef8 f |
    
    \barNumberCheck 41
    ef4-.)\prall d8( ef f4 g |
    af4) g8( f  ef d c b |
    c2.-\tag layout \prallprall -\tag midi \prall d8 e! |
    c2.-\tag layout \prallprall -\tag midi \prall d8 e |
    c2.-\tag layout \prallprall -\tag midi \prall d8 e |
    d8) d( e f  e d c b |
    c2.-\tag layout \prallprall -\tag midi \prall d8 e |
    a,2.-\tag layout \prallprall -\tag midi \prall b8 c |
    
    \barNumberCheck 49
    e,2.-\tag layout \prallprall -\tag midi \prall f8 g |
    d8) d-\slurShapeI ( e f  e d c b |
    c1-\tag layout \prallprall -\tag midi \prall )\fermata |
  }
  \repeat volta 2 {
    r4 g''8( e  c4-.) g'-. |
    c,4-. g'-. \grace { c,16( } bf2)(\trill |
    a4) e'8( cs  a4-.) e'-. |
    a,4-. e'-. \grace { a,16( } g2)-\slurShapeJ (\trill |
    f2) r |
    
    \barNumberCheck 57
    r4 d'-. \grace { c16( } bf2)-\slurShapeK (\trill |
    a2) r |
    r4 a'-. \grace { a16( } g2)(\trill |
    f4-.) a8( f  d4-.) a-. |
    bf4-. e2( f8 g |
    f4) a8( f  d4-.) a-. |
    bf4-. e2( f8 g |
    fs4 g8 a  d,4) c'->-\slurShapeL (~ |
    
    \barNumberCheck 65
    c4 bf8 a  g4) f-. |
    e4( f8 g  c,4) bf'->(~ |
    bf4 a8 g  f4) e-. |
    d4( c bf a |
    g4-.) g'8( d  e c d b |
    c4-.) c'8( g  a e f d |
    e4-.) g8( d  e c d b |
    c4-.) c'8( g  a e f d |
    
    \barNumberCheck 73
    e8 c f d  e c d b |
    e8 c f d  e c d b) |
    c1-\tag layout \prallprall -\tag midi \prall \fermata |
    \bar "||"
    r4 c'2( bf8 g |
    af4-.) f2( e8 g |
    c,4-.) c'2( bf8 g |
    af4-.) f2( e8 g |
    << 
      { 
        \voiceFour df1) |
        
        \barNumberCheck 81
        c2( f)^~ |
      } 
      \new Voice { 
        \voiceOne c'2\rest bf2-\slurShapeM (~ |
        
        \barNumberCheck 81
        bf4 af8 g \hideNoteHead f2)
      } 
    >>
    \oneVoice f8 df'( c bf  af g f e |
    f4-.) c'2( bf8 g |
    af4-.) f2( e8 g |
    c,4-.) c'2( bf8 g |
    af4-.) f2( e8 g |
    << 
      { 
        \voiceFour df1) |
        c2( f)^~ |
      } 
      \new Voice { 
        \voiceOne c'2\rest bf2-\slurShapeO (~ |
        bf4 af8 g \hideNoteHead f2)
      } 
    >>
    
    \barNumberCheck 89
    \oneVoice f8 df'( c bf  af g f e |
    f2.-\tag layout \prallprall -\tag midi \prall g8 a! |
    f2.-\tag layout \prallprall -\tag midi \prall g8 a |
    f2.-\tag layout \prallprall -\tag midi \prall g8 a |
    g8) g( a bf  a g f e |
    f2.-\movePrallA -\tag layout \prallprall -\tag midi \prall g8 a |
    d,2.-\tag layout \prallprall -\tag midi \prall e8 f |
    a,2.-\insideSlur -\tag layout \prallprall -\tag midi \prall bf8 c |
    
    \barNumberCheck 97
    g8) g( a bf  a g f e |
    f1)-\tag layout \prallprall -\tag midi \prall |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    f,2. r4 |
    r4 f''( g e |
    f2) r |
    r4 a,( bf c |
    f,4) f'8( c  a4-.) f'-. |
    a,4-. f'( g bf, |
    a4-.) f'8( c  a4-.) f'-. |
    a,4-. \osp #'(0 . -0.5) f'( g, e' |
    
    \barNumberCheck 9
    f,4) f'-. f-. a,_( |
    << 
      { \voiceTwo bf2 c | } 
      \new Voice { \voiceThree r4 f2( e4) | } 
    >>
    \oneVoice f,4-.) f'-. f-. a,_( |
    << 
      { \voiceTwo bf2 c | } 
      \new Voice { \voiceThree r4 f2( e4) | } 
    >>
    \oneVoice f,2.) c4-\slurShapeB _( |
    f2.) c4_( |
    f2.) c4_( |
    f2.) c4_( |
    
    \barNumberCheck 17
    f4) c_( f c |
    f4-.) c-. f-. c-. |
    f,1\fermata |
    f''2-\slurShapeD ( e |
    f2 c |
    af'2)-\slurShapeE ( g |
    f2 c |
    af'2)-\slurShapeF ( g |
    
    \barNumberCheck 25
    f2 c |
    f2)-\slurShapeG ( g |
    f2 g |
    f2 g |
    af4 f g2 |
    af4 f g2 |
    af2 g) |
    \clef treble r4 c-\slurShapeH ( b g |
    
    \barNumberCheck 33
    c4 af g2) |
    r4 \osp #'(-1.5 . 0) c( b g |
    c4 bf! af g |
    f2 g |
    af2 g) |
    r4 \osp #'(-1.5 . 0) c( b g |
    c4 af g2) |
    r4 c( b g |
    
    \barNumberCheck 41
    c4 bf! af g |
    f4) \clef bass f,-\slurShapeP ( g g, |
    c4 d e! c |
    f4 g a! f |
    e4 c e c |
    f4 f, g2) |
    \makeOctaves #1 {
      c4 b a g |
      f4 e d g |
      
      \barNumberCheck 49
      c,4 d e c |
      f2 g |
      c,1\fermata |
    }
  }
  \repeat volta 2 {
    c''2 r |
    r2 <d g>_( |
    <cs g'>2) r |
    r2 <a e'> |
    r4 d8( a  f4-.) d'-. |
    
    \barNumberCheck 57
    f,4-. d'-. g,-. e'-. |
    f,4-. d'8( a  f4-.) d'-. |
    f,4-. d'-. e,-. cs'-. |
    d,2 r |
    r4 g'( cs, a |
    d2) r |
    r4 g( cs, a |
    d4 e fs d |
    
    \barNumberCheck 65
    g4 f! e d |
    c4 d e c |
    f4 e d c |
    bf4 a g f |
    c2.) g'4( |
    c2.) \osp #'(0 . 2) g4( |
    c,2.) g'4( |
    c2.) g4( |
    
    \barNumberCheck 73
    \addStaccato {
      c4) g c g |
      c4 g c g |
    }
    c,,1\fermata |
    \clef treble c''2( e |
    f2 g |
    af4 f e c |
    f2 g~ |
    g4 bf g f |
    
    \barNumberCheck 81
    e4 c df) \clef bass af-. |
    bf2( c |
    f,4) \clef treble f'-\slurShapeN ( e c |
    f2 g |
    af4 f e c |
    f2 g~ |
    g4 bf g f |
    e4 c df) \clef bass af-. |
    
    \barNumberCheck 89
    bf2( c |
    f,4 g a! f |
    bf4 c d bf |
    a4 g a f |
    bf4) bf,-. c2 |
    \makeOctaves #1 {
      f4 e d c |
      bf4 a g c |
      f,4 e d c |
      
      \barNumberCheck 97
      bf2 c |
    }
    f1 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\f |
    s1 |
    s4 s2.\p |
    s1 |
    s4 s2.-\tweak Y-offset #1 \f |
    s1 |
    s4 s2.\p |
    s1 |
    
    \barNumberCheck 9
    s4 s2.\f |
    s1 |
    s4 s2.\p |
    s1 |
    s4 s2.-\tweak Y-offset #-2 \f |
    s1 |
    s4 s2.\p |
    s1 |
    
    \barNumberCheck 17
    s1\cresc |
    s1 |
    s1\f |
    s1-\tweak Y-offset #-1 \p |
    s4 s2.\mf |
    s4 s2.\f |
    s1*2 |
    
    \barNumberCheck 25
    s1*7 |
    s4 s2.-\tweak Y-offset #-5 \p |
    
    \barNumberCheck 33
    s4 s2.\f |
    s4 s2.\p |
    s4 s2\< s4\! |
    s1\f |
    s1 |
    s4 s2.\p |
    s4 s2.\f |
    s4 s2.\p |
    
    \barNumberCheck 41
    s4 s2\< s4\! |
    s1\f |
    s4 s2.\p |
    s1 |
    s1\cresc |
    s1 |
    s1\f |
    s1 |
    
    \barNumberCheck 49
    s1*3 |
  }
  \repeat volta 2 {
    s1\p |
    s2 s-\tweak Y-offset #0.5 \f |
    s4 s2.\p |
    s2 s\f |
    s4 s2.\p |
    
    \barNumberCheck 57
    s2 s\f |
    s4 s2.\p |
    s2 s\f |
    s4 s2.\p |
    s4 s2.-\tweak Y-offset #0 \f |
    s4 s2.\p |
    s4 s2.-\tweak Y-offset #0 \f |
    s1 |
    
    \barNumberCheck 65
    s1*3 |
    s2.\> s4\! |
    s4\p s2.\cresc |
    s1*2 |
    s1\f |
    
    \barNumberCheck 73
    s1*3 |
    s1\mf |
    s1*4 |
    
    \barNumberCheck 81
    s1*2 |
    s4 s2.-\tweak Y-offset #0 \p |
    s1*5 |
    
    \barNumberCheck 89
    s1 |
    s1\cresc |
    s1*3 |
    s1\f |
    s1*2 |
    
    \barNumberCheck 97
    s1*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 120
    s1*16 |
    
    \barNumberCheck 17
    s1*2 |
    \set Score.tempoHideNote = ##t
    \tempo 2 = 80 s1 |
    \tempo 2 = 120
    s1*5 |
    
    \barNumberCheck 25
    s1*24 |
    
    \barNumberCheck 49
    s1 |
    s4 \tempo 2 = 112 s \tempo 2 = 104 s \tempo 2 = 96 s |
    \tempo 2 = 80 s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 120
    s1*5 |
    
    \barNumberCheck 57
    s1*16 |
    
    \barNumberCheck 73
    s1*2 |
    \tempo 2 = 80 s1 |
    \tempo 2 = 120
    s1*5 |
    
    \barNumberCheck 81
    s1*16 |
    
    \barNumberCheck 97
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 112 s \tempo 2 = 104 s \tempo 2 = 96 s |
          \tempo 2 = 80 s1 |
        }
        {
          s4 \tempo 2 = 108 s \tempo 2 = 96 s \tempo 2 = 84 s |
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*6 \break
  s1*7 \break
  s1*6 \break
  s1*7 \break
  s1*6 \pageBreak
  
  % page 2
  s1*7 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*6 \pageBreak
  
  % page 3
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*5 \break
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
