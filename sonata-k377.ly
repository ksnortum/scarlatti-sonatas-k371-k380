%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in B minor"
  opus   = "K.377"
  source = "https://ks15.imslp.org/files/imglnks/usimg/a/ac/IMSLP914723-PMLP533989-E4488_17-20-Scarlatti_-_Keyboard_Sonatas,_L.259-271.pdf"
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
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -3)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (2.7 . 0) (2.7 . 0.5))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeE = \shape #'((0.5 . 0) (0 . -1.5) (0 . -0.5) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0.5 . 0) (0 . -0.5) (0 . -0.5) (0 . 0)) \etc
slurShapeJ = \shape #'((0.5 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (2 . 0.3) (2 . 0.3))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.7) (0.3 . 2.7) (0.3 . 2.7) (0.3 . 2.7))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/4
  \key b \minor
  \beamEighths.24
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \partial 4 r8 fs''16( d |
    b8)\noBeam b( as b |
    fs4) r8 b( |
    cs8 d16 e  d8-.) cs-. |
    as'8( b4) b,8( |
    cs8 d16 e  d8-.) cs-. |
    as'8->-\slurShapeA ( b~  b16 a g fs |
    e16 g fs e  d cs b as |
    b16 as b as b as b as |
    
    \barNumberCheck 9
    b16 cs d b  cs d e cs |
    b16 as b as b as b as |
    b16 cs d b  cs d e cs |
    d16 cs b8) r8 \osp #'(-0.5 . 0) fs'16( d |
    d8-.) d-. d-. d-. |
    \grace { fs32( } fs8.)(\trill e32 d  cs8-.) e16( cs |
    cs8-.) cs-. cs-. cs-. |
    \grace { e32( } e8.)(\trill d32 cs  b8-.) d16( b |
    
    \barNumberCheck 17
    b8-.) b-. b-. b-. |
    \grace { d32( } d8.)-\slurShapeB (\trill cs32 b \stemDown as16 b cs as |
    b16 cs d b  cs d e cs |
    \stemNeutral b16 as b as  b as b as |
    b16 cs d b  cs d e cs |
    b16 as b as  b as b as |
    b16 cs d b  cs d e cs) |
    b'16( b, b' b,  b' a g fs |
    
    \barNumberCheck 25
    g16 fs e d  e d cs b) |
    a'16-\slurShapeC ( a, a' a,  a' g fs e |
    fs16 e d cs  d cs b a |
    b16 a g fs  e d cs b |
    a4) r4 |
    r4 <d' d'>4 |
    q4 q |
    cs'16( b a g  fs e d cs |
    
    \barNumberCheck 33
    d8-.) d'-. \grace { e,32( } \afterGrace 15/16 e4)-\slurShapeE (\trill
      { d32 e } |
    d4) r8 d16-\slurShapeF ( a |
    b8-.) g'4->( e16 cs) |
    cs8( d) r d16( a |
    b8-.) \osp #'(0 . -0.5) b'4->( a16 cs,) |
    cs8( d) r d'16( a |
    b16 fs g e  d8-.) cs-.\prall |
    d4 r8 d16-\slurShapeF ( a |
    
    \barNumberCheck 41
    b8-.) g'4->( e16 cs) |
    cs8( d) r d16( a |
    b8-.) \osp #'(0 . -0.5) b'4->( a16 cs,) |
    cs8( d) r d'16( a |
    b16 fs g e  d8-.) cs-.\prall |
    d16( a b g  fs8-.) e-.\prall |
    d4
  }
  \repeat volta 2 {
    r8 \osp #'(0 . 3) d'16( a |
    fs8-.) fs-. fs-. fs-. |
    
    \barNumberCheck 49
    \appoggiatura { fs16 } g4 r8 \osp #'(0 . 2.5) d'16( cs! 
    b8-.) a-. \grace { gs32( } \afterGrace 15/16 gs4)-\slurShapeG (\trill
      { fs32 gs } |
    a4) r8 \osp #'(0 . 3) e'16( cs |
    a8-.) a-. a-. a-. |
    a4-\tag layout \prallprall -\tag midi \prall r8 e'16-\slurShapeH ( d |
    cs8-.) b-. \grace { as32( } \osp #'(0.5 . -1)
      \afterGrace 15/16 as4)(\trill { gs32 as } |
    b4) r8 fs'16( d |
    b8-.) b-. b-. b-. |
    b8-. g'-. \grace { cs,32( } \afterGrace 15/16 cs4)-\slurShapeI (\trill
      { b32 cs } |
    d8-.) a'-. \grace { ds,32( } \afterGrace 15/16 ds4)-\slurShapeJ (\trill
      { cs32 ds } |
    e8-.) b'-. \grace { es,32( } \afterGrace 15/16 es4)-\slurShapeK (\trill
      { ds32 es } |
    fs16 e! d! cs)
    << 
      { \voiceOne \osp #'(0 . 0.5) b'16->( a g fs | } 
      \new Voice { \voiceFour d4 | } 
    >>
    \oneVoice g16 fs e d  e d cs b |
    as4)-\tag layout \prallprall -\tag midi \prall r |
    r4 <b b'> |
    q4 q |
    
    \barNumberCheck 65
    as'16-\slurShapeM ( gs fs e  d cs b as |
    b16 cs d e  d cs b as |
    b16 as b as  b as b as |
    b16 cs d b  cs d e cs |
    b16 as b as  b as b as |
    b16 cs d b  cs d e cs) |
    b'16( b, b' b,  b' a g fs |
    e16 g fs e  d cs b as) |
    
    \barNumberCheck 73
    b'16-\slurShapeN ( b, b' b,  b' a g fs |
    e16 g fs e  d cs b as |
    b4) r8 b16( fs |
    g8-.) e'4->( cs16 as) |
    as8( b) r b16( fs |
    g8-.) g'4->( fs16 as,) |
    as8( b) r \osp #'(0 . 2.5) b'16( fs |
    g16 d e cs  b8-.) as-.\prall |
    
    \barNumberCheck 81
    b4 r8 b16( fs |
    g8-.) e'4->( cs16 as) |
    as8( b) r b16( fs |
    g8-.) g'4->( fs16 as,) |
    as8( b) r \osp #'(0 . 2.5) b'16( fs |
    g16 d e cs  b8-.) as-.\prall |
    b16( fs g e  d8-.) cs-.\prall |
    b4
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \partial 4 r4 |
    r8 g'( fs e |
    d8 cs d b |
    e8 g fs-.) e-. |
    d8( cs d b |
    e8 g fs-.) e-. |
    d8( cs d b |
    e8 g fs e |
    d8 cs d b |
    
    \barNumberCheck 9
    e8 g fs e |
    d8 cs d b |
    e8 g fs-.) fs,-. |
    b4 r |
    r8 \clef treble b'( a gs |
    a8 a,) r4 |
    r8 a'( g! fs |
    g8 g,) r4 |
    
    \barNumberCheck 17
    r8 g'( fs e |
    fs8 fs,) r8 \clef bass e'( |
    d8 b as fs |
    g8 fs e d |
    e8 g fs e |
    d8 cs d b |
    e8 g fs-.) fs,-. |
    b8( cs d b |
    
    \barNumberCheck 25
    e8 fs g e) |
    a,8( b cs a |
    d8 e fs d |
    g4 g,) |
    \clef treble a''16-\slurShapeD ( g fs e  fs e d cs |
    \clef bass d16 cs b a  b a g fs |
    g16 fs e d  e d cs b |
    a4) r8 a'( |
    
    \barNumberCheck 33
    b8-.) g-. a8( a, |
    d8 e fs d |
    g8 e a g |
    fs8 e fs d |
    g8 e a g |
    fs8 e fs d |
    g8 e a-.) a,-. |
    d8( e fs d |
    
    \barNumberCheck 41
    g8 e a g |
    fs8 e fs d |
    g8 e a g |
    fs8 e fs d |
    g8 e a-.) g-. |
    fs8( g a-.) a,-. |
    d4
  }
  \repeat volta 2 {
    r4 |
    r8 e'( d c |
    
    \barNumberCheck 49
    b8 a g4) |
    r8 fs( e d |
    cs8 b a4) |
    r8 fs''( e d |
    cs8 b a4) |
    r8 g( fs e |
    d8 cs b4) |
    r8 fs''16( d b8-.) a-. |
    
    \barNumberCheck 57
    g8-. b-. a( g |
    fs8-.) c'-. b( a |
    g8-.) d'-. cs!( b |
    as4 b |
    e,4 g) |
    fs'16-\slurShapeL ( e d cs  d cs b as |
    b16 a! g fs  g fs e d |
    e16 d cs b  cs b as gs |
    
    \barNumberCheck 65
    fs4) r8 fs'( |
    \stemDown g8-.) e-. fs-. fs,-. |
    b'8( cs d b |
    e8 g fs e |
    d8 cs d b |
    e8 g fs e |
    d8 cs d b |
    e8 g fs-.) fs,-. |
    
    \barNumberCheck 73
    g8( fs e d |
    e8 g fs-.) fs,-. |
    \stemNeutral b8_( cs d b |
    e8 g fs e |
    d8 cs d b |
    e8 g fs e |
    d8 cs d b |
    e8 e, fs-.) fs'-. |
    
    \barNumberCheck 81
    b,8_( cs d b |
    e8 g fs e |
    d8 cs d b |
    e8 g fs e |
    d8 cs d b |
    e8 e, fs-.) fs'-. |
    g8( e fs-.) fs,-. |
    b4
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 4 s8 s-\tweak Y-offset #-2 \p |
    s2*3 |
    s8\> s4.\! |
    s2 |
    s8\> s4.\! |
    s2*2 |
    
    \barNumberCheck 9
    s8.\< s16\! s8.\> s16\! |
    s2 |
    s4 s8.-\tweak Y-offset #1 \< s16\! |
    s8\> s4\! s16\< s\! |
    s8-\tag layout \sf -\tag midi \f s4.\p |
    s8.\mf\> s32 s\! s8 s16\< s\! |
    s8-\tag layout \sf -\tag midi \f s4.\p |
    s8.\mf\> s32 s\! s8 s16\< s\! |
    
    \barNumberCheck 17
    s8-\tag layout \sf -\tag midi \f s4.\p |
    s4\mf\> s4\p |
    s2*2 |
    s8.\< s16\! s8.\> s16\! |
    s2 |
    s4\< s\! |
    s2-\tweak Y-offset #-1.5 \f |
    
    \barNumberCheck 25
    s2*8 |
    
    \barNumberCheck 33
    s2 |
    s4.\> s8\p |
    s2 |
    s8-\tweak Y-offset #0.5 \> s4.\! |
    s2 |
    s4.s8-\tweak Y-offset #0.5 \f |
    s2 |
    s4.\> s8\p |
    
    \barNumberCheck 41
    s2 |
    s8\> s4.\! |
    s2 |
    s8\> s\! s s\mf |
    s2 |
    s2\f |
    s4
  }
  \repeat volta 2 {
    s8 s16\< s\! |
    s8-\tag layout \sf -\tag midi \ff s4.\p |
    
    \barNumberCheck 49
    \grace { s16\mf\> } s4 s\! |
    s2 |
    s4. s16\< s\! |
    s8-\tag layout \sf -\tag midi \ff s4.\p |
    s4\mf\> s\! |
    s2 |
    s4. s16\< s\! |
    s8-\tag layout \sf -\tag midi \ff s4.\cresc |
    
    \barNumberCheck 57
    s2*3 |
    s2\f |
    s2*4 |
    
    \barNumberCheck 65
    s2*2 |
    s8\> s4.\p |
    s2*2 |
    s8.\< s16\! s4 |
    s2\f |
    s2 |
    
    \barNumberCheck 73
    s2*2 |
    s4.\> s8\p |
    s2 |
    s8\> s4.\! |
    s2 |
    s8\> s4\! s8\f |
    s2 |
    
    \barNumberCheck 81
    s4.\> s8\p |
    s2 |
    s8\> s4.\! |
    s2 |
    s8\> s4\! s8\mf |
    s2 |
    s2\f |
    s4
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegrissimo" 4 = 116
    \partial 4 s4 |
    s2*40 |
    
    \barNumberCheck 41
    s2*5 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4 = 108 s \tempo 4 = 100 s \tempo 4 = 92 s |
    \tempo 4 = 84 s4
  }
  \repeat volta 2 {
    \tempo 4 = 116
    s4 |
    s2 |
    
    \barNumberCheck 49
    s2*32 |
    
    \barNumberCheck 81
    s2*6 |
    \tag layout { s2 | s4 }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4 = 108 s \tempo 4 = 100 s \tempo 4 = 92 s |
          \tempo 4 = 84 s4
        }
        {
          s8 \tempo 4 = 104 s \tempo 4 = 92 s \tempo 4 = 80 s |
          \tempo 4 = 40 s4
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4 s2*5 \break
  s2*5 \break
  s2*5 \break
  \grace { s32 } s2*5 \break
  s2*5 \break
  s2*4 \pageBreak
  
  % page 2
  s2*5 \break
  s2*6 \break
  s2*6 s4 \break
  s4 s2*6 \break
  s2*6 \pageBreak
  
  % page 3
  s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*7 \break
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
