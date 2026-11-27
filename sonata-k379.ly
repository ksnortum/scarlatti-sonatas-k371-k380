%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title  = "Sonata in F major"
  opus   = "K.379"
  source = "https://ks15.imslp.org/files/imglnks/usimg/8/8d/IMSLP915047-PMLP534556-E4445_29-31-Scarlatti_-_Keyboard_Sonatas,_L.064-084.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.3))
                        ((0 . 0.2) (0 . 0.5) (0 . 1.5) (0 . -1))
                      ) \etc
slurShapeC = \shape #'((0 . 0) (0 . -1) (0 . 0) (0 . -0.5)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 1) (0 . -2) (0 . 0)) \etc
slurShapeE = \shape #'((0.15 . 0) (0 . 0) (0 . 0) (-0.2 . -0.3)) \etc
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0.5) (0 . -1))
                      ) \etc
slurShapeH = \shape #'((0 . 1) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeI = \shape #'((0.5 . 0) (0 . -0.5) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key f \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    f''16(\prall e32 f g4) |
    a8( c) e,-. |
    f8( a) d,-. |
    e8( g) a,-. |
    bf8( d) g,8-. |
    a8-. f'4 |
    d16( c32 bf <f a>8-.) <e g>-. |
    \grace { g16( } f4.)\prall |
    
    \barNumberCheck 9
    \acciaccatura { g'8 } f16( e32 d c8-.) b(~ |
    b4 c8) |
    \acciaccatura { g'8 } f16( e32 d c8-.) b(~ |
    b4 c8) |
    \acciaccatura { e8 } d16( c32 bf! a8-.) g_(~ |
    g4 a8) |
    \acciaccatura { e'8 } d16( c32 bf a8-.) g_(_~ |
    g4 a8) |
    
    \barNumberCheck 17
    a16( b32 cs d8-.) e-. |
    f8( g) a-. |
    e8-. \afterGrace 15/16 d4\trill { cs32 d } |
    \grace { d16*1/2( } e4.)-\tag layout \prallprall -\tag midi \prall |
    a,16( b32 cs d8-.) e-. |
    gs8( a) a,-. |
    a8-. \grace { b16( } \afterGrace 15/16 b4)-\slurShapeA (\trill { a32 b } |
    a4.) |
    
    \barNumberCheck 25
    a16( b32 cs d8-.) e-. |
    gs8( a) a,-. |
    g16( a32 b c8-.) d-. |
    fs8( g) g,-. |
    a16( b32 c d8-.) g-\slurShapeB (~ |
    g8 f-\tag layout \prallprall -\tag midi \prall e~ |
    e8 d-\insideSlur -\tag layout \prallprall -\tag midi \prall c) |
    \grace { c8( } d4.)-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 33
    r8 d,32-\slurShapeC ( e f g a b c d |
    <c e>8-.) <d f>-. <e g>-. |
    r8 d,32-\slurShapeC ( e f g a b c d |
    <c e>8-.) <d f>-. <e g>-. |
    r8 d,32-\slurShapeC ( e f g a b c d |
    <c e>8-.) <d f>-. <e g>-. |
    <d f>8( <c e>-.) <b d>-. |
    c4.-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 41
    r8 a32( b64 c d e f g a8-.)\noBeam |
    g8(-\tag layout \prallprall -\tag midi \prall f-.) e-. |
    r8 a,32( b64 c d e f g a8-.)\noBeam |
    g8(-\tag layout \prallprall -\tag midi \prall f-.) e-. |
    r8 \tuplet 9/8 { a,32( b c d e f g a b } |
    c8-.) g-. a-. |
    % Second beat, source is missing the trill
    c,8-. \grace { b32( } \afterGrace 15/16 b4)(\trill { a32 b } |
    c8-.) c'-. b(~ |
    
    \barNumberCheck 49
    b8 a-\tag layout \prallprall -\tag midi \prall g~ |
    g8 f-\insideSlur -\tag layout \prallprall -\tag midi \prall e) |
    \acciaccatura { g8 } f16( e32 d c8-.) b-. |
    \appoggiatura { b16 } c4 b8(~ |
    b8 a-\tag layout \prallprall -\tag midi \prall g~ |
    g8 f-\tag layout \prallprall -\tag midi \prall e) |
    f16( e32 d <c e>8-.) <b d>-. |
    c4. |
  }
  \repeat volta 2 {
    \barNumberCheck 57
    g'16(\prall f32 g <f a>8-.) <g bf!>-. |
    <f a>8-. <e g>4 |
    g16(\prall f32 g <f a>8-.) <g bf>-. |
    <f a>8-. <e g>4 |
    c'16(\prall bf32 c <bf d>8-.) <c ef>-. |
    <bf d>8-. <a c>4 |
    c16(\prall bf32 c <bf d>8-.) <c ef>-. |
    <bf d>8-. <a c>4 |
    
    \barNumberCheck 65
    a16( b32 cs d8-.) e-. |
    f8( g-.) <a, f'>-. |
    \stemDown <g e'>8( <f d'>-.) <e cs'>-. |
    \stemNeutral \grace { <\parenthesize d~ cs'-\slurShapeE (>8 } <d d')>4. |
    f16( g32 a bf8-.) c-. |
    d8( e-.) f-. |
    e,16( f32 g a8-.) bf-. |
    c8( e-.) f-. |
    
    \barNumberCheck 73
    d,16( e32 f g8-.) a-. |
    \appoggiatura { c16 } bf4-\slurShapeF ( a8) |
    d8( g,-.) f-. |
    \appoggiatura { a16 } g4.-\tag layout \prallprall -\tag midi \prall |
    r8 g32( a bf c d e f g |
    <f a>8-.) <g bf>-. <a c>-. |
    r8 g,32( a bf c d e f g |
    <f a>8-.) <g bf>-. <a c>-. |
    
    \barNumberCheck 81
    r8 g,32( a bf c d e f g |
    <f a>8-.) <g bf>-. <a c>-. |
    <g bf>8( <f a>-.) <e g>-. |
    f4.-\tag layout \prallprall -\tag midi \prall |
    r8 d32( e64 f g a bf c d8-.)\noBeam |
    c8(-\tag layout \prallprall -\tag midi \prall bf-.) a-. |
    r8 d,32( e64 f g a bf c d8-.)\noBeam |
    c8(-\tag layout \prallprall -\tag midi \prall bf-.) a-. |
    
    \barNumberCheck 89
    r8 d,32( e64 f g a bf c d8-.)\noBeam |
    c8(-\tag layout \prallprall -\tag midi \prall bf-.) a-. |
    g8-. f-. e-. |
    f8-. f-. e-\slurShapeG (~ |
    e8 d-\insideSlur -\tag layout \prallprall -\tag midi \prall c~ |
    c8 bf-\insideSlur -\tag layout \prallprall -\tag midi \prall a) |
    bf16( a32 g <f a>8-.) <e g>-. |
    f8-. f( e |
    
    \barNumberCheck 97
    d16 a' g8-.) f-. |
    e16( c' bf8-.) a-. |
    g'8 \grace { e32( } \afterGrace 15/16 e4)-\slurShapeI (\trill { d32 e } |
    f4.) |
  }
}

leftHand = \relative {
  \global
  \clef treble % Initial bass clef, see initial-clef-engraver.ily
  \repeat volta 2 {
    f'8( e c) |
    f4 g8-. |
    a4 bf8-. |
    c4 c,8-. |
    d4 e8-. |
    f4 \clef bass a,8-. |
    bf8( c-.) c,-. |
    \osp #'(0 . 2.5) f4( f,8) |
    
    \barNumberCheck 9
    f'4 f'8-. |
    e8( d c) |
    f,4 f'8-. |
    e8( d c) |
    bf!4 c8-. |
    f,8( e' f) |
    bf,4 c8-. |
    f,8( e' f) |
    
    \barNumberCheck 17
    r8 \clef treble f8-. e-. |
    d8( e) f-. |
    g8-. a( bf! |
    a4 a,8) |
    r8 \clef bass a-. g-. |
    f8( e) d-. |
    \osp #'(0 . 3) e4( e,8 |
    a4.) |
    
    \barNumberCheck 25
    a'8( a,-.) g'-. |
    f8( e) d-. |
    g8( g,) f'-. |
    e8( d) c-. |
    f8( f'-.) e( |
    d8 b c |
    f,8 g a) |
    \osp #'(0 . 2.5) g4( g,8) |
    
    \barNumberCheck 33
    g'4( f8 |
    e8-.) d-. c-. |
    g'4( f8 |
    e8-.) d-. c-. |
    g'4( f8 |
    e8-.) d-. c-. |
    \stemDown f8( g-.) g,-. |
    c8-. d-. e-. |
    
    \barNumberCheck 41
    f4( f'8-.) |
    e8( d-.) c-. |
    f,4( f'8-.) |
    e8( d-.) c-. |
    f,4( f'8 |
    e4) f8-. |
    g4 g,8( |
    c8-.) d-. e-. |
    
    \barNumberCheck 49
    f,8-\slurShapeD ( f' e |
    d8 b c) |
    f,8( g-.) g,-. |
    c8( d e |
    f4 e8 |
    d4 \stemNeutral c8) |
    \stemDown f8( g-.) g,-. |
    \stemNeutral c,4. |
  }
  \repeat volta 2 {
    \barNumberCheck 57
    R4. |
    \stemDown c''8-. c,-. c,-. |
    R4. |
    c''8-. c,-. c,-. |
    R4. |
    f''8-. f,-. f,-. |
    R4. |
    f''8-. f,-. f,-. |
    
    \barNumberCheck 65
    r8 f''-. e-. |
    d8( cs-.) d-. |
    g,8( a-.) a,-. |
    \grace { s8 } \stemNeutral d4( d,8) |
    r8 d''-. c!-. |
    bf4 bf8-. |
    c8( c,-.) bf'-. |
    a8( g-.) f-. |
    
    \barNumberCheck 73
    bf4 a8-. |
    g8( e f) |
    bf,8( c-.) d-. |
    c4( c,8) |
    c''4( bf8 |
    a8-.) g-. f-. |
    c'4( bf8 |
    a8-.) g-. f-. |
    
    \barNumberCheck 81
    c'4( bf8 |
    a8-.) g-. f-. |
    bf8( c-.) c,-. |
    f8-. g-. a-. |
    \osp #'(-0.5 . 0) bf4( bf'8-.) |
    a8( g-.) f-. |
    \osp #'(-0.5 . 0) bf,4( bf'8-.) |
    a8( g-.) f-. |
    
    \barNumberCheck 89
    \osp #'(-0.5 . 0) bf,4( bf'8-.) |
    a8( g-.) f-. |
    bf,8-. c-. c,-. |
    f8-. g-. a( |
    bf4 a8 |
    g4 f8) |
    bf8( c-.) c,-. |
    f8-. g( a |
    
    \barNumberCheck 97
    bf, bf'-.) a-. |
    g8( e-.) f-. |
    bf,8-. c-\slurShapeH ( c, |
    f4.) |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s8\f\> s4\p |
    s8-\tag layout \sf -\tag midi \f s-\tag midi \p s\p |
    s4.*4 |
    s4.\mf |
    s4. |
    
    \barNumberCheck 9
    s16-\tag layout \sf -\tag midi \ff s8.-\tag midi \mf s8 |
    s4-\tweak Y-offset #1 \> s8\! |
    s16-\tag layout \sf -\tag midi \ff s8.-\tag midi \mf s8 |
    s4-\tweak Y-offset #1 \> s8\! |
    s16-\tag layout \sf -\tag midi \ff s8.-\tag midi \mf s8 |
    s4-\tweak Y-offset #1 \> s8\! |
    s16-\tag layout \sf -\tag midi \ff s8.-\tag midi \mf s8 |
    s4-\tweak Y-offset #1 \> s8\! |
    
    \barNumberCheck 17
    s8\p\< s4\! |
    s4.*3 |
    s8\< s4\! |
    s4.\cresc |
    s4.\f |
    s4. |
    
    \barNumberCheck 25
    s8\p\< s4\! |
    s8\> s4\! |
    s8\< s4\! |
    s8\> s4\! |
    s8-\tweak Y-offset #1.5 \< s\! s-\tweak Y-offset #1.5 \f |
    s4.*2 |
    s4\> s8\! |
    
    \barNumberCheck 33
    s4.\p\< |
    s8\f s4\p |
    s8 s4\< |
    s8\f s4\p |
    s8 s4\< |
    s4.\f |
    s8\> s4\! |
    s4\> s8\! |
    
    \barNumberCheck 41
    s4.\f |
    s4. |
    \override DynamicLineSpanner.Y-offset = #-5
    s4.\p |
    s4. |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 49
    s4.*3 |
    \override DynamicLineSpanner.Y-offset = #0
    s4\> s8\p |
    s4.*4 |
  }
  \repeat volta 2 {
    \barNumberCheck 57
    s8-\tag layout \sf -\tag midi \f s4\p |
    s8 s4\mf |
    s8-\tag layout \sf -\tag midi \f s4\p |
    s8 s4\mf |
    s8-\tag layout \sf -\tag midi \f s4\p |
    s8 s4\mf |
    s8-\tag layout \sf -\tag midi \f s4\p |
    s8 s4\mf |
    
    \barNumberCheck 65
    s4.\f |
    s4.*2 |
    s4\> s8\! |
    s8\p\< s4\! |
    s8\> s4\! |
    s8\< s4\! |
    s8\> s4\! |
    
    \barNumberCheck 73
    s4.-\tweak Y-offset #-2 \mf |
    s4.*2 |
    s4\> s8\! |
    s8 s4\< |
    s8\f s4\p |
    s8 s4\< |
    s8\f s4\p |
    
    \barNumberCheck 81
    s8 s4\< |
    s4.\f |
    s4. |
    s4\> s8\! |
    s4.\f |
    s4. |
    \override DynamicLineSpanner.Y-offset = #-5
    s4.\p |
    s4. |
    
    \barNumberCheck 89
    s4.\f |
    s4.*2 |
    s8 s4\p |
    s4.*3 |
    s8 s4\cresc |
    
    \barNumberCheck 97
    s4.*2 |
    s4.\f |
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 76
    s4.*48 |
    
    \barNumberCheck 49
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 69 s8 \tempo 4. = 63 s \tempo 4. = 58 s |
    \tempo 4. = 54 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 76
    \barNumberCheck 57
    s4.*40 |
    
    \barNumberCheck 97
    s4.*2 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 69 s8 \tempo 4. = 63 s \tempo 4. = 58 s |
          \tempo 4. = 54 s4. |
        }
        {
          \tempo 4. = 66 s8 \tempo 4. = 58 s \tempo 4. = 52 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*8 \break
  \grace { s8 } s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*8 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 3
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*7 \break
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
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Staff
      \consists #initial-clef-change-engraver
    }  
  }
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
