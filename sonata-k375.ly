%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.375"
  source = "https://s9.imslp.org/files/imglnks/usimg/e/e1/IMSLP914193-PMLP533486-E4528_42-43-Scarlatti_-_Keyboard_Sonatas,_L.378-393.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . -0.5) (0 . -1))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 6/8
  \key g \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \addStaccato {
      r8 g'' d  b b d |
      b8 b d  b b d |
    }
    b4-. d8-. g4( d8) |
    g4( d8) g4( d8) |
    \addStaccato {
      g8 b d,  e a fs |
      g8 d e  \stemDown a, a c |
      b8 b e  a, a c |
      b8 b g'  fs fs a |
      
      \barNumberCheck 9
      d,8 d g  fs fs a |
      d,8 d b'  e, e g |
      fs8 fs a  cs, cs e |
      a,8 a d  \stemNeutral e, e g |
      fs8 fs a  a a cs |
      a8 a d  a a e' |
      a,8 a fs'  a, a g' |
      fs8 fs a  e e a |
    }
    
    \barNumberCheck 17
    d,8-. d-. fs-. << { e8-. e-. fs-. } \\ { d4. } >> |
    << { e8-. e-. fs-.  e-. e-. fs-. } \\ { cs4. d } >> |
    << { e8-. e-. e-. } \\ { cs4. } >> cs'8-. cs-. cs-. |
    d8( a) g-.  fs-. g-. e-. |
    d8-. d-. fs-. << { e8-. e-. fs-. } \\ { d4. } >> |
    << { e8-. e-. fs-.  e-. e-. fs-. } \\ { cs4. d } >> |
    << { e8-. e-. e-. } \\ { cs4. } >> cs'8-. cs-. cs-. |
    d8( a) g-.  fs-. g-. e-. |
    
    \barNumberCheck 25
    d4.\prall d\prall |
    d4.\prall e\prall |
    e4.\prall a8( a,) g'-. |
    fs8( e) fs-.  e8( d) e-. |
    d4.\prall d\prall |
    d4.\prall e\prall |
    e4.\prall a8( a,) g'-. |
    fs8(\prall e) fs-.  e8(\prall d) e-. |
    
    \barNumberCheck 33
    d8(\prall cs) d-.  e(\prall d) e-. |
    d8(\prall cs) d-.  e(\prall d) e-. |
    d2.-\tag layout \prallprall -\tag midi \prall |
  }
  \repeat volta 2 {
    \addStaccato {
      r8 a' f  d d f |
      bf, bf d  a a g' |
      f a f  d d f |
      bf, bf d  a a g' |
      f8 f a  f f d' |
      
      \barNumberCheck 41
      f,8 f d'  f, f d' |
      f,8 af g  f ef d |
      c8 c ef  c c c' |
      c,8 c c'  c, c c' |
      c,8 ef d  c bf a! |
      g8 g bf  g g bf |
      a8 a a  a a a |
      a8 a b!  a a b |
      
      \barNumberCheck 49
      a8 a b  a a b |
      a8 a a  fs' fs fs |
    }
    g8( d) c-.  b-. c-. a-. |
    g8-. g-. b-. << { a8 -. a-. b-. } \\ { g4. } >> |
    << { a8-. a-. b-.  a-. a-. b-. } \\ { fs4. g } >> |
    << { a8-. a-. a-. } \\ { fs4. } >> fs'8-. fs-. fs-. |
    g8( d) c-.  b-. c-. a-. |
    g4.\prall g\prall |
    
    \barNumberCheck 57
    g4.\prall a\prall |
    a4.\prall d8( d,) c'-. |
    b8( a) b-.  a( g) a-. |
    g4.\prall g\prall |
    g4.\prall a\prall |
    a4.\prall d'8( d,) c'-. |
    b8(\prall a) b-.  a(\prall g) a-. |
    g8(\prall fs) g-.  a(\prall g) a-. |
    
    \barNumberCheck 65
    g8(\prall fs) g-.  a(\prall g) a-. |
    g8( d) c-.  b-. c-. a-. |
    g2.-\tag layout \prallprall -\tag midi \prall |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    g'4. g |
    g4. g |
    \addStaccato {
      r8 g d  b b d |
      b8 b d  b b d |
    }
    b4 b8-. c4 a8-. |
    b4 c8-. d4 fs8-. |
    g4 c,8-. d4 fs8-. |
    g4 e8-. d4 c8-. |
    
    \barNumberCheck 9
    b4 e8-. d4 c8-. |
    b4 g8-. cs4 a8-. |
    d4 d,8-. a'4 g8-. |
    fs4 d8-. cs4 a8-. |
    d4 d'8-. cs4 a8-. |
    fs4 d8-. cs4 a8-. |
    fs'4 d8-. cs4 a8-. |
    d4 fs8-. g4 a8-. |
    
    \barNumberCheck 17
    fs4 fs8-. gs4 gs8-. |
    a4 a8-. gs4 gs8-. |
    a4 a8-. g!4 g8-. |
    fs4 g8-. a4 a,8-. |
    d4 fs8-. gs4 gs8-. |
    a4 a8-. gs4 gs8-. |
    a4 a8-. g!4 g8-. |
    fs4 g8-. a4 a,8-. |
    
    \barNumberCheck 25
    \addStaccato {
      d'8 d fs  b, b d |
      g,8 g b  e, e g |
    }
    cs,8-. cs-. e-.  a,4 cs8-. |
    d4 fs8-. g4 a8-. |
    \addStaccato {
      d8 d fs  b, b d |
      g,8 g b  e, e g |
    }
    cs,8-. cs-. e-.  a,4 cs8-. |
    d4 fs8-. g4 a8-. |
    
    \barNumberCheck 33
    fs4 d8-. g4 a8-. |
    fs4 d8-. g,4 a8-. |
    d,2.-> |
  }
  \repeat volta 2 {
    d''4.-\slurShapeA ( f |
    g4. cs, |
    d4. f |
    g4. cs, |
    d4. c! |
    
    \barNumberCheck 41
    b!4. a |
    g4.) g-\slurShapeB ( |
    af4. g |
    f4. ef |
    d4. d' |
    ef4. d |
    <c) g'>4. <cs g'>( |
    <d fs>4. <cs g'>4. |
    
    \barNumberCheck 49
    <d fs>4. <cs g'>4. |
    <d fs>4.) c!4.( |
    b4) c8-. d4 d,8-. |
    g4 d'8-. cs4 cs8-. |
    d4 d8-. cs4 cs8-. |
    d4 d8-. c!4 c8-. |
    b4 c8-. d4 d,8-. |
    \addStaccato {
      g8 g b  e, e g |
      
      \barNumberCheck 57
      c,8 c e  a, a c |
    }
    fs,8-. fs a d,4.( |
    g4) b8-. c4 d8-. |
    \addStaccato {
      g8 g b  e, e g |
      c,8 c e  a, a c |
    }
    fs,8-. fs a d,4.( |
    g4) b8-. c4 d8-. |
    b4 e8-. c4 d8-. |
    
    \barNumberCheck 65
    b4 e8-. c4 d8-. |
    b4-. c8-. d4 d,8-. |
    g2.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.-\tweak Y-offset #0.5 \p |
    s2. |
    s4. s4\> s8\! |
    s4\> s8\! s4\> s8\! |
    s2.\p |
    s2. |
    s2.\cresc |
    s2. |
    
    \barNumberCheck 9
    s2. |
    s2.\f |
    s2.*2 |
    s8 s4\p s4.\cresc |
    s2.*2 |
    s2.\f |
    
    \barNumberCheck 17
    s2.*4 |
    \override DynamicLineSpanner.Y-offset = #0.5
    s4. s\p |
    s2.\cresc |
    s4. s\f |
    s2. |
    
    \barNumberCheck 25
    s2.*4 |
    s2.\p |
    s2. |
    s4. s-\tweak Y-offset #-1 \cresc |
    s2. |
    
    \barNumberCheck 33
    s2.\f |
    s2.*2 |
  }
  \repeat volta 2 {
    s2.\p |
    s2.*3 |
    s2.\cresc |
    
    \barNumberCheck 41
    s2. |
    s2.\f |
    s8 s4\p s4.\cresc |
    s2. |
    s2.-\tweak Y-offset #0 \f |
    s8 s4\p s4. |
    s2. |
    s2.\cresc |
    
    \barNumberCheck 49
    s2. |
    s4. s-\tweak Y-offset #-1.5 \f |
    s2.*6 |
    
    \barNumberCheck 57
    s2.*3 |
    s4.\p s\cresc |
    s2. |
    s4. s\f |
    s2.*2 |
    
    \barNumberCheck 65
    s2.*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 120
    s2.*32 |
    
    \barNumberCheck 33 |
    s2. |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 108 s4. \tempo 4. = 100 s |
    \tempo 4. = 88 s2. |
  }
  \repeat volta 2 {
    \tempo 4. = 120
    s2.*5 |
    
    \barNumberCheck 41
    s2.*24 |
    
    \barNumberCheck 65
    s2. |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 108 s4. \tempo 4. = 100 s |
          \tempo 4. = 88 s2. |
        }
        {
          \tempo 4. = 104 s4. \tempo 4. = 88 s |
          \tempo 4. = 60 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*6 \break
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
