%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in E♭ major"
  opus   = "K.371"
  source = "https://s9.imslp.org/files/imglnks/usimg/6/67/IMSLP914570-PMLP532354-E4442_5-7-Scarlatti_-_Keyboard_Sonatas,_L.016-030.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (-1 . 0.5) (0 . 0) (0 . -1.5)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 3) (0 . 3) (0 . 3) (0 . 3))
                        ((0 . 4) (1 . 1.3) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . -1) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeF = \shape #'((0 . -1) (0 . 1.5) (0 . 0) (0 . -1)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 4.7) (0 . 4.5) (0 . 4.2) (0 . 4.2))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 3.2) (0 . 3.2) (0 . 3.2) (0 . 3.2))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                        ((0 . 2.5) (0 . 1.5) (-1 . 0.5) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (1 . 1) (0 . -1)) \etc

%
% Music
%

global = {
  \time 3/8
  \key ef \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r8 bf''-. ef,-. |
    ef8( d16 c bf af |
    g8-.) af16( g af bf |
    g16 f ef d ef8) |
    r8 bf''-. ef,-. |
    g,8( f) ef-. |
    \addStaccato {
      bf'8( bf bf |
      bf8 bf bf) |
    }
    
    \barNumberCheck 9
    bf16( cf df cf bf af |
    gf8) gf'16( df bf gf |
    df'16 bf gf df gf df' |
    f,8-.) gf8.(\trill f32 gf |
    af4.) |
    r8 af'16-\slurShapeA ( ef cf af |
    ef'16 cf af ef af ef' |
    g,8-.) af8.(\trill g32 af |
    
    \barNumberCheck 17
    bf4.) |
    r8 bf'16( f df bf |
    f'16 df bf f bf f' |
    a,8-.) bf8.(\trill a32 bf |
    c16-.) f8( c ef16~ |
    ef16 df8 c bf16 |
    a16-.) f'8( c ef16~ |
    ef16 df8 c bf16 |
    
    \barNumberCheck 25
    a16-.) f'8( c ef16~ |
    ef16 df8 c bf16 |
    a8-.) <ef' c'>( <d! bf'>) |
    r8 <ef c'>( <d bf'>) |
    r8 <ef c'>( <d bf'> |
    a'16 g f8. ef16 |
    d8-.) <d f>( <ef g>) |
    r8 <d f>( <ef g>) |
    
    \barNumberCheck 33
    r8 <d f>( <ef g> |
    a16) c( f, a bf f |
    g16 ef d c bf a |
    bf16[ d]) f,8 \osp #'(3 . 0) ef(\trill |
    \stemDown d16[ f']) \stemNeutral f,8 ef-\slurShapeD (\trill |
    d16[ bf'']) f,8-\slurShapeE ( ef-\insideSlur \trill |
    d16 f' d a bf) bf'( |
    g16 ef d c bf a |
    
    \barNumberCheck 41
    bf16[ d]) f,8 \osp #'(3 . 0) ef(\trill |
    \stemDown d16[ f']) \stemNeutral f,8 \osp #'(3 . 0) ef(\trill |
    d16[ bf'']) f,8-\slurShapeE ( ef-\insideSlur \trill |
    d16 f' d a bf) bf'( |
    g16 ef d c bf a |
    bf8) < d bf'>( <f af!> |
    <ef g>8) <a, f'>( <c ef> |
    <bf d>) <ef, c'>( <g bf> |
    
    \barNumberCheck 49
    a16 g f a bf f') |
    g16( ef d c bf a |
    bf8) < d bf'>( <f af!> |
    <ef g>8) <a, f'>( <c ef> |
    <bf d>) <ef, c'>( <g bf> |
    a16 g f a bf f') |
    g16( ef d c bf a) |
    bf'16( f d bf f d |
    
    \barNumberCheck 57
    bf f bf d f bf) |
    bf4. |
  }
  \repeat volta 2 {
    r8 <f d'>( <g ef'> |
    <af f'>8 <bf g'> <d af'> |
    <ef g>8-.) <f, d'>( <g ef'> |
    <af f'>8 <bf g'> <d af'>) |
    <ef g>16-\slurShapeG ( f ef d c bf |
    af16 g f ef d c |
    
    \barNumberCheck 65
    b8) <d b'>( <ef c'> |
    \stemUp <f d'>8 <g ef'> <b f'> |
    <c ef>8-.) <d, b'>( <ef c'> |
    <f d'>8 <g ef'> <b f'>) |
    \stemNeutral <c ef g>16(\arpeggio f ef d c bf! |
    af16 g f ef d c |
    b16-.)\noBeam g''8( d f16~ |
    f16 ef8 d c16 |
    
    \barNumberCheck 73
    b16-.) g'8( d f16~ |
    f16 ef8 d c16 |
    b8-.) <f' d'>( <ef c'>) |
    r8 <f d'>( <ef c'>) |
    r8 q( <d bf'>) |
    r8 q( <c af'>) |
    r8 q( <bf g'>) |
    r8 q( <af f'>) |
    
    \barNumberCheck 81
    r8 q( <g ef'>~ |
    ef'16) d( c bf af g |
    f16[ bf']) bf,8 \osp #'(2 . 0) af(\trill |
    g16[ ef'']) bf,8 af-\slurShapeI (\trill |
    g16[ ef'']) bf,8 af(\trill |
    g16) bf'( g d ef g |
    f16 af g f ef d |
    ef16[ bf']) bf,8 \osp #'(2 . 0) af(\trill |
    
    \barNumberCheck 89
    g16[ ef'']) bf,8 af(\trill |
    g16) bf'( g d ef g |
    f16 af g f ef d |
    ef8) <g ef'>( <bf df> |
    <af c>8) <d,! bf'>( <f af> |
    <ef g>) <af, f'>( <c ef> |
    d16 c bf d ef g |
    f16 af g f ef d |
    
    \barNumberCheck 97
    ef8) <g, ef'>( <bf df> |
    <af c>8) <d,! bf'>( <f af> |
    <ef g>) <af, f'>-\slurShapeJ ( <c ef> |
    d16 c bf d ef g |
    f16 af g f ef d |
    ef16 g bf ef g bf |
    ef,4.) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    ef4 g'8-. |
    af8( bf16 af g f |
    ef8-.) f( d |
    ef8) ef,( ef,) |
    ef''4( g8) |
    ef8( d) c-. |
    bf4.( |
    af4. |
    
    \barNumberCheck 9
    gf4.) |
    gf4. |
    gf4( <bf df>8 |
    <af cf>8-.)
    << 
      { \voiceTwo bf8( gf | } 
      \new Voice { \voiceThree df'4 | } 
    >>
    \oneVoice df,16) df'( cf bf af g! |
    af4.) |
    af4( <cf ef>8 |
    <bf df>8-.)
    << 
      { \voiceTwo cf8( af | } 
      \new Voice { \voiceThree ef'4 } 
    >>
    
    \barNumberCheck 17
    \oneVoice ef,16) ef'( df c!  bf a |
    bf4) bf8( |
    <df f>4) q8_( |
    << 
      { \voiceTwo c8-.) df( bf) | } 
      \new Voice { \voiceThree r8 f'4 | } 
    >>
    \oneVoice f,,8-.\noBeam f''-\slurShapeC ( a |
    bf8-> gf ef) |
    f,,8-.\noBeam f''( a |
    bf8-\insideSlur -> gf ef) |
    
    \barNumberCheck 25
    f,,8-.\noBeam f''-\slurShapeB ( a |
    bf8-\insideSlur -> gf ef) |
    f,16( f' a f bf bf,) |
    f16( f' a f bf bf,) |
    f16( f' a f bf bf,) |
    f'8.( ef16 d c) |
    bf,16( bf' d bf ef ef,) |
    bf16( bf' d bf ef ef,) |
    
    \barNumberCheck 33
    bf16( bf' d bf ef ef, |
    f16-.) f'8( ef d16 |
    ef8 f f, |
    bf8.) d16( c f, |
    bf8.) d16( c f, |
    bf8.) d16( c f, |
    bf8. c16 d8-.) |
    ef8( f f, |
    
    \barNumberCheck 41
    bf8.) d16( c f, |
    bf8.) d16( c f, |
    bf8.) d16( c f, |
    bf8. c16 d8-.) |
    ef8( f f,) |
    bf,16 bf bf bf bf bf |
    bf16 bf bf bf bf bf |
    bf16 bf ef ef ef ef |
    
    \barNumberCheck 49
    f8.( ef16 d8-.) |
    ef8( f f, |
    bf16) bf bf bf bf bf |
    bf16 bf bf bf bf bf |
    bf16 bf ef ef ef ef |
    f8.( ef16 d8-.) |
    ef8( f f, |
    bf4.) |
    
    \barNumberCheck 57
    bf4. |
    bf,4. |
  }
  \repeat volta 2 {
    bf'16-\slurShapeF ( bf' af! g f ef |
    d16 c bf af g f |
    ef16)\noBeam bf''-\slurShapeH ( af g f ef |
    d16 c bf af g f |
    ef4. |
    f4. |
    
    \barNumberCheck 65
    g16) g'( f ef d c |
    b16 a g f ef d |
    c16)\noBeam g''_( f ef d c |
    b16 a g f ef d |
    c4. |
    f4. |
    g8-.)\noBeam \clef treble g''( b |
    c8-> af f) |
    
    \barNumberCheck 73
    \clef bass g,,8-.\noBeam \clef treble g''( b |
    c8-> af f) |
    g,16( g' b g c c,) |
    g16( g' b g c c,) |
    % Second beat, af according to an urtext
    f,16( f' af f bf bf,) |
    \clef bass ef,16( ef' g ef af af,) |
    d,16( d' f d g g,) |
    c,16( c' ef c f f,) |
    
    \barNumberCheck 81
    bf,16( bf' d bf ef ef, |
    af,4) af'8( |
    bf8.) f'16( d bf |
    ef8.) g16( f bf, |
    ef8.) g16( f bf, |
    ef,8. f16 g8-.) |
    af8( bf bf, |
    ef8.) g'16( f bf, |
    
    \barNumberCheck 89
    ef8.) g16( f bf, |
    ef,8. f16 g8-.) |
    af8( bf bf, |
    ef16) ef ef ef ef ef |
    ef16 ef ef ef ef ef |
    ef16 ef af af af af |
    bf8.( af16 g8-.) |
    af8( bf bf,) |
    
    \barNumberCheck 97
    ef,16 ef ef ef ef ef |
    ef16 ef ef ef ef ef |
    ef16 ef af af af af |
    bf8.( af16 g8-.) |
    af8( bf bf, |
    ef4.) |
    ef4. |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. |
    s8 s4\mf |
    s4. |
    s4.\p |
    s8-\tag layout \sf -\tag midi \f \> s4\!-\tag midi \p |
    s8.\mf s\dim |
    s4. |
    
    \barNumberCheck 9
    s4.\p |
    s4.*2 |
    s8 s8..\< s32\! |
    s16 s4\> s16\! |
    s4.\p |
    s4. |
    s8 s8..\< s32\! |
    
    \barNumberCheck 17
    s16 s4\> s16\! |
    s4.\p |
    s16 s\cresc s4 |
    s4. |
    s8.\mf s8-\tweak Y-offset #1 \< s16\! |
    s8 s-\tweak Y-offset #1 \> s\! |
    s16 s-\tweak Y-offset #1 \< s8. s16\! |
    s4-\tweak Y-offset #1 \> s16 s\! |
    
    \barNumberCheck 25
    s4.\cresc |
    s4. |
    s4.\f |
    s8 s4-\tweak Y-offset #1 \p |
    s4.*2 |
    s8 s4\f |
    s8 s4\p |
    
    \barNumberCheck 33
    s4. |
    s16 s\mf s4 |
    s4. |
    s8 s4\p |
    s4.-\tweak Y-offset #-2.5 \cresc |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 41
    s8 s4\p |
    s4.-\tweak Y-offset #-1 \cresc |
    s4. |
    s4.\f |
    s4. |
    s8 s4-\tweak Y-offset #0 \mf |
    s4. |
    s4.-\tweak Y-offset #0.5 \cresc |
    
    \barNumberCheck 49
    s4.*2 |
    s8\f s4\p |
    s4. |
    s4.-\tweak Y-offset #1 \cresc
    s4.*2 |
    f4.\f |
    
    \barNumberCheck 57
    s4.*2 |
  }
  \repeat volta 2 {
    s8\f s4\p |
    s16 s\< s8. s16\! |
    s16\mf s\p s4 |
    s16 s\< s8. s16\! |
    s4.\f |
    s4. |
    
    \barNumberCheck 65
    s8 s4-\tweak Y-offset #0 \p |
    s16 s\< s8. s16\! |
    s16\mf s\p s4 |
    s4\< s16 s\! |
    s4.\f |
    s4. |
    s8 s8.\< s16\! |
    s8 s8.\> s16\! |
    
    \barNumberCheck 73
    s8 s8.\< s16\! |
    s8 s8.\> s16\! |
    s8 s4-\tweak Y-offset #0 \f |
    s8 s4-\tweak Y-offset #0 \p |
    s4.-\tweak Y-offset #0.5 \cresc |
    s4.*3 |
    
    \barNumberCheck 81
    s4. |
    s4.\f |
    s8 s4\p |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    s8 s4\p |
    
    \barNumberCheck 89
    s4.-\tweak Y-offset #-0.5 \cresc |
    s4.\f |
    s4.*2 |
    s8 s4\mf |
    s4.\cresc |
    s4.*2 |
    
    \barNumberCheck 97
    s4.\f |
    s8 s4\mf |
    s8 s4\p |
    s4.\cresc |
    s4. |
    s4.-\tweak Y-offset #-1 \f |
    s4. |
  }
}

pedal = {
  \repeat volta 2 {
    s4.*24 |
    
    \barNumberCheck 25
    s4.*3 |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    s4. |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    
    \barNumberCheck 33
    s8 s4\sd |
    s4.\su |
    s4.*6 |
    
    \barNumberCheck 41
    s4.*16 |
    
    \barNumberCheck 57
    s4.\sd |
    s4.-\tweak Y-offset #-2 \su |
  }
  \repeat volta 2 {
    s4.*6 |
    
    \barNumberCheck 65
    s4.*8 |
    
    \barNumberCheck 73
    s4.*2 |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    s8 s8.\sd s16\su |
    
    \barNumberCheck 81
    s8 s4\sd |
    s4.\su |
    s4.*6 |
    
    \barNumberCheck 89
    s4.*8 |
    
    \barNumberCheck 97
    s4.*5 |
    s4.-\tweak Y-offset #-2 \sd |
    s4.\su |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 80
    s4.*56 |
    
    \barNumberCheck 57
    \set Score.tempoHideNote = ##t
    \tempo 4. = 72 s8 \tempo 4. = 66 s \tempo 4. = 60 s |
    \tempo 4. = 56 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s4.*6 |
    
    \barNumberCheck 65
    s4.*32 |
    
    \barNumberCheck 97
    s4.*5 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 72 s8 \tempo 4. = 66 s \tempo 4. = 60 s |
          \tempo 4. = 56 s4. |
        }
        {
          \tempo 4. = 69 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 30 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*8 \break
  s4.*7 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
