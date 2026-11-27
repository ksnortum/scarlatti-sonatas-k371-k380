%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in E major"
  opus   = "K.380"
  source = "https://ks15.imslp.org/files/imglnks/usimg/7/7d/IMSLP691879-PMLP297350-keyboard_Sonata_in_E_major,_K.380.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeC = \shape #'((0 . 2.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -1.5)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . 0.5)) \etc
slurShapeF = \shape #'((0 . -1.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . 0.5)) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0.5) (0 . 0.5) (0 . -0.5)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 1) (0 . 1.5) (0 . -2)) \etc
slurShapeM = \shape #'((0 . -0.75) (0 . 0.5) (0 . 0) (0 . 0)) \etc

moveNoteA = \once \override NoteHead.extra-spacing-width = #'(-1 . 0)

%
% Music
%

global = {
  \time 3/4
  \key e \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    b''16.( a32 gs8-.) \voiceOne a4( gs) |
    \oneVoice <b, fs'>4-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall |
    b'16.( a32 gs8-.) \voiceOne a4( gs) |
    \oneVoice <b, fs'>4-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall |
    R2. |
    r4 fs'-.( fs-.) |
    R2. |
    r4 fs-.( fs-.) |
    
    \barNumberCheck 9
    r16 fs( a gs  fs e ds cs  b a gs fs |
    gs8-.) r r4 r |
    r16 fs'( a gs  fs e ds cs  b a gs fs) |
    \voiceOne gs'16.( fs32 e8~ e8 ds4 e8) |
    gs16.( fs32 e8~ e8 ds4 e8) |
    gs16.( fs32 e8~ e8 ds4 e8) |
    gs16.( fs32 e8~ e8 ds4 e8) |
    fs16.( e32 ds8~ ds8 cs4 ds8) |
    
    \barNumberCheck 17
    e16.( ds32 cs8~ cs b as b) |
    \oneVoice \grace { cs32( } b4)-\slurShapeA (\trill as4) r4\fermata |
    <fs cs'>8--(^\aTempo q16-. q-.  q8-. q-.) \voiceOne ds'[( fs]) |
    \oneVoice <fs, cs'>4-\slurShapeB ^( as b |
    <fs cs'>8--)_( q16-. q-.  q8-. q-.) \voiceOne ds'[( fs]) |
    \oneVoice \stemDown cs16( as) as( b)  b( cs) cs( ds)  ds( e) e( fs) |
    fs16( gs) gs( as)  as4(~ as8 b16 gs) |
    gs16( fs b gs) \appoggiatura { gs16^( } fs4~-\insideSlur \prall
      fs8 e16 ds) |
    
    \barNumberCheck 25
    ds16( cs ds e \stemNeutral b4) \afterGrace 15/16 as4-\slurShapeC (\trill
      { gs32 as } |
    b16 cs) cs( ds)  ds( e) e( fs)  gs( fs gs b,) |
    <fs cs'>8--( q16-. q-.  q8-. q-.) \voiceOne ds'[( fs]) |
    \oneVoice <fs, cs'>4-\slurShapeB ^( as b |
    <fs cs'>8--)_( q16-. q-.  q8-. q-.) \voiceOne ds'[( fs]) |
    \oneVoice \stemDown cs16( as) as( b)  b( cs) cs( ds)  ds( e) e( fs) |
    fs16( gs) gs( as)  as4(~ as8 b16 gs) |
    gs16( fs b gs) \appoggiatura { gs16^( } fs4~-\insideSlur \prall fs8 e16 ds) |
    
    \barNumberCheck 33
    ds16( cs ds e b4) \stemNeutral \osp #'(0.5 . -1) \afterGrace 15/16
      as4(\trill { gs32 as } |
    b8) <b ds>16-. q-.  q8-. <ds fs>( <cs e>) <fs, cs'>( |
    <b ds>8) q16-. q-.  q8-. <ds fs>( <cs e>) <fs, cs'>( |
    <b ds>8) b'16-. b-.  b( fs) b-. b-.  b( fs) b-. b-. |
    b16-\slurShapeD ( gs fs e  e ds cs b  cs8.-\insideSlur \trill b32 cs |
    b8) b'16-. b-.  b( fs) b-. b-.  b( fs) b-. b-. |
    b16-\slurShapeD ( gs fs e  e ds cs b  cs8.-\insideSlur \trill b32 cs |
    b2.) |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    b8 fs16-. fs-.  fs8-. fs( gs) e'(~ |
    e8 ds16) ds-.  ds8-. fs4( e8 |
    a,8-.) a'16-. a-.  ds,8-. a'4( gs8~ |
    gs8 fs16 e  fs8 ds) fs( ds) |
    a'8[-\slurShapeE ( fs ds bs]~  bs cs16\prall bs32 cs |
    <gs ds'>8--)( q16-. q-.  q8-. q-.) \voiceOne e'[( gs]) |
    \oneVoice ds4-\slurShapeF ( bs cs8.-\insideSlur \trill bs32 cs |
    <gs ds'>8--)( q16-. q-.  q8-. q-.) \voiceOne e'[( gs]) |
    
    \barNumberCheck 49
    \oneVoice ds8[( bs) ds( bs])  ds( cs16 bs) |
    \voiceOne a'8-. a16-. a-.  a8-. a( bs) bs( |
    \override Parentheses.font-size = #-3
    \oneVoice <\parenthesize cs, cs'>8-.) gs'4( e cs8 |
    ds8 e16 fs  e8 d16 cs) \voiceOne b'4~ |
    b8 d16( cs  b8 a16 gs  a8 gs16 a |
    b8 a16 gs  a8 g16 fs) e'4~ |
    e8 g16( fs  e8 d16 cs  d8 cs16 d |
    e8 d16 cs \oneVoice b8) d,16( b' <cs, as'>4 |
    
    \barNumberCheck 57
    <b b'>8) <b fs'>16-.( q-.  q8-. q-.) \voiceOne gs'[( b]) |
    \oneVoice <b, fs'>4-\slurShapeH ( ds! e |
    <b fs'>8--)( q16-. q-.  q8-. q-.) \voiceOne gs'[( b]) |
    \oneVoice fs16( ds) ds( e)  e( fs) fs( gs)  gs( a) a( b) |
    b16( cs) cs( ds)  ds4(~ ds8 e16 cs) |
    cs16( b e cs) \appoggiatura { cs^( } b4~-\insideSlur \prall b8 a16 gs) |
    gs16( fs gs a  e4) \afterGrace 15/16 ds4-\slurShapeI (\trill { cs32 ds } |
    e16 fs) fs( gs)  gs( a) a( b)  cs( b cs e,) |
    
    \barNumberCheck 65
    <b fs'>8--( q16-. q-.  q8-. q-.) \voiceOne gs'[( b]) |
    \oneVoice <b, fs'>4-\slurShapeH ( ds e |
    <b fs'>8--)( q16-. q-.  q8-. q-.) \voiceOne gs'[( b]) |
    \oneVoice fs16( ds) ds( e)  e( fs) fs( gs)  gs( a) a( b) |
    b16( cs) cs( ds)  ds4(~ ds8 e16 cs) |
    cs16( b e cs) \appoggiatura { cs^( } b4~\prall b8 a16 gs) |
    gs16( fs gs a  e4) \afterGrace 15/16 ds4-\slurShapeJ (\trill { cs32 ds } |
    e8) <e gs>16-. q-.  q8-. <gs b>( <fs a>) <b, fs'>( |
    
    \barNumberCheck 73
    <e gs>8) q16-. q-.  q8-. <gs b>( <fs a>) <b, fs'>( |
    <e gs>8) e'16-. e-.  e( b) e-. e-.  e( b) e-. e-. |
    e16-\slurShapeK ( cs b a  a gs fs e  fs8.-\insideSlur \trill e32 fs |
    e8) e'16-. e-.  e( b) e-. e-.  e( b) e-. e-. |
    e16-\slurShapeL ( cs b a  a gs fs e \afterGrace 15/16 
      fs4-\insideSlur \trill { e32 fs } |
    e2.) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4 \voiceFour fs''8( ds e b) |
    s2. |
    s4 fs'8( ds e b) |
    s2.*5 |
    
    \barNumberCheck 9
    s2.*3 |
    gs2. |
    as2. |
    b2. |
    R2. |
    b2. |
    
    \barNumberCheck 17
    R2. |
    s2. |
    s2 <fs b>4 |
    s2. |
    s2 <fs b>4 |
    s2.*3 |
    
    \barNumberCheck 25
    s2.*2 |
    s2 <fs b>4 |
    s2. |
    s2 <fs b>4 |
    s2.*3 |
    
    \barNumberCheck 33
    s2.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s2.*5 |
    s2 <gs cs>4 |
    s2. |
    s2 <gs cs>4 |
    
    \barNumberCheck 49
    s2. |
    bs4-.( bs-. bs-.) |
    s2. |
    s2 d8-\slurShapeG ( cs16 d |
    cs2) cs4 |
    d4 cs g'8( fs16 g |
    fs2) fs4 |
    g4 s2 |
    
    \barNumberCheck 57
    s2 <b, e>4 |
    s2. |
    s2 <b e>4 |
    s2.*5 |
    
    \barNumberCheck 65
    s2 <b e>4 |
    s2. 
    s2 <b e>4 |
    s2.*5 |
    
    \barNumberCheck 73
    s2.*6 |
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
    s2.*4 |
    s4 \voiceThree a'4( gs) |
    s2. |
    s4 a4( gs) |
    s2. |
    
    \barNumberCheck 9
    s2.*8 |
    
    \barNumberCheck 17
    s2.*3 |
    s2 ds8( fs) |
    s2.*4 |
    
    \barNumberCheck 25
    s2.*3 |
    s2 ds8( fs) |
    s2.*4 |
    
    \barNumberCheck 33
    s2.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \clef treble b4\rest ds,( e) |
    <fs a>2 <gs b>4 |
    s2.*4 |
    s2 \clef bass e8( gs) |
    s2. |
    
    \barNumberCheck 49
    s2.*8 |
    
    \barNumberCheck 57
    s2. |
    s2 \clef treble gs8( b) |
    s2.*6 |
    
    \barNumberCheck 65
    s2. |
    s2 gs8( b) |
    s2.*6 |
    
    \barNumberCheck 73
    s2.*6 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R2.*4 |
    \clef treble b'16.( a32 gs8-.) \voiceTwo fs8( ds e b) |
    \oneVoice <b fs'>4-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall |
    b'16.( a32 gs8-.) \voiceTwo fs8( ds e b) |
    \oneVoice <b fs'>4-\tag layout \prallprall -\tag midi \prall
      q-\tag layout \prallprall -\tag midi \prall 
      q-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 9
    \clef bass b,2. |
    e16-. e'-\slurShapeM ( gs fs  e ds cs b  a gs fs e |
    ds4) ds-.( ds-.) |
    \addStaccato {
      <e b' e>4( q q) |
      <fs cs' e>4( q q) |
      <gs b e>4( q q) |
      <as cs e>4( q q) |
      <b, fs' b>4( q q) |
      
      \barNumberCheck 17
      <e e'>4( <e cs'> <es b' cs>) |
      <fs cs'>4( fs,) r4\fermata |
      fs4( fs fs) |
    }
    <fs' cs'>8--( q16-. q-.  q8-. q-.) \voiceTwo fs4 |
    \addStaccato {
      \oneVoice fs,4( fs fs) |
      <fs' cs'>4( q q) |
      <e as cs>4( q q) |
      <ds fs b>4( q q) |
    }
    
    \barNumberCheck 25
    <e b' e>4-.( <fs b ds>-.) \set doubleSlurs = ##t <fs cs'>4( |
    <gs b>4) \set doubleSlurs = ##fq-.( <e b'>-.) |
    fs,4-.( fs-. fs-.) |
    <fs' cs'>8--( q16-. q-.  q8-. q-.) \voiceTwo fs4 |
    \addStaccato {
      \oneVoice fs,4( fs fs) |
      <fs' cs'>4( q q) |
      <e as cs>4( q q) |
      <ds fs b>4( q q) |
    }
    
    \barNumberCheck 33
    <e b' e>4-.( <fs b ds>-.) \osp #'(0 . 2.5) <fs cs'>( |
    b,4-.)( b-.) fs( |
    b4-. b-.) fs( |
    b4) b'-.( <ds, b'>-.) |
    <e b' e>-.( <fs b ds>-.) <fs cs'>( |
    b4) b,( ds |
    e4 fs) fs,( |
    <b, b'>2.) \clefAfterBarAtBreak \clef treble  |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \voiceTwo b''2 b4 |
    b4-.( b-.) b-. |
    \oneVoice <b fs'>4 q <b e gs b> |
    <b fs'>4 q-.( q-.) |
    \clefThenBarAtBreak
    \addStaccato {
      \clef bass <a ds fs> <a cs ds fs>\arpeggio q\arpeggio |
      <gs, gs'>4( q q) |
    }
    <gs' ds'>8--( q16-. q-.  q8-. q-.) \voiceTwo gs4 |
    \addStaccato {
      \oneVoice <gs, gs'>4( q q) |
      
      \barNumberCheck 49
      <gs' ds'>4( q q) |
      <fs ds'>4( q q) |
      <e cs' e>4( q) <a e'>( |
    }
    <fs fs'>4-. <gs e'>-.) <fs d'>( |
    <es cs'>4) q_( <fs cs'>) |
    <b fs' b>4-.( <cs fs a>-.) <b e g>( |
    <as e' fs>4) q_( <b d fs>) |
    <e, b' e>4-.( <fs b d>-.) <fs cs' e> |
    
    \barNumberCheck 57
    b,,4-.( b-. b-.) |
    \clef treble <b'' fs'>8--( q16-. q-.  q8-. q-.) \voiceTwo b4 |
    \clef bass \oneVoice b,,4-.( b-. b-.) |
    \addStaccato {
      <b'' fs'>4( q q) |
      <a ds fs>4( q q) |
      <gs b e>4( q q) |
    }
    <a e' a>4-.( <b e gs>-.) <b fs'>( |
    e4) e( a,) |
    
    \barNumberCheck 65
    b,,4-.( b-. b-.) |
    \clef treble <b'' fs'>8--( q16-. q-.  q8-. q-.) \voiceTwo b4 |
    \clef bass \oneVoice b,,4-.( b-. b-.) |
    \addStaccato {
      <b'' fs'>4( q q) |
      <a ds fs>4( q q) |
      <gs b e>4( q q) |
    }
    <a e' a>4-.( <b e gs>-.) <b fs'> |
    <e,, e'>4-.( q-.) <b b'> |
    
    \barNumberCheck 73
    <e e'>4-.( q-.) <b b'> |
    <e e'>4 e'( gs |
    a4 b b, |
    e4) e,( gs |
    a4 b b, |
    e2.) |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  % TODO remove
  \override TextScript.Y-offset = #-0.5
  % \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\mf |
    s2. |
    s2.\p |
    s2. |
    \override DynamicLineSpanner.Y-offset = #1
    s2.\mf |
    s2. |
    s2.\p |
    s2. |
    
    \barNumberCheck 9
    s2\mf s8.\> s16\! |
    s16\p s-\tweak Y-offset #1 \mf-\tweak Y-offset #1.5 \> s8 s8. s16\! s4 |
    s2.\p |
    s4\> s2\! |
    s4\> s2\! |
    s4\> s2\! |
    s2.\p |
    s4\> s2\! |
    
    \barNumberCheck 17
    s2-\tweak Y-offset #0 \p s4-\tweak Y-offset #0.5 ^\rall |
    s2. |
    s2.-\tweak Y-offset #-2 \p |
    s2.*2 |
    s4 s2-\tweak Y-offset #-0.5 \pocoCresc |
    s4 s4.\mf\> s8\p |
    s2. |
    
    \barNumberCheck 25
    s2. |
    s4 s8.\< s16\! s8.\> s16\! |
    s2.-\tweak Y-offset #-2 \p |
    s2.*2 |
    s4 s2-\tweak Y-offset #-0.5 \pocoCresc |
    s4 s4.\mf\> s8\p |
    s2. |
    
    \barNumberCheck 33
    s2.*3 |
    s4 s4..\< s16\! |
    s2-\tweak Y-offset #1 \mf s8..\> s32\! |
    s8 s8\pp\< s4.. s16\! |
    s2\p s4-\tweak Y-offset #-1 \> |
    s2.-\tweak X-offset #0 -\tweak Y-offset #-1.5 \pp |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \override DynamicLineSpanner.Y-offset = #0
    s2\p s8 s\f\> |
    s8 s4\p s4.-\tag layout \sf -\tag midi \f \> |
    s8 s4\p s4-\tag layout \sf -\tag midi \f \> s8\! |
    s2 s8\< s\! |
    s2.\mf |
    s2. |
    s2.\p |
    s2.-\tweak Y-offset #-2.5 \mf |
    
    \barNumberCheck 49
    s2\p s8.\< s16\! |
    s2-\tweak Y-offset #-1.5 \mf s4\< |
    s4.-\tweak X-offset #0.5 \f s\dim |
    s4 s4\> s\f |
    s8 s\p s2 |
    s2 s4\f |
    s8 s\p s2 |
    s4 s\< s\mf |
    
    \barNumberCheck 57
    s2.-\tweak Y-offset #-2 \p |
    s2.*2 |
    s4 s2\pocoCresc |
    s4 s4.\f\> s8\p |
    s2.*2 |
    s4 s8.\< s16\! s8.\> s16\! |
    
    \barNumberCheck 65
    s2.-\tweak Y-offset #-1.5 \p |
    s2.*2 |
    s4 s2\pocoCresc |
    s4 s4.\f\> s8\p 
    s2.*3 |
    
    \barNumberCheck 73
    s2. |
    s8 s-\tweak Y-offset #0.5 \< s4.. s16\! |
    s2\mf s4\> |
    s8 s\pp\< s4.. s16\! |
    s2\p s4\> |
    s2.-\tweak X-offset #0 \pp |
  }
}

pedal = {
  \repeat volta 2 {
    s2. |
    s2.\sd <>\su |
    s2. |
    s2.\sd <>\su |
    s2. |
    s2.-\tweak Y-offset #-1.5 \sd <>\su |
    s2. |
    s2.-\tweak Y-offset #-1.5 \sd <>\su |
    
    \barNumberCheck 9
    s2.*3 |
    s4\sd s2-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s2-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s2-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s2-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s2-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 17
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s2\su |
    s2.*6 |
    
    \barNumberCheck 25
    s2.*8 |
    
    \barNumberCheck 33
    s2.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s2.*32 |
    
    \barNumberCheck 73
    s2.*6 |
  }
}

tempi = {
  % Source has no tempo marking
  \repeat volta 2 {
    \tempo "Andante" 4 = 104
    s2.*16 |
    
    \barNumberCheck 17
    \set Score.tempoHideNote = ##t
    s2 \tempo 4 = 96 s4 |
    \tempo 4 = 88 s4 \tempo 4 = 80 s \tempo 4 = 40 s |
    \tempo 4 = 104
    s2.*6 |
    
    \barNumberCheck 25
    s2.*8 |
    
    \barNumberCheck 33
    s2.*6 |
    \tempo 4 = 96 s4 \tempo 4 = 88 s \tempo 4 = 80 s |
    \tempo 4 = 72 s2. |
  }
  \repeat volta 2 {
    \tempo 4 = 104
    \barNumberCheck 41
    s2.*32 |
    
    \barNumberCheck 73
    s2.*4 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 96 s4 \tempo 4 = 88 s \tempo 4 = 80 s |
          \tempo 4 = 72 s2. |
        }
        {
          \tempo 4 = 92 s4 \tempo 4 = 80 s \tempo 4 = 69 s |
          \tempo 4 = 58 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*4 \break
  s2.*4 \break
  s2.*3 \break
  s2.*4 \break
  s2.*5 \pageBreak
  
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
  s2.*3 \break
  s2.*4 \pageBreak
  
  % page 4
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*3 \break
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
