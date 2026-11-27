%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in B minor"
  opus   = "K.376"
  source = "https://ks15.imslp.org/files/imglnks/usimg/2/2f/IMSLP914681-PMLP533795-E4443_9-11-Scarlatti_-_Keyboard_Sonatas,_L.031-045.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . -2) (0 . 1) (0 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0.5 . -1) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0.5 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -2) (0 . -2.5))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . -1)) \etc
slurShapeH = \shape #'(
                        ((0 . 2) (0 . 1.5) (0 . 0.5) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0.5 . -1) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeJ = \shape #'((0.5 . -0.5) (0 . -1) (0 . -0.5) (0 . 0)) \etc

moveNoteA = \tweak NoteHead.extra-spacing-width #'(-1 . 0) \etc

%
% Music
%

global = {
  \time 3/4
  \key b \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    b''8( a16 g)  fs8(\prall e16 fs  g8 fs16 e) |
    d8(\prall cs16 d  e8 d16 cs  b8 a16 g) |
    r4 r b4-\slurShapeA ( |
    cs8 d16 e  d8 cs16 b)  b8( as)\prall |
    \osp #'(0 . 1.5) b8( d16 b  fs8-.) fs-. \afterGrace 15/16 g4(\trill
      { fs32 g } |
    fs8 b16 fs  d8-.) d-. \afterGrace 15/16 e4(\trill { d32 e } |
    \stemDown d8-.) fs'16( d  b8)-. b-.  cs8.(\trill b32 cs |
    d8-.) a'16( fs  d8-.) d-.  e8.(\trill d32 e |
    
    \barNumberCheck 9
    fs8-.) d'16( a  fs8-.) fs-.  gs8.(\trill d32 gs |
    \moveNoteA a8 g!16 fs  e8 fs16 g)  fs8(\prall e16 d |
    e4) r8 cs-.  d( e16 fs |
    e4) r8 cs-.  d( e16 fs |
    e8 a16 e  cs8-.) cs-. \osp #'(0 . 1) cs( d16 e |
    a,8 fs'16 d \stemNeutral a8-.) a-. \osp #'(0 . -1) \afterGrace 15/16
      g4(\trill { fs32 g } |
    fs8-.) \osp #'(-0.5 . 0) fs'16( fs,  fs'8-.) fs,-.  e'8(\prall d16 cs |
    d8-.) \osp #'(-0.5 . 0) d'16( d,  d'8-.) d,-.  cs'(\prall b16 a |
    
    \barNumberCheck 17
    b4) r8 b-.  a(\prall g16 fs |
    g4) r8 g-.  fs(\prall e16 d |
    e8-.) fs16-\slurShapeC ( g \appoggiatura { a } g8 fs16 e
      \appoggiatura { fs } e8 d16 cs |
    <d fs>8-.) g16( a)  a8( g16 fs)  fs8( e16 d) |
    b'8( cs16 d)  e,8( fs16 g)  b,8( cs16 d) |
    fs,8( g16 a  d,8-.) d'-. \afterGrace 15/16 e4-\slurShapeD (\trill
      { d32 e } |
    d8-.) a'16( fs  d8-.) d-.  cs8.(\trill b32 cs |
    d8-.) d'16( a  fs8-.) b-. \afterGrace 15/16 e,4-\slurShapeE (\trill
      { d32 e } |
    
    \barNumberCheck 25
    % Third beat, source does not have a slur
    d8-.) a'16( fs  d8-.) d-.  cs8.(\trill b32 cs |
    d8-.) d'16( a  fs8-.) b-. \afterGrace 15/16 e,4-\slurShapeE (\trill
      { d32 e } |
    d8-.) d'(~  d16 cs b8~  b16 a g8~ |
    g16 fs e d) d4 \afterGrace 15/16 e4-\slurShapeE (\trill { d32 e } |
    d8-.) \osp #'(-1 . 0) d(~  d16 cs b8~  b16 a g8~ |
    g16 fs e d) d4 \afterGrace 15/16 e4(\trill { d32 e } |
    d2.) |
  }
  \repeat volta 2 {
    d'8( cs16 b)  a8(\prall g16 a  b8 a16 g |
    
    \barNumberCheck 33
    d'8 cs16 b)  a8(\prall g16 a  b8 a16 g) |
    a'8( g16 fs)  e8(\prall d16 e  fs8 e16 d |
    a'8 g16 fs)  e8(\prall d16 e  fs8 e16 d |
    e4) r r |
    r8 \osp #'(-0.5 . 0) a16( a,  a'8-.) a,-.  g'8(\prall fs16 e |
    fs4) r r |
    r8 b16( b,)  b'8-. b,-. a'(\prall g16 fs |
    g8 fs16 e)  e8( d16 cs)  cs8( b16 as) |
    
    \barNumberCheck 41
    as8( b16 cs)  cs8( d16 e)  e8( fs16 g |
    fs8 e16 d)  d8( cs16 b) \stemDown b8(\prall as16 b |
    cs4) r r |
    r8 \osp #'(-0.5 . 0) fs16( fs,  fs'8-.) fs,-.  e'(\prall d16 cs |
    d8-.) \osp #'(-0.5 . 0) b'16( b,  b'8-.) b,-.  a'-\slurShapeG (\prall
      g16 fs |
    g8 fs16 e  d8 cs16 b \afterGrace 15/16 cs4-\insideSlur \trill { b32 cs } |
    b8-.) \osp #'(0 . 3) d16( b \stemNeutral fs8-.) fs-. \afterGrace 15/16
      g4(\trill { fs32 g } |
    fs8 b16 fs  d8-.) d-. \osp #'(0 . -1) \afterGrace 15/16 e4(\trill
      { d32 e } |
    
    \barNumberCheck 49
    \stemDown d8-.) fs'16( d  b8-.) b-. b-. b-. |
    \addStaccato { b8 b b b b b } |
    << { \osp #'(-0.5 . 0) g'4.( fs16 e) } \\ { as,4( b) } >>
      d8(\prall cs16 d |
    e8 d16 cs b4) \stemNeutral \osp #'(1 . 0) \afterGrace 15/16 as4(\trill
      { gs32 as } |
    b8-.) fs'16( d  b8-.) b-. b-. b-. |
    \addStaccato { b8 b b b b b } |
    << { \osp #'(-0.5 . 0) g'4.( fs16 e) } \\ { as,4( b) } >>
      d8(\prall cs16 d |
    e8 d16 cs b4) \afterGrace 15/16 as4-\slurShapeH (\trill { gs32 as } |
    
    \barNumberCheck 57
    b8-.) b'8(~  b16 a g8~  g16 fs e8~ |
    e16 d cs b) b4 \afterGrace 15/16 cs-\slurShapeI (\trill { b32 cs } |
    b8-.) b'8(~  b16 a g8~  g16 fs e8~ |
    e16 d cs b) b4 \afterGrace 15/16 cs-\slurShapeJ (\trill { b32 cs } |
    b2.) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R2.*2 |
    fs'8(\prall e16 d  cs8 b16 cs)  d8-\slurShapeB (\prall cs16 b |
    as8 fs b e, fs fs,) |
    b4 r8 d'-. e( cs |
    d4) r8 b-. cs( fs, |
    b4) r8 b-. a( g |
    fs4) r8 d'-. cs( a |
    
    \barNumberCheck 9
    d4) r8 cs-. b( d |
    cs4) r8 cs( d d, |
    a'8-.) \osp #'(-0.5 . 0) a'16( a,  a'8-.) g-.  fs(\prall e16 d) |
    a,8-. \osp #'(-0.5 . 0) a'16( a,  a'8-.) g-. \osp #'(0 . 2.5) fs(\prall
      e16 d |
    a4) a'( g |
    fs4) r8 d-. e( a, |
    d4) r8 d'-. cs( a |
    b4) r8 b-. a( fs |
    
    \barNumberCheck 17
    g8-.) \osp #'(-0.5 . 0) g'16( g,  g'8-.) g,-.  fs'(\prall e16 d |
    e,8-.) \osp #'(-0.5 . 0) e'16( e,  e'8-.) e,-.  d'(\prall cs16 b |
    a4) a'( g |
    fs4) fs-. fs( |
    g4 g,) g( |
    a4 a,) a'( |
    d,4) r8 g-. a( g |
    fs4) r8 g-. a( g |
    
    \barNumberCheck 25
    fs4) r8 g-. a( g |
    fs4) r8 g-. a( g |
    fs4) fs,-\slurShapeF _( g |
    a4 a') g( |
    fs4) fs,( g |
    a4) a a( |
    d,2.) |
  }
  \repeat volta 2 {
    d4-. \osp #'(-0.5 . 0) <d'' fs>( <d g>-.) |
    
    \barNumberCheck 33
    r4 \osp #'(-0.5 . 0) <d fs>( <d g>-.) |
    r4 \osp #'(-0.5 . 0) <cs e>( <d fs>-.) |
    r4 <cs e>( <d fs> |
    a8-.) a'16( a,  a'8-.) a,-.  g'(\prall fs16 e |
    fs4) ds( e |
    b8-.) b'16( b,)  b'8-. b,-. a'(\prall g16 fs |
    g4) g( fs |
    e4) e e |
    
    \barNumberCheck 41
    e4 e e( |
    d4 e g |
    fs,8-.) fs'16( fs,  fs'8-.) fs,-.  e'(\prall d16 cs |
    d4) d( cs 
    b4) d,_( b |
    e4 fs fs, |
    b4) r8 d'-. e( cs |
    d4) r8 b-. cs( as |
    
    \barNumberCheck 49
    b4) r8 a'-. g-. fs-. |
    \addStaccato { e8 d cs b as g } |
    fs8-. e-. d-. cs-. b4-> |
    <e e'>4( <fs d'>) <fs cs'>( |
    b4) r8 a'-. g-. fs-. |
    \addStaccato { e8 d cs b as g } |
    fs8-. e-. d-. cs-. b4-> |
    <e e'>4( <fs d'>) <fs cs'>( |
    
    \barNumberCheck 57
    b4) d( e |
    fs4 fs,) fs( |
    g4) d( e |
    fs4 fs,) fs( |
    b2.) |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\f |
    s2.*3 |
    s4\mf\> s\p s\mf |
    s4\> s\p s\mf |
    s4\> s\p s\mf |
    s4\> s\p s\mf |
    
    \barNumberCheck 9
    s2 s4\< |
    s2.\f |
    s2.*2 |
    s4.\> s\mf |
    s4\> s\p s\mf |
    s8 s4.\p s4\mf |
    s2. |
    
    \barNumberCheck 17
    s2.*3 |
    s8 s-\tweak Y-offset #-1 \cresc s2 |
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 25
    s8 s\p s2 |
    s2. |
    s8 s\f s2 |
    s2. |
    s8 s\p s2 |
    s2 s4\mf |
    s2. |
  }
  \repeat volta 2 {
    s4-\tweak Y-offset #-2.5 \mf s2\p |
    
    \barNumberCheck 33
    s2. |
    s4-\tweak Y-offset #-2 \mf s2\p |
    s2. |
    s8 s\mf s2 |
    s8 s-\tweak Y-offset #-2 \p s2 |
    s8 s\mf s2 |
    s8 s-\tweak Y-offset #-2 \p s2 |
    s2. |
    
    \barNumberCheck 41
    s2\< s8. s16\! |
    s4..\> s16\! s4 |
    s8 s\mf s2 |
    s8 s\p s2-\tweak Y-offset #1 \cresc |
    s8 s\mf s2 |
    s2. |
    s8 s\> s4\p s-\tweak Y-offset #1 \mf |
    s4\> s\p s\mf |
    
    \barNumberCheck 49
    s8 s\> s2\p |
    s2.\cresc |
    s2.\f |
    s2. |
    s8 s\> s2\p |
    s2.\cresc |
    s2.\mf |
    s2. |
    
    \barNumberCheck 57
    s8 s\f s2 |
    s2. |
    s8 s\p s2 |
    s2 s4^\rall |
    s2. |
  }
}

tempi = {
  % TODO \set Score.tempoHideNote = ##t
  \repeat volta 2 {
    \tempo "Allegro" 4 = 120
    s2.*24 |
    
    \barNumberCheck 25
    s2.*5 |
    \tempo 4 = 112 s4 \tempo 4 = 104 s \tempo 4 = 96 s |
    \tempo 4 = 88 s2. |
  }
  \repeat volta 2 {
    \tempo 4 = 120
    s2. |
    
    \barNumberCheck 33
    s2.*24 |
    
    \barNumberCheck 57
    s2.*3 |
    \tag layout { s2.*2 | } 
    \tag midi {
      \alternative {
        {
          \tempo 4 = 112 s4 \tempo 4 = 104 s \tempo 4 = 96 s |
          \tempo 4 = 88 s2. |
        }
        {
          \tempo 4 = 108 s4 \tempo 4 = 96 s \tempo 4 = 84 s |
          \tempo 4 = 60 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*3 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 2
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 3
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*5 \break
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
