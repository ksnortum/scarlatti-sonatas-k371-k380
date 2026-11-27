%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.372"
  source = "https://s9.imslp.org/files/imglnks/usimg/3/34/IMSLP914908-PMLP532763-E4523_7-9-Scarlatti_-_Keyboard_Sonatas,_L.301-315.pdf"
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
slurShapeC = \shape #'((0 . -0.5) (2 . 0) (0 . 0) (0 . -1)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((-1 . -2.5) (0 . 0) (0 . 2) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1.7) (0.3 . 1.5) (0.3 . 0.5) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (1 . 1.5) (0 . -2)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.3)) \etc

%
% Music
%

global = {
  \time 6/8
  \key g \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r8 g''( d)  d-. d-. d-. |
    \stemDown b8( g d'  g) d-. d-. |
    b8( g d'  g) d-. d-. |
    b4. r4 d8-. |
    g4.-\tag layout \prallprall -\tag midi \prall r4 d8-. |
    g4.-\tag layout \prallprall -\tag midi \prall r4 d8-. |
    g4( d8)  e( d c |
    \stemNeutral b8 a b)  e( d c |
    
    \barNumberCheck 9
    b8 a b)  c( b a |
    g8 fs g)  c-\slurShapeA ( b a |
    g8 fs g) \voiceOne \osp #'(0 . -1) <a' c>8( b a |
    \oneVoice g8 fs g) \voiceOne \osp #'(0 . -1) <a c>8( b a |
    \oneVoice g8 fs g)  a-\slurShapeB ( g fs |
    g8 fs g  a g fs |
    g4.) r |
    R2. |
    
    \barNumberCheck 17
    r8 \voiceOne d( d'  c! b) a-. |
    b4-\slurShapeC ( a8 \oneVoice <e g>) <d fs>-. <cs e>-. |
    <d fs>4. r |
    R2. |
    r8 \voiceOne a( a'  g! fs) e-. |
    \override Parentheses.font-size = #-3
    \oneVoice <d fs>8( <\parenthesize cs e>4) r4. |
    r8 \voiceOne a( a'  g fs) e-. |
    \oneVoice <d fs>8( <e g> <fs a>)  q( <g b> <a fs>) |
    
    \barNumberCheck 25
    q8( <e g> <d fs>  e d cs |
    d8) <b g'>( <a fs'>)  <g e'>-. <fs d'>-. <e cs'>-. |
    \voiceOne d'4.-> \oneVoice r |
    r8 <b g'>( <a fs'>)  <g e'>-. <fs d'>-. <e cs'>-. |
    \voiceOne d'4.-> \oneVoice r |
    r8 <d fs>( <e g>  <fs a> <g b> <fs a>) |
    q8-\slurShapeD ( <e g> <d fs>  e d cs |
    d8-.) d'( a  fs d) a-. |
    
    \barNumberCheck 33
    b8( g' e~  e) \acciaccatura { e } \osp #'(-0.5 . 0) d( cs |
    d8-.) d'( a  fs d) a-. |
    \osp #'(-0.5 . 0) b8( g' e~  e) \acciaccatura { e } d( cs |
    d2.) |
  }
  \repeat volta 2 {
    \voiceOne r8 fs4->~ fs8 g( e |
    fs4.~ fs8) g( e |
    fs4.~ fs8) g( e |
    \oneVoice <d fs>8 <e g> <fs a>~  q) <e g>-\slurShapeH ( <ds fs> |
    
    \barNumberCheck 41
    <e g>8 <ds fs> <e g>  <fs a> <e g> <ds fs> |
    <e g>8 <ds fs> <e g>  <fs a> <e g> <ds fs>) |
    \voiceOne gs4.( a4) g8-\slurShapeF ( |
    \oneVoice f8 e d  c b a |
    gs4.)-\insideSlur -\tag layout \prallprall -\tag midi \prall r |
    r8 <e' c'>( <d b'>)  <c a'>-. <b g'!>-. <a f'>-. |
    <gs e'>4. r |
    r8 <c a'>( <b g'!>  <a f'> <gs e'>) <a f'>-. |
    
    \barNumberCheck 49
    <gs e'>4. r |
    r8 <e' c'>( <d b'>)  q( <c a'>) <b g'!>-. |
    <a fs'>4. r |
    r8 <b g'>( <a fs'>  <g e'> <fs d'>) <g e'>-. |
    <fs d'>4. r |
    r8 d'4->~  d8 e4->~ |
    e8 fs4->~  fs8 g4->~ |
    g8 a4->~  a8 b( c |
    
    \barNumberCheck 57
    d8 c b  a g fs |
    g8) <e c'>->( <d b'>)  <c a'>-. <b g'>-. <a fs'>-. |
    \voiceOne g'4.-> \oneVoice r |
    r8 <e c'>->( <d b'>)  <c a'>-. <b g'>-. <a fs'>-. |
    \voiceOne g'4.-> \oneVoice r |
    r8 d'( b  g d) b-. |
    e8( c a~  a) \acciaccatura { a } \osp #'(0 . -1) g( fs |
    g8-.) d''( b  g d) b-. |
    
    \barNumberCheck 65
    e8( c a~  a) \acciaccatura { a } g( fs |
    g2.) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s2.*2 |
    s4. \voiceFour <d'' fs> |
    s4. <d fs> |
    s2.*4 |
    
    \barNumberCheck 17
    s8 d4 e fs8-. |
    g8 d fs s4. |
    s2.*2 |
    s8 a,4( b) cs8-. |
    s2. |
    s8 a4( b) cs8-. |
    s2. |
    
    \barNumberCheck 25
    s2.*2 |
    fs,8-. s4 s4. |
    s2. |
    fs8-. s4 s4. |
    s2.*3 |
    
    \barNumberCheck 33
    s2.*4 |
  }
  \repeat volta 2 {
    \osp #'(-2.5 . -2) d'4( a8 b4 cs8 |
    d8) d( a  b4 cs8 |
    d8) d-\slurShapeI ( a  b4 cs8 |
    \hideNoteHead d8) s4 s4. |
    
    \barNumberCheck 41
    s2.*2 |
    d!8( c b  c d) e |
    s2.*5 |
    
    \barNumberCheck 49
    s2.*8 |
    
    \barNumberCheck 57
    s2.*2 |
    b8 s4 s4. |
    s2. |
    b8 s4 s4. |
    s2.*3 |
    
    \barNumberCheck 65
    s2.*2 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s4. \voiceThree e'8( d c |
    b8 a b)  e( d c |
    b8 a b)  s4. |
    s2. |
    s4. c8( b a |
    b8 a b  c b a) |
    g8( d' g  fs e) d-. |
    c8( e a  g fs) e-. |
    
    \barNumberCheck 17
    fs4. s |
    s2. |
    d,8( a' d  c! b) a-. |
    g8( b e  d cs) b-. |
    cs4. s |
    a,8( e' a  g fs) e-. |
    s2.*2 |
    
    \barNumberCheck 25
    s2.*8 |
    
    \barNumberCheck 33
    s2.*4 |
  }
  \repeat volta 2 {
    s2.*4 |
    
    \barNumberCheck 41
    s2.*4 |
    e8( b' e  d c) b-. |
    c4. s |
    e,8( b' e  d c) b-. |
    c4. s |
    
    \barNumberCheck 49
    e,8( b' e  d c) b-. |
    c4. s |
    d,8( a' d  c b) a-. |
    b4. s |
    d,8( a' d  c b) a-. |
    s2.*3 |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s2.*2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R2.*3 |
    r8 g'( d)  d-. d-. d-. |
    b8( g d'  g) d-. d-. |
    b8( g d'  g) d-. d-. |
    b8( g b) <fs c' d>4._( |
    <g d'>4.) <fs c' d>4._( |
    
    \barNumberCheck 9
    <g d'>4.) \voiceTwo g |
    g4. g |
    g4. \oneVoice <d a' c>( |
    <d g b>4.)  <d a' c>( |
    <d g b>4.) \voiceTwo d |
    d4. d |
    g4.( a4) b8-. |
    c4( a8 b4) cs8-. |
    
    \barNumberCheck 17
    d4. \oneVoice d,( |
    g4. a) |
    \voiceTwo d,4 d8( e4) fs8-. |
    g4( e8 fs4) gs8-. |
    a4. \oneVoice a, |
    \voiceTwo a4 a8( b4) cs8-. |
    \oneVoice <d fs>4._( <a a'> |
    <d a'>4.) <fs, fs'>4._( |
    
    \barNumberCheck 25
    <g g'>4. <a a'> |
    <d, d'>4.) r |
    r8 <b'' g'>( <a fs'>)  <g e'>-. <fs d'>-. <e cs'>-. |
    <fs d'>4.-> r |
    r8 <b g'>( <a fs'>)  <g e'>-. <fs d'>-. <e cs'>-. |
    <fs d'>4.-> fs,( |
    g4. a |
    d,2.) |
    
    \barNumberCheck 33
    g4.( a |
    d,2.) |
    g4.( a |
    d,2.) |
  }
  \repeat volta 2 {
    d'2. |
    d2. |
    d2. |
    <d d'>4 <c! c'!>8-\slurShapeE _( <b b'>4. |
    
    \barNumberCheck 41
    <e b'>4. <b b'> |
    <e b'>4. <b b'> |
    <e b'>4.) <a, a'>_( |
    <d a'>4. f) |
    \voiceTwo e4.( fs!4) gs8-. |
    a4. \oneVoice r |
    \voiceTwo e4 e8( fs!4) gs8-. |
    a4. \oneVoice r |
    
    \barNumberCheck 49
    \voiceTwo e4 e8( fs!4) gs8-. |
    a4. \oneVoice r |
    \voiceTwo d,4 d8( e4) fs8-. |
    g4. \oneVoice r |
    \voiceTwo d4 d8( e4) fs8-. |
    \oneVoice <g b>8-. d'-\slurShapeG ( fs,  e c' d, |
    c8 a' b,  a g' g, |
    fs8 d' e,  d4) c'8( |
    
    \barNumberCheck 57
    b4 c8 d4) d,8-. |
    g4.-> r |
    \clef treble r8 <e'' c'>->( <d b'>)  <c a'>-. <b g'>-. <a fs'>-. |
    <b g'>4.-> r |
    r8 <e c'>->( <d b'>)  <c a'>-. <b g'>-. <a fs'>-. |
    <b g'>4.-> \clef bass b,( |
    c4. a |
    b4.) b( |
    
    \barNumberCheck 65
    c4. d |
    g,2.->) |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s8 s4\p s4. |
    s4.\< s\! |
    s4.\< s\! |
    s8 s4-\tweak Y-offset #2 \cresc s4. |
    s2.*2 |
    s4.\f s\p |
    s2. |
    
    \barNumberCheck 9
    s2.*2 |
    s4. s\f |
    s2. |
    s4. s\mf |
    s2. |
    s2.\cresc |
    s2. |
    
    \barNumberCheck 17
    s2.-\tweak Y-offset #-1.5 \f |
    s2. |
    s2.\mf |
    s2. |
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 25
    s2. |
    s2.^\sempreF |
    s2.*6 |
    
    \barNumberCheck 33
    s2.*4 |
  }
  \repeat volta 2 {
    s2.-\tweak Y-offset #-3 -\tweak extra-offset #'(0 . 2) \p |
    s2.*2 |
    s4.\< s4\mf\> s8\! |
    
    \barNumberCheck 41
    s4.\p s\cresc |
    s2. |
    s2.-\tweak Y-offset #-2 \mf |
    s2.*2 |
    s8 s4\f\> s4. |
    s2.\! |
    s8 s4\mf s4. |
    
    \barNumberCheck 49
    s2. |
    s8 s4\f\> s4. |
    s2.\! |
    s8 s4\mf s4. |
    s2. |
    s8 s4\cresc s4. |
    s2.*2 |
    
    \barNumberCheck 57
    s2.\f |
    s2.*7 |
    
    \barNumberCheck 65
    s2.*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 104
    s2.*32 |
    
    \barNumberCheck 33
    s2.*2 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 96 s4. \tempo 4. = 88 s |
    \tempo 4. = 80 s2. |
  }
  \repeat volta 2 {
    \tempo 4. = 104
    s2.*4 |
    
    \barNumberCheck 41
    s2.*24 |
    
    \barNumberCheck 65
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 96 s4. \tempo 4. = 88 s |
          \tempo 4. = 80 s2. |
        }
        {
          \tempo 4. = 92 s4. \tempo 4. = 80 s |
          \tempo 4. = 60 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*5 \break
  s2.*5 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 2
  s2.*4 \break
  s2.*5 \break
  s2.*5 \break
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
