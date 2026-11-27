%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.374"
  source = "https://ks15.imslp.org/files/imglnks/usimg/3/35/IMSLP915039-PMLP533204-E4445_36-38-Scarlatti_-_Keyboard_Sonatas,_L.064-084.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.5 . -1) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0.5 . 0) (0 . -0.3) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0.5 . 0) (0 . -1.5) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'((0.3 . 0) (0.3 . -0.7) (0 . -0.3) (0 . 0)) \etc
slurShapeI = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . 0)) \etc
slurShapeK = \shape #'((0.3 . 0) (0.3 . -0.7) (0 . -0.3) (0 . 0)) \etc
slurShapeL = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'((0.5 . -1) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeO = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeP = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeQ = \shape #'((0.3 . 0) (0.3 . -0.7) (0 . -0.3) (0 . 0)) \etc
slurShapeR = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 1) (0.3 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeT = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key g \major
  \beamTriplets.22
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g'8( b a c  b4-. e-. |
    d2) r4 g,( |
    fs4-. g-.) a4.( b16 c |
    b8 d c e  d4) g,-. |
    e8( g fs a  g4) e'-. |
    g,8( b a c  \stemUp b4) \stemNeutral g'8( e) |
    \appoggiatura { d8^> } c1 |
    b8( d c e  d4) d'-. |
    
    \barNumberCheck 9
    fs,8( a g b  a4) d-. |
    d,8( g fs a  g4) d'(~ |
    <e, d'>8 c') c( b)  b( a) a( g) |
    \grace { g16( } fs4.)(\prall e8 d4) d-. |
    a'8( d, e d) \grace { c16( } \afterGrace 15/16 c4)-\slurShapeA (\trill
      { b16 c } b4-.) |
    a'8( d, e d) \grace { c16( } \afterGrace 15/16 c4)-\slurShapeA (\trill
      { b16 c } b4-.) |
    b'8( d, e d) \grace { cs16( } \afterGrace 15/16 cs4)-\slurShapeB (\trill
      { b16 cs } d4-.) |
    b'8( d, e d) \grace { cs16( } \afterGrace 15/16 cs4)-\slurShapeB (\trill
      { b16 cs } d4-.) |
    
    \barNumberCheck 17
    \acciaccatura { a'8 } g16( fs g4.) \acciaccatura { a8 } g16( fs g4.) |
    g4 \grace { g16( a } bf4)(  a8 g f e) |
    \acciaccatura { e8 } d16( cs d4.) \acciaccatura { e8 } d16( cs d4.) |
    d4 \grace { d16( e } f4)(  e8 d c bf) |
    \acciaccatura { bf8 } a16-\slurShapeC ( gs a4.) \acciaccatura { bf8 }
      a16-\slurShapeD ( gs a4.) |
    e'8( a, b! a) \grace { g16( } \afterGrace 15/16 g4)(\trill { fs16 g }
      fs4-.) |
    e'8( a, b a) \grace { g16( } \afterGrace 15/16 g4)(\trill { fs16 g }
      fs4-.) |
    b8( g) g( d')  d( b) b( g') |
    
    \barNumberCheck 25
    g8( d) d( b')  b( g fs e |
    d8 e16 d  cs d e8) e4.(-\tag layout \prallprall -\tag midi \prall d8) |
    \acciaccatura { e8 } d16( cs d4.) \acciaccatura { e8 } d16( cs d4 ds8) |
    \acciaccatura { fs8 } e16( ds e4.) \acciaccatura { fs8 } e16( ds e4 fs8) |
    \acciaccatura { a8 } g16( fs g4.) \acciaccatura { a8 } g16( fs g4) cs8( |
    d8 a fs g  a g fs e) |
    \acciaccatura { e8 } d16( cs d4.) \acciaccatura { e8 } d16( cs d4 ds8) |
    \acciaccatura { fs8 } e16( ds e4.) \acciaccatura { fs8 } e16( ds e4 fs8) |
    
    \barNumberCheck 33
    \acciaccatura { a8 } g16( fs g4.) \acciaccatura { a8 } g16( fs g4)
      cs8-\slurShapeE ( |
    d8 a fs g  a g fs e |
    as8 b g fs  e d cs d |
    a4.~ a32 b cs d) e4.(-\tag layout \prallprall -\tag midi \prall d8 |
    gs8 a) \acciaccatura { g } fs( e  d cs b a |
    as8 b) \acciaccatura { a } g( fs  e d cs d |
    a2) \grace { e'16( } \afterGrace 15/16 e2)-\slurShapeF (\trill { d16 e } |
    d1) |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    d8( fs e g  fs4) d'-. |
    a2-\tag layout \prallprall -\tag midi \prall r4 d-. |
    c4( b) \grace { c16( } \afterGrace 15/16 c2)(\trill { b16 c } |
    b8 d c e  d4) g-. |
    d2-\tag layout \prallprall -\tag midi \prall r4 g-. |
    f4( e) \grace { f16( } \afterGrace 15/16 f2)-\slurShapeG (\trill
      { e16 f } |
    e4) \grace { e16( f } g4)(  f8 e d cs) |
    \acciaccatura { e8 } d16( cs d4.) \acciaccatura { e8 } d16( cs d4.) |
    
    \barNumberCheck 49
    d4 \grace { d16( e } f4)(  e8 d c b) |
    \acciaccatura { b8 } a16-\slurShapeH ( gs a4.) \acciaccatura { b8 }
      a16-\slurShapeI ( gs a4.) |
    a4 \grace { a16( b } c4)-\slurShapeJ (  b8 a g f) |
    \acciaccatura { f8 } e16-\slurShapeK ( ds e4.) \acciaccatura { f8 }
      e16-\slurShapeL ( ds e4.) |
    b'8( e, fs! e) \grace { d16( } \afterGrace 15/16 d4)(\trill { cs16 d }
      cs4-.) |
    b'8( e, fs! e) \grace { d16( } \afterGrace 15/16 d4)(\trill { cs16 d }
      cs4-.) |
    r4 \tuplet 3/2 { cs8( b cs } \tupletOff \tuplet 3/2 { d8 cs d  e d e } |
    \tuplet 3/2 { 
      fs8 e d)  fs( e fs  g fs g  a g a |
      
      \barNumberCheck 57
      b8 a g)  b-\slurShapeM ( a b  c b c  d c d |
      e8 d c)  e( d e  fs! e fs  g fs g |
    }
    a8 d, e d) \grace { c16( } \afterGrace 15/16 c4)-\slurShapeN (\trill
      { b16 c } b4-.) |
    a'8( d, e d) \grace { c16( } \afterGrace 15/16 c4)-\slurShapeN (\trill
      { b16 c } b4-.) |
    \acciaccatura { a'8 } g16( fs g4.) \acciaccatura { a8 } g16( fs g4 gs8) | 
    \acciaccatura { b8 } a16( gs a4.) \acciaccatura { b8 } a16( gs a4 b8) |
    \acciaccatura { d8 } c16( b c4.) \acciaccatura { d8 } c16( b c4) cs8( |
    d8 b g d  b g b d) |
    
    \barNumberCheck 65
    \acciaccatura { a8 } g16-\slurShapeO ( fs g4.) \acciaccatura { a8 }
      g16-\slurShapeP ( fs g4 gs8) | 
    \acciaccatura { b8 } a16-\slurShapeQ ( gs a4.) \acciaccatura { b8 }
      a16-\slurShapeR ( gs a4 b8) |
    \acciaccatura { d8 } c16( b c4.) \acciaccatura { d8 } c16( b c4) fs8( |
    g8 d b c  d c b a |
    ds8 e) \acciaccatura { d } c-\slurShapeS ( b  a g fs g |
    d4.~ d32 e fs g)  a4.(-\tag layout \prallprall -\tag midi \prall g8) |
    g'8( d b c  d c b a |
    ds8 e) \acciaccatura { d } c( b  a g fs g |
    
    \barNumberCheck 73
    d2) \grace { a'16( } \afterGrace 15/16 a2)-\slurShapeT (\trill { g16 a } |
    g1) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R1 |
    g8( b a c  b4) e-.( |
    d4-. b-.) c( d |
    g,4) g,-. r b'-. |
    \osp #'(0 . 2.5) c4( c,) r c'-. |
    \osp #'(0 . 2.5) b4( b,) r b'-. |
    a4( g fs d) |
    \osp #'(0 . 2.5) g4( g,) r g'-. |
    
    \barNumberCheck 9
    \osp #'(0 . 2.5) a4( a,) r a'-. |
    \osp #'(0 . 2.5) b4( b,) r b'-. |
    \osp #'(0 . 2.5) c4( c,) r c'-. |
    d4( d,) r2 |
    r4 fs'-. fs( g-.) |
    r4 fs-. fs( g-.) |
    r4 g-. g( fs-.) |
    r4 g-. g( fs-.) |
    
    \barNumberCheck 17
    \osp #'(0 . 1.5) e4( d cs b | 
    a4 a,) r2 |
    r4 \osp #'(0 . 1.5) bf'( a g |
    f4 f,) r2 |
    r4 f''( e d |
    cs4) cs-. \osp #'(-0.5 . 0) cs( d-.) |
    r4 cs-. \osp #'(-0.5 . 0) cs( d-.) |
    \osp #'(0 . 2.5) g,2( g,) |
    
    \barNumberCheck 25
    \osp #'(0 . 2.5) g'2( g,) |
    \osp #'(0 . 3) a'2( a,) |
    d'4( cs b a |
    g4 fs e d! |
    cs4 b a g |
    fs2) r |
    d''4( cs b a |
    g4 fs e d! |
    
    \barNumberCheck 33
    cs4 b a g |
    fs2) fs'( |
    g2 g,) |
    \osp #'(0 . 3) a'4( a,) a'( g |
    fs2) fs, |
    g'2 g,( |
    a1 |
    d,1) |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    R1 |
    \clef treble d''8( fs e g  fs4) b-. |
    a4( g) fs( d |
    g4 g,) r2 |
    g'8( b a c  b4-.) e-. |
    d4( c) b_( g |
    c4 c,) r2 |
    r4 \osp #'(0 . 1) c'( b a |
    
    \barNumberCheck 49
    gs4 e) r2 |
    r4 \clef bass f( e d |
    c4 c,) r2 |
    r4 c'( b a |
    gs4) gs-. gs( a-.) |
    r4 gs-. gs( a-.) |
    a,4-. g'!( fs e |
    d4) c'!( b a |
    
    \barNumberCheck 57
    g4) f'( e d |
    c4 b a g |
    \override Parentheses.font-size = #-3
    \parenthesize fs4) fs'-. fs( g-.) |
    r4 fs-. fs( g-.) |
    g4( fs e d |
    c4 b a g! |
    fs4 e d c |
    b2) r |
    
    \barNumberCheck 65
    g'4( fs e d |
    c'4 b a g! |
    fs4 e d c |
    b2) b'( |
    c2 c,) |
    d2( c |
    b2) b'( |
    c2 c,) |
    
    \barNumberCheck 73
    d2 ( d, |
    g1) |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\p |
    s1*2 |
    s2.\mf s4\p |
    s1*4 |
    
    \barNumberCheck 9
    s1 |
    \override DynamicLineSpanner.Y-offset = #0.5
    s2. s4\f\> |
    s4 s2.\p |
    s2. s4\mf |
    s1 |
    s1\p |
    s1\mf |
    s1\p |
    
    \barNumberCheck 17
    s1-\tweak Y-offset #1 \f |
    s2 s4.\> s8\! |
    s1\p |
    s1 |
    s1\mf |
    s1 |
    s1\p |
    s1\cresc |
    
    \barNumberCheck 25
    s1\f |
    s2 s4.\>s8\! |
    s4\mf\> s\! s2\p |
    s1\cresc |
    s2.. s8\f |
    s4.\> s8\! s2 |
    s4\mf\> s\! s2\p |
    s1\cresc |
    
    \barNumberCheck 33
    s2.. s8\f |
    s1*3 |
    s4\> s2.\p |
    s1\cresc |
    s1-\tweak Y-offset #-1.5 \mf |
    s1 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s1\p |
    s1 |
    s2 \afterGrace 15/16 s2\< { s16 s\! } |
    s1\mf |
    s2. s4\p |
    s2 \afterGrace 15/16 s2\< { s16 s\! } |
    s4\mf\< s\! s4.\> s8\! |
    s4\p s2.\cresc |
    
    \barNumberCheck 49
    s4\< s2\f\> s8 s\! |
    s4\p s2.-\tweak Y-offset #1 \cresc |
    s4\< s2\f\> s8 s\! |
    s4\p s2.\cresc |
    s1\mf |
    s1\p |
    s4 s\pp s2\cresc
    s1 |
    
    \barNumberCheck 57
    s1*2 |
    s1\f |
    s1\p |
    s4\mf\> s\! s8\p s4.\cresc |
    s1 |
    s2.. s8\f |
    s2\> s\! |
    
    \barNumberCheck 65
    s4\mf\> s\! s8\p s4.\cresc |
    s1 |
    s2.. s8\f |
    s1*3 |
    s2\p s\cresc |
    s4\> s2.\dim |
    
    \barNumberCheck 73
    s1\p |
    s1 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante" 2 = 76
    s1*32 |
    
    \barNumberCheck 33
    s1*6 |
    \set Score.tempoHideNote = ##t
    s2 \tempo 2 = 63 s |
    \tempo 2 = 54 s1 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \tempo 2 = 76
    s1*32 |
    
    \barNumberCheck 73
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s2 \tempo 2 = 63 s |
          \tempo 2 = 54 s1 |
        }
        {
          \tempo 2 = 66 s2 \tempo 2 = 58 s |
          \tempo 2 = 50 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*5 \break
  s1*6 \break
  \grace { s16 } s1*5 \break
  \grace { s8 } s1*5 \break
  s1*5 \break
  \grace { s8 } s1*4 \pageBreak
  
  % page 2
  \grace { s8 } s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*4 \break
  \grace { s8 } s1*4 \pageBreak
  
  % page 3
  s1*4 \break
  s1*4 \break
  \grace { s8 } s1*4 \break
  \grace { s8 } s1*4 \break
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
