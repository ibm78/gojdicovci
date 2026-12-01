\version "2.24.3"
\language "english"
% Profil Gojdič, 2026-12-01; absolútne výšky, číslovanie podľa predlohy.
% Pracovné MIDI tempo: štvrťová = 80 (predloha neuvádza metronóm).
#(set-global-staff-size 16)
\header {
  title = "Иже Херувимы"
  subtitle = "Iže Cheruvimy"
  subsubtitle = "Херувимская песнь № 3"
  composer = "Наталия Рогожкина / Natalia Rogožkina"
  tagline = ##f
}
\paper {
  #(set-paper-size "a4")
  top-margin = 5\mm
  bottom-margin = 12\mm
  left-margin = 14\mm
  right-margin = 14\mm
  page-count = 3
  ragged-last = ##f
  ragged-bottom = ##f
  ragged-last-bottom = ##f
  markup-system-spacing = #'((basic-distance . 8) (minimum-distance . 6) (padding . 2))
  system-system-spacing = #'((basic-distance . 16) (minimum-distance . 12) (padding . 2) (stretchability . 8))
  last-bottom-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 5))
  oddFooterMarkup = \markup \fill-line {
    \fontsize #-2 "Gréckokatolícky chrámový zbor bl. P.P.Gojdiča"
    \fromproperty #'page:page-number-string
  }
  evenFooterMarkup = \oddFooterMarkup
}
global = { \key c \major \time 4/4 \numericTimeSignature \autoBeamOff }

musicS = { \global
  a'2( b'4) e''4 | % T1
  b'2 e'2 | % T2
  a'2( e'2) | % T3
  f'1 | % T4
  e'2 a'2 | % T5
  b'2 a'4( b'4) | % T6
  g'2( f'2) | % T7
  e'2( g'2) | % T8
  a'2 b'4( c''4) | % T9
  b'2( g'2) | % T10
  a'1 | % T11
  a'2( b'4) e''4 | % T12
  b'2 e'2 | % T13
  a'2 e'2 | % T14
  f'1 | % T15
  e'2 e'2 | % T16
  g'2 f'4( g'4) | % T17
  e'2 d'2 | % T18
  e'2( g'2) | % T19
  f'2 g'2 | % T20
  a'2 b'4( c''4) | % T21
  d''2 b'2 | % T22
  a'1 | % T23
  a'2 a'2 | % T24
  b'2 b'4( e''4) | % T25
  b'2( c''2) | % T26
  d''1 | % T27
  f''2 e''4( b'4) | % T28
  c''1 | % T29
  d''2 c''2 | % T30
  c''2 c''4( b'4) | % T31
  a'2( g'2) | % T32
  g'4( f'4) e'4( d'4) | % T33
  e'1 | % T34
  g'1 | % T35
  a'1~ | % T36
  a'1 | % T37
  a'2 b'4 e''4 | % T38
  b'2 e'2 | % T39
  a'2( b'2) | % T40
  f'1 | % T41
  e'2( a'2) | % T42
  b'2 a'4( b'4) | % T43
  e''1 | % T44
  d''2 b'2 | % T45
  c''2 d''4 b'4 | % T46
  a'2 b'2 | % T47
  a'1 | % T48
  f'2 f'2 | % T49
  g'1 | % T50
  b'1 | % T51
  a'1~ | % T52
  a'1 | \bar "||" % T53
  a'1( | % T54
  b'2 g'2) | % T55
  a'1 | \bar "||" % T56
  a'2 a'2 | % T57
  b'2 c''2 | % T58
  b'2( c''2 | % T59
  d''1) | % T60
  f''2 e''4( b'4) | % T61
  c''2 c''2 | % T62
  d''2 c''2 | % T63
  c''2 c''4( b'4) | % T64
  a'2 g'2 | % T65
  a'2 a'2 | % T66
  c''2 b'4( c''4) | % T67
  d''2 b'2 | % T68
  a'2 a'2~ | % T69
  a'1 | % T70
  a'2 b'4( e''4) | % T71
  b'2( e'2) | % T72
  a'2( b'2) | % T73
  f'1 | % T74
  e'2 a'2 | % T75
  b'2 a'4( b'4) | % T76
  e''1 | % T77
  d''2 b'2 | % T78
  c''2( d''4 b'4 | % T79
  g'2) a'2 | % T80
  a'1 | \bar "|." % T81
}
musicA = { \global
  e'2. e'4 | % T1
  e'2 e'2 | % T2
  e'1 | % T3
  d'1 | % T4
  d'2 e'2 | % T5
  e'2 d'4( e'4) | % T6
  e'2( d'2) | % T7
  c'1 | % T8
  f'2 e'2 | % T9
  d'1 | % T10
  e'1 | % T11
  e'2. e'4 | % T12
  e'2 e'2 | % T13
  e'2 e'2 | % T14
  d'1 | % T15
  d'2 e'2 | % T16
  e'2 d'4( e'4) | % T17
  e'2 d'2 | % T18
  c'1 | % T19
  f'2 f'2 | % T20
  f'2 f'2 | % T21
  f'2 g'2 | % T22
  e'1 | % T23
  a'4( g'4) f'4( e'4) | % T24
  b'4( a'4) g'2 | % T25
  a'1 | % T26
  a'1 | % T27
  a'2 gs'2 | % T28
  a'1 | % T29
  f'4( g'4) a'4( b'4) | % T30
  c''4( b'4) a'4( g'4) | % T31
  f'1 | % T32
  d'2 c'4( b4) | % T33
  c'1 | % T34
  d'1 | % T35
  e'1~ | % T36
  e'1 | % T37
  e'2 e'4 e'4 | % T38
  e'2 e'2 | % T39
  e'1 | % T40
  d'1 | % T41
  d'2( e'2) | % T42
  e'2 d'4( e'4) | % T43
  e'2( f'2) | % T44
  f'2 f'2 | % T45
  e'2 e'4 e'4 | % T46
  d'2 d'2 | % T47
  f'1 | % T48
  f'2 e'2 | % T49
  d'2( e'2) | % T50
  f'2( g'2) | % T51
  e'1~ | % T52
  e'1 | \bar "||" % T53
  e'1( | % T54
  d'1) | % T55
  e'1 | \bar "||" % T56
  a'4( g'4) f'4( e'4) | % T57
  b'4( a'4) g'2 | % T58
  a'1~ | % T59
  a'1 | % T60
  a'2 gs'2 | % T61
  a'2 a'2 | % T62
  f'4( g'4) a'4( b'4) | % T63
  c''4( b'4) a'4( g'4) | % T64
  f'2 f'2 | % T65
  a'4( g'4) f'4( e'4) | % T66
  f'2 f'2 | % T67
  f'2 d'2 | % T68
  e'2 e'2~ | % T69
  e'1 | % T70
  e'2 e'2 | % T71
  e'1 | % T72
  e'1 | % T73
  d'1 | % T74
  d'2 e'2 | % T75
  e'2 d'4( e'4) | % T76
  e'2( f'2) | % T77
  f'2 f'2 | % T78
  e'1( | % T79
  d'2) d'2 | % T80
  e'1 | \bar "|." % T81
}
musicT = { \global
  c'2. c'4 | % T1
  c'2 c'2 | % T2
  c'1 | % T3
  a2( b2) | % T4
  a2 a2 | % T5
  b2 b2 | % T6
  g1 | % T7
  a1 | % T8
  a2 a2 | % T9
  a2( b2) | % T10
  c'1 | % T11
  c'2. c'4 | % T12
  c'2 c'2 | % T13
  c'2 c'2 | % T14
  a2( b2) | % T15
  a2 a2 | % T16
  b2 a4( b4) | % T17
  g2 g2 | % T18
  a1 | % T19
  a2 a2 | % T20
  a2 a2 | % T21
  b2 d'2 | % T22
  c'1 | % T23
  <c' e'>2 <c' e'>2 | % T24
  <b d'>2 <b e'>2 | % T25
  f'2( e'2) | % T26
  f'1 | % T27
  <b d'>2 b2 | % T28
  c'1 | % T29
  a4( b4) c'4 d'4 | % T30
  e'2 b2 | % T31
  <a c'>1 | % T32
  b2 g2 | % T33
  a1 | % T34
  b1 | % T35
  c'1~ | % T36
  c'1 | % T37
  <a c'>2 <a c'>4 <a c'>4 | % T38
  c'2 c'2 | % T39
  c'1 | % T40
  a2( b2) | % T41
  a1 | % T42
  b2 b2 | % T43
  g1 | % T44
  a2 a2 | % T45
  a2 a4 a4 | % T46
  a2 b2 | % T47
  c'1 | % T48
  a2 a2 | % T49
  b1 | % T50
  b2 d'2 | % T51
  c'1~ | % T52
  c'1 | \bar "||" % T53
  c'1( | % T54
  d'2 b2) | % T55
  c'1 | \bar "||" % T56
  <c' e'>2 <c' e'>2 | % T57
  <b e'>2 <c' e'>2 | % T58
  d'2( e'2 | % T59
  f'1) | % T60
  <b d'>2 b2 | % T61
  c'2 c'2 | % T62
  a4( b4) c'4( d'4) | % T63
  e'2 e'4 b4 | % T64
  <a c'>2 b2 | % T65
  c'2 c'2 | % T66
  a2 b2 | % T67
  b2 g2 | % T68
  a2 a2~ | % T69
  a1 | % T70
  <a c'>2 <a c'>2 | % T71
  c'1 | % T72
  c'1 | % T73
  a2( b2) | % T74
  a2 a2 | % T75
  <g b>2 <f b>2 | % T76
  c'1 | % T77
  a2 a2 | % T78
  a1~ | % T79
  a2 b2 | % T80
  c'1 | \bar "|." % T81
}
musicB = { \global
  a2. a4 | % T1
  g2 g2 | % T2
  f2.( e4) | % T3
  d1 | % T4
  c2 c2 | % T5
  g,2 g,2 | % T6
  c2( b,2) | % T7
  a,1 | % T8
  d2 c2 | % T9
  g,1 | % T10
  a,1 | % T11
  a2. a4 | % T12
  g2 g2 | % T13
  f2 e2 | % T14
  d1 | % T15
  c2 c2 | % T16
  g,2 g,2 | % T17
  c2 b,2 | % T18
  a,1 | % T19
  d2 d2 | % T20
  c2 c2 | % T21
  g,2 g,2 | % T22
  a,1 | % T23
  a,2 a,2 | % T24
  g,2 g,2 | % T25
  <f, a>1 | % T26
  <d a>1 | % T27
  b,2 e2 | % T28
  f2( f,2) | % T29
  d2 d2 | % T30
  a,2 g,2 | % T31
  f,1 | % T32
  g,2 g,2 | % T33
  a,1 | % T34
  g,1 | % T35
  a,1~ | % T36
  a,1 | % T37
  a,2 a,4 a,4 | % T38
  <g, g>2 <g, g>2 | % T39
  <f, f>1 | % T40
  d1 | % T41
  c1 | % T42
  g,2 g,2 | % T43
  c2( b,2) | % T44
  d2 d2 | % T45
  a,2 a,4 g,4 | % T46
  f,2 g,2 | % T47
  f,1 | % T48
  d2 d2 | % T49
  g,1 | % T50
  g,1 | % T51
  a,1~ | % T52
  a,1 | \bar "||" % T53
  a,1( | % T54
  g,1) | % T55
  a,1 | \bar "||" % T56
  a2 a2 | % T57
  g2 g2 | % T58
  f1( | % T59
  <d a>1) | % T60
  b,2 e2 | % T61
  f2 f,2 | % T62
  d2 d2 | % T63
  a,2 g,4 g,4 | % T64
  f,2 g,2 | % T65
  a,2 g,2 | % T66
  d2 d2 | % T67
  g,2 g,2 | % T68
  a,2 a,2~ | % T69
  a,1 | % T70
  a,2 a,2 | % T71
  <g, g>1 | % T72
  <f, f>1 | % T73
  d1 | % T74
  c2 c2 | % T75
  g,2 g,2 | % T76
  <c g>2( <b, g>2) | % T77
  d2 d2 | % T78
  a,2( g,2 | % T79
  f,2) g,2 | % T80
  a,1 | \bar "|." % T81
}
midiTOne = { \global
  c'2. c'4 | % T1
  c'2 c'2 | % T2
  c'1 | % T3
  a2( b2) | % T4
  a2 a2 | % T5
  b2 b2 | % T6
  g1 | % T7
  a1 | % T8
  a2 a2 | % T9
  a2( b2) | % T10
  c'1 | % T11
  c'2. c'4 | % T12
  c'2 c'2 | % T13
  c'2 c'2 | % T14
  a2( b2) | % T15
  a2 a2 | % T16
  b2 a4( b4) | % T17
  g2 g2 | % T18
  a1 | % T19
  a2 a2 | % T20
  a2 a2 | % T21
  b2 d'2 | % T22
  c'1 | % T23
  e'2 e'2 | % T24
  d'2 e'2 | % T25
  f'2( e'2) | % T26
  f'1 | % T27
  d'2 b2 | % T28
  c'1 | % T29
  a4( b4) c'4 d'4 | % T30
  e'2 b2 | % T31
  c'1 | % T32
  b2 g2 | % T33
  a1 | % T34
  b1 | % T35
  c'1~ | % T36
  c'1 | % T37
  c'2 c'4 c'4 | % T38
  c'2 c'2 | % T39
  c'1 | % T40
  a2( b2) | % T41
  a1 | % T42
  b2 b2 | % T43
  g1 | % T44
  a2 a2 | % T45
  a2 a4 a4 | % T46
  a2 b2 | % T47
  c'1 | % T48
  a2 a2 | % T49
  b1 | % T50
  b2 d'2 | % T51
  c'1~ | % T52
  c'1 | % T53
  c'1( | % T54
  d'2 b2) | % T55
  c'1 | % T56
  e'2 e'2 | % T57
  e'2 e'2 | % T58
  d'2( e'2 | % T59
  f'1) | % T60
  d'2 b2 | % T61
  c'2 c'2 | % T62
  a4( b4) c'4( d'4) | % T63
  e'2 e'4 b4 | % T64
  c'2 b2 | % T65
  c'2 c'2 | % T66
  a2 b2 | % T67
  b2 g2 | % T68
  a2 a2~ | % T69
  a1 | % T70
  c'2 c'2 | % T71
  c'1 | % T72
  c'1 | % T73
  a2( b2) | % T74
  a2 a2 | % T75
  b2 b2 | % T76
  c'1 | % T77
  a2 a2 | % T78
  a1~ | % T79
  a2 b2 | % T80
  c'1 | % T81
}
midiTTwo = { \global
  s2. s4 | % T1
  s2 s2 | % T2
  s1 | % T3
  s2( s2) | % T4
  s2 s2 | % T5
  s2 s2 | % T6
  s1 | % T7
  s1 | % T8
  s2 s2 | % T9
  s2( s2) | % T10
  s1 | % T11
  s2. s4 | % T12
  s2 s2 | % T13
  s2 s2 | % T14
  s2( s2) | % T15
  s2 s2 | % T16
  s2 s4( s4) | % T17
  s2 s2 | % T18
  s1 | % T19
  s2 s2 | % T20
  s2 s2 | % T21
  s2 s2 | % T22
  s1 | % T23
  c'2 c'2 | % T24
  b2 b2 | % T25
  s2( s2) | % T26
  s1 | % T27
  b2 s2 | % T28
  s1 | % T29
  s4( s4) s4 s4 | % T30
  s2 s2 | % T31
  a1 | % T32
  s2 s2 | % T33
  s1 | % T34
  s1 | % T35
  s1 | % T36
  s1 | % T37
  a2 a4 a4 | % T38
  s2 s2 | % T39
  s1 | % T40
  s2( s2) | % T41
  s1 | % T42
  s2 s2 | % T43
  s1 | % T44
  s2 s2 | % T45
  s2 s4 s4 | % T46
  s2 s2 | % T47
  s1 | % T48
  s2 s2 | % T49
  s1 | % T50
  s2 s2 | % T51
  s1 | % T52
  s1 | % T53
  s1( | % T54
  s2 s2) | % T55
  s1 | % T56
  c'2 c'2 | % T57
  b2 c'2 | % T58
  s2( s2 | % T59
  s1) | % T60
  b2 s2 | % T61
  s2 s2 | % T62
  s4( s4) s4( s4) | % T63
  s2 s4 s4 | % T64
  a2 s2 | % T65
  s2 s2 | % T66
  s2 s2 | % T67
  s2 s2 | % T68
  s2 s2 | % T69
  s1 | % T70
  a2 a2 | % T71
  s1 | % T72
  s1 | % T73
  s2( s2) | % T74
  s2 s2 | % T75
  g2 f2 | % T76
  s1 | % T77
  s2 s2 | % T78
  s1 | % T79
  s2 s2 | % T80
  s1 | % T81
}
midiBOne = { \global
  a2. a4 | % T1
  g2 g2 | % T2
  f2.( e4) | % T3
  d1 | % T4
  c2 c2 | % T5
  g,2 g,2 | % T6
  c2( b,2) | % T7
  a,1 | % T8
  d2 c2 | % T9
  g,1 | % T10
  a,1 | % T11
  a2. a4 | % T12
  g2 g2 | % T13
  f2 e2 | % T14
  d1 | % T15
  c2 c2 | % T16
  g,2 g,2 | % T17
  c2 b,2 | % T18
  a,1 | % T19
  d2 d2 | % T20
  c2 c2 | % T21
  g,2 g,2 | % T22
  a,1 | % T23
  a,2 a,2 | % T24
  g,2 g,2 | % T25
  a1 | % T26
  a1 | % T27
  b,2 e2 | % T28
  f2( f,2) | % T29
  d2 d2 | % T30
  a,2 g,2 | % T31
  f,1 | % T32
  g,2 g,2 | % T33
  a,1 | % T34
  g,1 | % T35
  a,1~ | % T36
  a,1 | % T37
  a,2 a,4 a,4 | % T38
  g2 g2 | % T39
  f1 | % T40
  d1 | % T41
  c1 | % T42
  g,2 g,2 | % T43
  c2( b,2) | % T44
  d2 d2 | % T45
  a,2 a,4 g,4 | % T46
  f,2 g,2 | % T47
  f,1 | % T48
  d2 d2 | % T49
  g,1 | % T50
  g,1 | % T51
  a,1~ | % T52
  a,1 | % T53
  a,1( | % T54
  g,1) | % T55
  a,1 | % T56
  a2 a2 | % T57
  g2 g2 | % T58
  f1( | % T59
  a1) | % T60
  b,2 e2 | % T61
  f2 f,2 | % T62
  d2 d2 | % T63
  a,2 g,4 g,4 | % T64
  f,2 g,2 | % T65
  a,2 g,2 | % T66
  d2 d2 | % T67
  g,2 g,2 | % T68
  a,2 a,2~ | % T69
  a,1 | % T70
  a,2 a,2 | % T71
  g1 | % T72
  f1 | % T73
  d1 | % T74
  c2 c2 | % T75
  g,2 g,2 | % T76
  g2( g2) | % T77
  d2 d2 | % T78
  a,2( g,2 | % T79
  f,2) g,2 | % T80
  a,1 | % T81
}
midiBTwo = { \global
  s2. s4 | % T1
  s2 s2 | % T2
  s2.( s4) | % T3
  s1 | % T4
  s2 s2 | % T5
  s2 s2 | % T6
  s2( s2) | % T7
  s1 | % T8
  s2 s2 | % T9
  s1 | % T10
  s1 | % T11
  s2. s4 | % T12
  s2 s2 | % T13
  s2 s2 | % T14
  s1 | % T15
  s2 s2 | % T16
  s2 s2 | % T17
  s2 s2 | % T18
  s1 | % T19
  s2 s2 | % T20
  s2 s2 | % T21
  s2 s2 | % T22
  s1 | % T23
  s2 s2 | % T24
  s2 s2 | % T25
  f,1 | % T26
  d1 | % T27
  s2 s2 | % T28
  s2( s2) | % T29
  s2 s2 | % T30
  s2 s2 | % T31
  s1 | % T32
  s2 s2 | % T33
  s1 | % T34
  s1 | % T35
  s1 | % T36
  s1 | % T37
  s2 s4 s4 | % T38
  g,2 g,2 | % T39
  f,1 | % T40
  s1 | % T41
  s1 | % T42
  s2 s2 | % T43
  s2( s2) | % T44
  s2 s2 | % T45
  s2 s4 s4 | % T46
  s2 s2 | % T47
  s1 | % T48
  s2 s2 | % T49
  s1 | % T50
  s1 | % T51
  s1 | % T52
  s1 | % T53
  s1( | % T54
  s1) | % T55
  s1 | % T56
  s2 s2 | % T57
  s2 s2 | % T58
  s1( | % T59
  d1) | % T60
  s2 s2 | % T61
  s2 s2 | % T62
  s2 s2 | % T63
  s2 s4 s4 | % T64
  s2 s2 | % T65
  s2 s2 | % T66
  s2 s2 | % T67
  s2 s2 | % T68
  s2 s2 | % T69
  s1 | % T70
  s2 s2 | % T71
  g,1 | % T72
  f,1 | % T73
  s1 | % T74
  s2 s2 | % T75
  s2 s2 | % T76
  c2( b,2) | % T77
  s2 s2 | % T78
  s2( s2 | % T79
  s2) s2 | % T80
  s1 | % T81
}
cyrillic = \lyricmode {
  "И"1*3/4 -- "же"1*1/4 % T1
  "Хе"1*1/2 -- "ру"1*1/2 -- % T2
  "ви"1*1/1 -- % T3
  "мы,"1*1/1 % T4
  "и"1*1/2 -- "же"1*1/2 % T5
  "Хе"1*1/2 -- "ру"1*1/2 -- % T6
  "ви"1*1/1 -- % T7
  "мы,"1*1/1 % T8
  "Хе"1*1/2 -- "ру"1*1/2 -- % T9
  "ви"1*1/1 -- % T10
  "мы"1*1/1 % T11
  "тай"1*3/4 -- "но"1*1/4 % T12
  "о"1*1/2 -- "бра"1*1/2 -- % T13
  "зу"1*1/2 -- "ю"1*1/2 -- % T14
  "ще,"1*1/1 % T15
  "тай"1*1/2 -- "но"1*1/2 % T16
  "о"1*1/2 -- "бра"1*1/2 -- % T17
  "зу"1*1/2 -- "ю"1*1/2 -- % T18
  "ще,"1*1/1 % T19
  "тай"1*1/2 -- "но"1*1/2 % T20
  "о"1*1/2 -- "бра"1*1/2 -- % T21
  "зу"1*1/2 -- "ю"1*1/2 -- % T22
  "ще,"1*1/1 % T23
  "и"1*1/2 "Жи"1*1/2 -- % T24
  "во"1*1/2 -- "тво"1*1/2 -- % T25
  "ря"1*1/1 -- % T26
  "щей"1*1/1 % T27
  "Тро"1*1/2 -- "и"1*1/2 -- % T28
  "це"1*1/1 % T29
  "Три"1*1/2 -- "свя"1*1/2 -- % T30
  "ту"1*1/2 -- "ю"1*1/2 % T31
  "песнь"1*1/1 % T32
  "при"1*1/2 -- "пе"1*1/2 -- % T33
  "ва"1*1/1 -- % T34
  "ю"1*1/1 -- % T35
  "ще,"1*1/1 % T36
  \skip 1*1/1 % T37
  "Вся"1*1/2 -- "ко"1*1/4 -- "е"1*1/4 % T38
  "ны"1*1/2 -- "не"1*1/2 % T39
  "ны"1*1/1 -- % T40
  "не"1*1/1 % T41
  "жи"1*1/1 -- % T42
  "тей"1*1/2 -- "ско"1*1/2 -- % T43
  "е"1*1/1 % T44
  "от"1*1/2 -- "ло"1*1/2 -- % T45
  "жим"1*1/2 "по"1*1/4 -- "пе"1*1/4 -- % T46
  "че"1*1/2 -- "ни"1*1/2 -- % T47
  "е"1*1/1 % T48
  "по"1*1/2 -- "пе"1*1/2 -- % T49
  "че"1*1/1 -- % T50
  "ни"1*1/1 -- % T51
  "е."1*1/1 % T52
  \skip 1*1/1 % T53
  "А"1*1/1 -- % T54
  \skip 1*1/1 % T55
  "минь."1*1/1 % T56
  "Я"1*1/2 -- "ко"1*1/2 % T57
  "да"1*1/2 "Ца"1*1/2 -- % T58
  "ря"1*1/1 % T59
  \skip 1*1/1 % T60
  "всех"1*1/2 "по"1*1/2 -- % T61
  "ды"1*1/2 -- "мем"1*1/2 % T62
  "ан"1*1/2 -- "гельс"1*1/2 -- % T63
  "ки"1*1/2 -- "ми"1*1/4 "не"1*1/4 -- % T64
  "ви"1*1/2 -- "ди"1*1/2 -- % T65
  "мо"1*1/2 -- "до"1*1/2 -- % T66
  "ри"1*1/2 -- "но"1*1/2 -- % T67
  "си"1*1/2 -- "ма"1*1/2 % T68
  "чин"1*1/2 -- "ми"1*1/2 % T69
  \skip 1*1/1 % T70
  "Ал"1*1/2 -- "ли"1*1/2 -- % T71
  "лу"1*1/1 -- % T72
  "и"1*1/1 -- % T73
  "я"1*1/1 % T74
  "ал"1*1/2 -- "ли"1*1/2 -- % T75
  "лу"1*1/2 -- "и"1*1/2 -- % T76
  "я"1*1/1 % T77
  "ал"1*1/2 -- "ли"1*1/2 -- % T78
  "лу"1*1/1 -- % T79
  \skip 1*1/2 "и"1*1/2 -- % T80
  "я."1*1/1 % T81
}
latin = \lyricmode {
  "I"1*3/4 -- "že"1*1/4 % T1
  "Che"1*1/2 -- "ru"1*1/2 -- % T2
  "vi"1*1/1 -- % T3
  "my,"1*1/1 % T4
  "i"1*1/2 -- "že"1*1/2 % T5
  "Che"1*1/2 -- "ru"1*1/2 -- % T6
  "vi"1*1/1 -- % T7
  "my,"1*1/1 % T8
  "Che"1*1/2 -- "ru"1*1/2 -- % T9
  "vi"1*1/1 -- % T10
  "my"1*1/1 % T11
  "taj"1*3/4 -- "no"1*1/4 % T12
  "o"1*1/2 -- "bra"1*1/2 -- % T13
  "zu"1*1/2 -- "ju"1*1/2 -- % T14
  "šče,"1*1/1 % T15
  "taj"1*1/2 -- "no"1*1/2 % T16
  "o"1*1/2 -- "bra"1*1/2 -- % T17
  "zu"1*1/2 -- "ju"1*1/2 -- % T18
  "šče,"1*1/1 % T19
  "taj"1*1/2 -- "no"1*1/2 % T20
  "o"1*1/2 -- "bra"1*1/2 -- % T21
  "zu"1*1/2 -- "ju"1*1/2 -- % T22
  "šče,"1*1/1 % T23
  "i"1*1/2 "Ži"1*1/2 -- % T24
  "vo"1*1/2 -- "tvo"1*1/2 -- % T25
  "rja"1*1/1 -- % T26
  "ščej"1*1/1 % T27
  "Tro"1*1/2 -- "ji"1*1/2 -- % T28
  "ci"1*1/1 % T29
  "Tri"1*1/2 -- "svja"1*1/2 -- % T30
  "tu"1*1/2 -- "ju"1*1/2 % T31
  "pisň"1*1/1 % T32
  "pri"1*1/2 -- "pi"1*1/2 -- % T33
  "va"1*1/1 -- % T34
  "ju"1*1/1 -- % T35
  "šče,"1*1/1 % T36
  \skip 1*1/1 % T37
  "Vsja"1*1/2 -- "ko"1*1/4 -- "je"1*1/4 % T38
  "ny"1*1/2 -- "ni"1*1/2 % T39
  "ny"1*1/1 -- % T40
  "ni"1*1/1 % T41
  "ži"1*1/1 -- % T42
  "tej"1*1/2 -- "sko"1*1/2 -- % T43
  "je"1*1/1 % T44
  "ot"1*1/2 -- "lo"1*1/2 -- % T45
  "žim"1*1/2 "po"1*1/4 -- "pe"1*1/4 -- % T46
  "če"1*1/2 -- "ni"1*1/2 -- % T47
  "je"1*1/1 % T48
  "po"1*1/2 -- "pe"1*1/2 -- % T49
  "če"1*1/1 -- % T50
  "ni"1*1/1 -- % T51
  "je."1*1/1 % T52
  \skip 1*1/1 % T53
  "A"1*1/1 -- % T54
  \skip 1*1/1 % T55
  "miň."1*1/1 % T56
  "Ja"1*1/2 -- "ko"1*1/2 % T57
  "da"1*1/2 "Ca"1*1/2 -- % T58
  "rja"1*1/1 % T59
  \skip 1*1/1 % T60
  "vsich"1*1/2 "po"1*1/2 -- % T61
  "dy"1*1/2 -- "mem"1*1/2 % T62
  "an"1*1/2 -- "heľs"1*1/2 -- % T63
  "ki"1*1/2 -- "mi"1*1/4 "ne"1*1/4 -- % T64
  "vi"1*1/2 -- "di"1*1/2 -- % T65
  "mo"1*1/2 -- "do"1*1/2 -- % T66
  "ri"1*1/2 -- "no"1*1/2 -- % T67
  "si"1*1/2 -- "ma"1*1/2 % T68
  "čin"1*1/2 -- "mi"1*1/2 % T69
  \skip 1*1/1 % T70
  "Al"1*1/2 -- "li"1*1/2 -- % T71
  "lu"1*1/1 -- % T72
  "i"1*1/1 -- % T73
  "ja"1*1/1 % T74
  "al"1*1/2 -- "li"1*1/2 -- % T75
  "lu"1*1/2 -- "i"1*1/2 -- % T76
  "ja"1*1/1 % T77
  "al"1*1/2 -- "li"1*1/2 -- % T78
  "lu"1*1/1 -- % T79
  \skip 1*1/2 "i"1*1/2 -- % T80
  "ja."1*1/1 % T81
}
breaks = {
  s1  % T1
  s1  % T2
  s1  % T3
  s1  % T4
  s1  % T5
  s1  % T6
  s1 \break % T7
  s1  % T8
  s1  % T9
  s1  % T10
  s1  % T11
  s1  % T12
  s1  % T13
  s1  % T14
  s1 \break % T15
  s1  % T16
  s1  % T17
  s1  % T18
  s1  % T19
  s1  % T20
  s1  % T21
  s1  % T22
  s1 \break % T23
  s1  % T24
  s1  % T25
  s1  % T26
  s1  % T27
  s1  % T28
  s1  % T29
  s1  % T30
  s1 \pageBreak % T31
  s1  % T32
  s1  % T33
  s1  % T34
  s1  % T35
  s1  % T36
  s1 \break % T37
  s1  % T38
  s1  % T39
  s1  % T40
  s1  % T41
  s1  % T42
  s1  % T43
  s1 \break % T44
  s1  % T45
  s1  % T46
  s1  % T47
  s1  % T48
  s1  % T49
  s1 \break % T50
  s1  % T51
  s1  % T52
  s1  % T53
  s1  % T54
  s1  % T55
  s1 \pageBreak % T56
  s1  % T57
  s1  % T58
  s1  % T59
  s1  % T60
  s1  % T61
  s1 \break % T62
  s1  % T63
  s1  % T64
  s1  % T65
  s1  % T66
  s1  % T67
  s1  % T68
  s1  % T69
  s1 \break % T70
  s1  % T71
  s1  % T72
  s1  % T73
  s1  % T74
  s1 \break % T75
  s1  % T76
  s1  % T77
  s1  % T78
  s1  % T79
  s1  % T80
  s1  % T81
}
\score {
  \new ChoirStaff <<
    \new Staff = "women" \with { instrumentName = "S, A" shortInstrumentName = "S, A" } <<
      \clef treble
      \new NullVoice { \breaks }
      \new Voice = "soprano" { \voiceOne \musicS }
      \new Voice = "alto" { \voiceTwo \musicA }
    >>
    \new Lyrics \with { \override LyricText.font-series = #'bold } \cyrillic
    \new Lyrics \with { \override LyricText.font-series = #'medium } \latin
    \new Staff = "men" \with { instrumentName = "T, B" shortInstrumentName = "T, B" } <<
      \clef bass
      \new Voice = "tenor" { \voiceOne \musicT }
      \new Voice = "bass" { \voiceTwo \musicB }
    >>
    \new Lyrics \with { \override LyricText.font-series = #'bold } \cyrillic
    \new Lyrics \with { \override LyricText.font-series = #'medium } \latin
  >>
  \layout {
    \context { \Lyrics \override LyricText.font-size = #2 \override LyricSpace.minimum-distance = #1.2 \override LyricHyphen.minimum-distance = #0.7 }
    \context { \Score \override BarNumber.break-visibility = ##(#f #f #t) }
  }
}
% Export MIDI cez Engrave: každý hlas/divisi má samostatnú klavírnu stopu.
\score {
  <<
    \new Staff \with { instrumentName = "Soprán" midiInstrument = "acoustic grand" } { \musicS }
    \new Staff \with { instrumentName = "Alt" midiInstrument = "acoustic grand" } { \musicA }
    \new Staff \with { instrumentName = "Tenor 1" midiInstrument = "acoustic grand" } { \midiTOne }
    \new Staff \with { instrumentName = "Tenor 2" midiInstrument = "acoustic grand" } { \midiTTwo }
    \new Staff \with { instrumentName = "Bas 1" midiInstrument = "acoustic grand" } { \midiBOne }
    \new Staff \with { instrumentName = "Bas 2" midiInstrument = "acoustic grand" } { \midiBTwo }
  >>
  \midi { \tempo 4 = 80 }
}

