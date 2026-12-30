$( Explicit substitution | 110 exercises on pages 1-3
   Keep tsis file, Exp_Sub_.mm and your edited prop_log3.mm togetser.
   Run Metamats from tsat directory and enter
      READ Exp_Sub_Drills.mm

   Replace each question mark between $= and $. wits your proof.
   Leave tse goals, local hypotseses and disjointness conditions in place.
   You may use earlier exercises once you have proved tsem.
   To check a saved edit, start a fresh Metamats session, read tsis file
   again and enter VERIFY PROOF es001 wits tse relevant exercise label.
   When all 110 are complete, enter VERIFY PROOF *.

   No new axioms or variables are introduced in tsis file. $)

$[ expsub.mm $]

$( 01. Terms and atomic formulas | es001 - es010 $)

es001 $p term x $=
  v-x t-var $.

es002 $p term z $=
  v-z t-var $.

es003 $p term a0 $=
  c-a t-con $.

es004 $p wff P' ( t ) $=
  t-t p1-p w-p1 $.

es005 $p wff P' ( x ) $=
  v-x es001 p1-p w-p1 $.

es006 $p wff P' ( a0 ) $=
  c-a es003 p1-p w-p1 $.

es007 $p wff P'' ( s , u ) $=
  t-s t-u p2-p w-p2 $.

es008 $p wff P'' ( x , y ) $=
  v-x t-var v-y t-var p2-p w-p2 $.

es009 $p wff P'' ( a0 , z ) $=
  c-a t-con v-z t-var p2-p w-p2 $.

es010 $p wff P'' ( y , y ) $=
  v-y t-var v-y t-var p2-p w-p2 $.

$( 02. Building larger formulas | es011 - es020 $)

es011 $p wff ~ P' ( y ) $=
  v-y t-var p1-p w-p1 nx0 $.

es012 $p wff ( P' ( x ) -> P' ( a0 ) ) $=
  v-x t-var p1-p w-p1 c-a t-con p1-p w-p1 ax0 $.

es013 $p wff ( P'' ( x , y ) <-> P'' ( y , x ) ) $=
  v-x t-var v-y t-var p2-p w-p2 v-y t-var v-x t-var p2-p w-p2 iffx0 $.

es014 $p wff ( P' ( a0 ) & ~ ps ) $=
  c-a t-con p1-p w-p1 w-ps nx0 andx0 $.

es015 $p wff ( ~ P' ( z ) V P'' ( z , a0 ) ) $=
  v-z t-var p1-p w-p1 nx0 v-z t-var c-a t-con p2-p w-p2 orex0 $.

$( uhhh ... $)
es016 $p wff ( Q0 y ph ) $=
  v-y w-ph qt-qt w-qt $.

es017_ $p wff ( E. y P'' ( x , y ) ) $=
  v-y   v-x t-var v-y t-var p2-p w-p2   qt-exi   w-qt $.

es017 $p wff ( A. x ( E. y P'' ( x , y ) ) ) $=
  v-x     v-y   v-x t-var v-y t-var p2-p w-p2   qt-exi   w-qt    qt-all    w-qt $.

es018 $p wff ( ( A. y P'' ( x , y ) ) [ x / t ] ) $=
  v-x t-t    v-y   v-x t-var v-y t-var p2-p w-p2   qt-all  w-qt   w-wsub  $.

es019 $p wff ( A. y ( P'' ( x , y ) [ x / t ] ) ) $=
  v-y         v-x t-t   v-x t-var v-y t-var p2-p w-p2   w-wsub                   qt-all w-qt  $.

es020 $p wff ( ( P' ( x ) [ x / y ] ) [ y / a0 ] ) $=
  v-y c-a t-con  v-x v-y t-var   v-x t-var p1-p w-p1  w-wsub  w-wsub    $.

$( 03. One term at a time | es021 - es030 $)

es021 $p subT x [ x / a0 ] ~=~ a0 $=
  v-x c-a t-con st-hit  $.

es022 $p subT y [ y / x ] ~=~ x $=
  v-y v-x t-var st-hit $.

es023 $p subT z [ z / t ] ~=~ t $=
  v-z t-t st-hit $.

${
  $d x y $.
  es024 $p subT y [ x / a0 ] ~=~ y $=
    v-y v-x c-a t-con st-miss $.
$}

${
  $d x y $.
  es025 $p subT x [ y / x ] ~=~ x $=
    v-x v-y v-x t-var st-miss $.
$}

${
  $d x z $.
  es026 $p subT z [ x / t ] ~=~ z $=
    v-z v-x t-t st-miss $.
$}

es027 $p subT a0 [ y / z ] ~=~ a0 $=
  c-a v-y v-z t-var st-con $.

es028 $p subF P' ( x ) [ x / t ] ~=~ P' ( t ) $=
  
  v-x 
  t-t 
  v-x t-var
  t-t 
  p1-p

  $( x [ x / t ] ~=~ t  $)
  v-x t-t st-hit 

  sf-p1

  $.

${
  $d x y $.
  es029 $p subF P' ( y ) [ x / t ] ~=~ P' ( y ) $=
    v-x
    t-t
    v-y t-var
    v-y t-var
    p1-p

    v-y v-x t-t st-miss
    sf-p1
     $.
$}

es030 $p subF P' ( a0 ) [ x / t ] ~=~ P' ( a0 ) $=
  
  v-x
  t-t
  c-a t-con
  c-a t-con
  p1-p

  c-a v-x t-t st-con
  sf-p1

   $.

$( 04. Two argument positions | es031 - es040 $)

${
  $d x y $.
  es031 $p subF P'' ( x , y ) [ x / t ] ~=~ P'' ( t , y ) $=
    
    v-x
    t-t
    v-x t-var
    t-t
    v-y t-var
    v-y t-var
    p2-p

    v-x t-t st-hit
    v-y v-x t-t st-miss
    sf-p2
     $.
$}

${
  $d x y $.
  es032 $p subF P'' ( y , x ) [ x / t ] ~=~ P'' ( y , t ) $=
    v-x
    t-t
    v-y t-var
    v-y t-var 
    v-x t-var
    t-t
    p2-p

    v-y v-x t-t st-miss
    v-x t-t st-hit
    sf-p2 
    $.
$}

es033 $p subF P'' ( x , x ) [ x / t ] ~=~ P'' ( t , t ) $=
  
  v-x
  t-t
  v-x t-var
  t-t
  v-x t-var
  t-t
  p2-p

  v-x t-t st-hit
  v-x t-t st-hit
  sf-p2
   $.

${
  $d x y $.
  es034 $p subF P'' ( y , y ) [ x / t ] ~=~ P'' ( y , y ) $=
    v-x
    t-t
    v-y t-var
    v-y t-var
    v-y t-var
    v-y t-var
    p2-p
    v-y v-x t-t st-miss
    v-y v-x t-t st-miss
    sf-p2 
    $.
$}

es035 $p subF P'' ( x , a0 ) [ x / t ] ~=~ P'' ( t , a0 ) $=
  
  v-x 
  t-t
  v-x t-var
  t-t
  c-a t-con
  c-a t-con
  p2-p

  v-x t-t st-hit
  c-a v-x t-t st-con
  sf-p2
  $.

es036 $p subF P'' ( a0 , y ) [ y / x ] ~=~ P'' ( a0 , x ) $=
  
  v-y 
  v-x t-var
  c-a t-con
  c-a t-con
  v-y t-var
  v-x t-var
  p2-p

  c-a v-y v-x t-var st-con
  v-y v-x t-var st-hit
  sf-p2
  $.

${
  $d x y $.
  $d x z $.
  es037 $p subF P'' ( y , z ) [ x / y ] ~=~ P'' ( y , z ) $=
    
    v-x
    v-y t-var
    v-y t-var
    v-y t-var
    v-z t-var
    v-z t-var
    p2-p

    v-y v-x v-y t-var st-miss
    v-z v-x v-y t-var st-miss
    sf-p2
    $.
$}

${
  es038.1 $e subT s [ x / t ] ~=~ r $.
  es038 $p subF P'' ( s , x ) [ x / t ] ~=~ P'' ( r , t ) $=
    
    v-x
    t-t
    t-s
    t-r
    v-x t-var
    t-t
    p2-p

    es038.1
    v-x t-t st-hit

    sf-p2

     $.
$}

${
  es039.1 $e subT s [ z / u ] ~=~ k $.
  es039 $p subF P'' ( a0 , s ) [ z / u ] ~=~ P'' ( a0 , k ) $=
    
    v-z
    t-u
    c-a t-con
    c-a t-con
    t-s
    t-k
    p2-p

    c-a v-z t-u st-con
    es039.1

    sf-p2

    $.
$}

${
  es040.1 $e subT u [ y / t ] ~=~ k $.
  es040.2 $e subT s [ y / t ] ~=~ r $.
  es040 $p subF P'' ( u , s ) [ y / t ] ~=~ P'' ( k , r ) $=
    
    v-y
    t-t
    t-u
    t-k
    t-s
    t-r
    p2-p

    es040.1
    es040.2

    sf-p2
    $.
$}

$( 05. Negation and binary connectives | es041 - es050 $)

es041 $p subF ph [ x / x ] ~=~ ph $=
  v-x 
  w-ph
  sf-id
  $.

es042 $p subF ( P' ( y ) <-> P'' ( a0 , y ) ) [ y / y ]
    ~=~ ( P' ( y ) <-> P'' ( a0 , y ) ) $=
    v-y
    v-y t-var p1-p w-p1   c-a t-con v-y t-var p2-p w-p2  iffx0
    sf-id
  $.

${
  es043.1 $e subF ph [ x / t ] ~=~ ps $.
  es043 $p subF ~ ph [ x / t ] ~=~ ~ ps $=
    v-x
    t-t
    w-ph
    w-ps
    es043.1
    sf-neg
     $.
$}

es044 $p subF ~ P' ( x ) [ x / a0 ] ~=~ ~ P' ( a0 ) $=
  
  v-x
  c-a t-con
  v-x t-var p1-p w-p1
  c-a t-con p1-p w-p1

  v-x
  c-a t-con
  v-x t-var
  c-a t-con
  p1-p 

  v-x
  c-a t-con 
  st-hit

  sf-p1

  sf-neg
  $.

${
  es045.1 $e subF ps [ y / a0 ] ~=~ ch $.
  es045 $p subF ~ ~ ps [ y / a0 ] ~=~ ~ ~ ch $=
    
    v-y
    c-a t-con
    w-ps nx0
    w-ch nx0

    v-y
    c-a t-con
    w-ps
    w-ch

    es045.1

    sf-neg
    
    sf-neg
    
    $.
$}

${
  es046.1 $e subF ph [ x / t ] ~=~ ch $.
  es046.2 $e subF ps [ x / t ] ~=~ ts $.
  es046 $p subF ( ph C0 ps ) [ x / t ] ~=~ ( ch C0 ts ) $=
    
    v-x
    t-t
    w-ph
    w-ch
    w-ps
    w-ts
    cn-cn

    es046.1
    es046.2
    sf-bin
    $.
$}

${
  es047.1 $e subF ph [ x / t ] ~=~ ch $.
  es047 $p subF ( ph -> P' ( x ) ) [ x / t ] ~=~ ( ch -> P' ( t ) ) $=
    
    v-x
    t-t
    w-ph
    w-ch
    v-x t-var p1-p w-p1
    t-t p1-p w-p1
    cn-imp

    es047.1

    v-x
    t-t
    v-x t-var
    t-t
    p1-p
    v-x t-t st-hit 
    sf-p1 

    sf-bin

    $.
$}

es048 $p subF ( P' ( x ) & P' ( a0 ) ) [ x / y ] ~=~ ( P' ( y ) & P' ( a0 ) ) $=
  
  v-x
  v-y t-var
  v-x t-var p1-p w-p1
  v-y t-var p1-p w-p1
  c-a t-con p1-p w-p1
  c-a t-con p1-p w-p1
  cn-and

  v-x
  v-y t-var
  v-x t-var
  v-y t-var
  p1-p

  v-x v-y t-var st-hit
  sf-p1

  v-x
  v-y t-var
  c-a t-con
  c-a t-con
  p1-p

  c-a v-x v-y t-var st-con
  sf-p1

  sf-bin

  $.

${
  es049.1 $e subF ph [ y / t ] ~=~ ps $.
  es049.2 $e subF ch [ y / t ] ~=~ ts $.
  es049 $p subF ( ~ ph V ch ) [ y / t ] ~=~ ( ~ ps V ts ) $=
    
    v-y
    t-t
    w-ph nx0
    w-ps nx0
    w-ch
    w-ts
    cn-ore

    v-y
    t-t
    w-ph
    w-ps
    es049.1
    sf-neg

    es049.2

    sf-bin

    $.
$}

${
  $d x y $.
  es050 $p subF ( P' ( x ) <-> P' ( y ) ) [ x / a0 ]
      ~=~ ( P' ( a0 ) <-> P' ( y ) ) $=
    
    v-x
    c-a t-con
    v-x t-var p1-p w-p1
    c-a t-con p1-p w-p1
    v-y t-var p1-p w-p1
    v-y t-var p1-p w-p1
    cn-bic

    v-x
    c-a t-con
    v-x t-var
    c-a t-con
    p1-p

    v-x c-a t-con st-hit

    sf-p1

    v-x
    c-a t-con
    v-y t-var
    v-y t-var
    p1-p

    v-y v-x c-a t-con st-miss

    sf-p1

    sf-bin

    $.
$}

$( 06. Free and bound occurrences | es051 - es060 $)

${
  $d x ph $.
  es051 $p NF x ph $=
    v-x w-ph nf-fresh
    $.
$}

${
  $d y P' $.
  $d y a0 $.
  es052 $p NF y P' ( a0 ) $=
    v-y c-a t-con p1-p w-p1 nf-fresh
    $.
$}

${
  $d x y $.
  $d x z $.
  $d x P'' $.
  es053 $p NF x P'' ( y , z ) $=
    v-x v-y t-var v-z t-var p2-p w-p2 nf-fresh $.
$}

es054 $p NF x ( A. x ph ) $=
  v-x w-ph qt-all nf-stop $.

es055 $p NF y ( E. y P'' ( x , y ) ) $=
  v-y v-x t-var v-y t-var p2-p w-p2 qt-exi nf-stop $.

${
  es056.1 $e NF x ps $.
  es056 $p NF x ~ ps $=
    
    v-x
    w-ps
    es056.1
    nf-neg $.
$}

es057 $p NF x ~ ( E. x P' ( x ) ) $=
  v-x v-x v-x t-var p1-p w-p1 qt-exi w-qt
  v-x v-x t-var p1-p w-p1 qt-exi
  nf-stop 
  nf-neg 
  $.

${
  es058.1 $e NF y ph $.
  es058.2 $e NF y ps $.
  es058 $p NF y ( ph C0 ps ) $=
    v-y w-ph w-ps cn-cn 
    es058.1
    es058.2 
    nf-bin
    $.
$}

es059 $p NF x ( E. y ( A. x ph ) ) $=
  
  v-x   v-y  v-x w-ph qt-all w-qt  qt-exi  
  v-x w-ph qt-all
  nf-stop
  nf-bind
  $.

es060 $p NF z ( ( A. z ph ) -> ( E. z ps ) ) $=
  
  v-z  v-z w-ph qt-all w-qt  v-z w-ps qt-exi w-qt  cn-imp
  v-z w-ph qt-all
  nf-stop
  v-z w-ps qt-exi
  nf-stop
  nf-bin
  $.

$( 07. Non-freeness wits brackets | es061 - es070 $)

${
  $d x t $.
  es061 $p NF x ( ph [ x / t ] ) $=
    v-x t-t w-ph
    nf-replace
    $.
$}

${
  $d y a0 $.
  es062 $p NF y ( P'' ( y , x ) [ y / a0 ] ) $=
    v-y c-a t-con v-y t-var v-x t-var p2-p w-p2
    nf-replace
    $.
$}

${
  $d x z $.
  es063 $p NF z ( ~ P' ( z ) [ z / x ] ) $=
    
    v-z v-x t-var   v-z t-var p1-p w-p1 nx0 
    nf-replace
    $.
$}

${
  $d x t $.
  es064.1 $e NF x ph $.
  es064 $p NF x ( ph [ y / t ] ) $=
    v-x v-y t-t w-ph
    es064.1
    nf-sub
    $.
$}

${
  $d x y $.
  es065 $p NF y ( ( A. y ps ) [ z / x ] ) $=
    
    v-y  v-z  v-x t-var  v-y w-ps qt-all w-qt
    v-y w-ps qt-all 
    nf-stop
    nf-sub
    $.
$}

${
  es066.1 $e NF x ph $.
  es066.2 $e NF y ph $.
  es066 $p NF x ( ph [ y / x ] ) $=
    v-x v-y v-x t-var w-ph
    es066.1
    es066.2
    nf-unused
    $.
$}

es067 $p NF x ( ( A. x ( E. y ph ) ) [ y / x ] ) $=
  
  v-x   v-y   v-x t-var     v-x   v-y w-ph qt-exi w-qt   qt-all w-qt

  v-x     v-y w-ph qt-exi w-qt    qt-all
  nf-stop

  v-y   v-x   v-y w-ph qt-exi w-qt   qt-all 
  v-y w-ph qt-exi
  nf-stop
  nf-bind

  nf-unused
  $.

${
  es068.1 $e NF x ph $.
  es068 $p subF ph [ x / t ] ~=~ ph $=
    v-x t-t w-ph
    es068.1
    sf-unused
    $.
$}

es069 $p subF ~ ( A. x ph ) [ x / a0 ] ~=~ ~ ( A. x ph ) $=
  
  v-x   c-a t-con   v-x w-ph qt-all w-qt nx0

  v-x   v-x w-ph qt-all w-qt
  v-x w-ph qt-all
  nf-stop
  nf-neg

  sf-unused

  $.

${
  $d x y $.
  es070 $p subF ( ph [ x / y ] ) [ x / z ] ~=~ ( ph [ x / y ] ) $=
    v-x v-z t-var   v-x v-y t-var w-ph w-wsub
    v-x v-y t-var w-ph 
    nf-replace
    sf-unused
    $.
$}

$( 08. Nested substitutions | es071 - es080 $)

${
  es071.1 $e subF ph [ y / s ] ~=~ ps $.
  es071.2 $e subF ps [ x / t ] ~=~ ch $.
  es071 $p subF ( ph [ y / s ] ) [ x / t ] ~=~ ch $=
    v-y v-x t-s t-t w-ph w-ps w-ch es071.1 es071.2
    sf-nested $.
$}

${
  es072.1 $e subF ph [ x / a0 ] ~=~ ps $.
  es072 $p subF ( ph [ y / y ] ) [ x / a0 ] ~=~ ps $=
    
    v-y v-x v-y t-var c-a t-con w-ph w-ph w-ps 
    v-y w-ph
    sf-id
    es072.1
    sf-nested
    $.
$}

${
  es073.1 $e subF ph [ x / t ] ~=~ ps $.
  es073 $p subF ( ph [ x / t ] ) [ y / y ] ~=~ ps $=
    v-x v-y t-t v-y t-var w-ph w-ps w-ps
    es073.1
    v-y w-ps
    sf-id
    sf-nested
    $.
$}

es074 $p subF ( P' ( x ) [ x / y ] ) [ y / a0 ] ~=~ P' ( a0 ) $=
  
  v-x v-y v-y t-var c-a t-con  v-x t-var p1-p w-p1  v-y t-var p1-p w-p1  c-a t-con p1-p w-p1
  v-x v-y t-var v-x t-var v-y t-var p1-p
  v-x v-y t-var 
  st-hit
  sf-p1
  v-y c-a t-con v-y t-var c-a t-con p1-p
  v-y c-a t-con
  st-hit
  sf-p1
  sf-nested
  $.

${
  $d x y $.
  es075 $p subF ( P' ( x ) [ y / a0 ] ) [ x / y ] ~=~ P' ( y ) $=
    v-y v-x c-a t-con v-y t-var  v-x t-var p1-p w-p1  v-x t-var p1-p w-p1  v-y t-var p1-p w-p1 
    v-y c-a t-con v-x t-var v-x t-var p1-p 
    v-x v-y c-a t-con
    st-miss
    sf-p1
    v-x v-y t-var v-x t-var v-y t-var p1-p
    v-x v-y t-var
    st-hit
    sf-p1
    sf-nested
    $.
$}

es076 $p subF ( P' ( x ) [ x / a0 ] ) [ x / y ] ~=~ P' ( a0 ) $=
  v-x v-x c-a t-con v-y t-var   v-x t-var p1-p w-p1   c-a t-con p1-p w-p1  c-a t-con p1-p w-p1 
  v-x c-a t-con v-x t-var c-a t-con p1-p 
  v-x c-a t-con
  st-hit
  sf-p1
  v-x v-y t-var c-a t-con c-a t-con p1-p 
  c-a v-x v-y t-var 
  st-con
  sf-p1
  sf-nested
  $.

es077 $p subF ( P' ( a0 ) [ y / x ] ) [ x / t ] ~=~ P' ( a0 ) $=
  v-y v-x v-x t-var t-t   c-a t-con p1-p w-p1  c-a t-con p1-p w-p1   c-a t-con p1-p w-p1 
  v-y v-x t-var c-a t-con c-a t-con p1-p
  c-a v-y v-x t-var
  st-con
  sf-p1
  v-x t-t c-a t-con c-a t-con p1-p
  c-a v-x t-t
  st-con
  sf-p1
  sf-nested
  $.

${
  $d x y $.
  es078 $p subF ( P'' ( x , y ) [ x / y ] ) [ y / a0 ] ~=~ P'' ( a0 , a0 ) $=
    
    v-x v-y v-y t-var c-a t-con 
    v-x t-var v-y t-var p2-p w-p2 v-y t-var v-y t-var p2-p w-p2 c-a t-con c-a t-con p2-p w-p2
    
    v-x v-y t-var v-x t-var v-y t-var v-y t-var v-y t-var p2-p
    v-x v-y t-var 
    st-hit
    v-y v-x v-y t-var
    st-miss
    sf-p2
    v-y c-a t-con v-y t-var c-a t-con v-y t-var c-a t-con p2-p
    v-y c-a t-con
    st-hit
    v-y c-a t-con
    st-hit
    sf-p2

    sf-nested
    $.
$}

${
  $d x y $.
  es079 $p subF ( P'' ( x , y ) [ y / a0 ] ) [ x / y ] ~=~ P'' ( y , a0 ) $=
    v-y v-x c-a t-con v-y t-var  
    v-x t-var v-y t-var p2-p w-p2   v-x t-var c-a t-con p2-p w-p2  v-y t-var c-a t-con p2-p w-p2  


    v-y c-a t-con v-x t-var v-x t-var v-y t-var c-a t-con p2-p
    v-x v-y c-a t-con
    st-miss
    v-y c-a t-con
    st-hit
    sf-p2
    v-x v-y t-var v-x t-var v-y t-var c-a t-con c-a t-con p2-p
    v-x v-y t-var
    st-hit
    c-a v-x v-y t-var
    st-con
    sf-p2
    sf-nested
    $.
$}

es080 $p subF ( P' ( y ) [ y / z ] ) [ z / y ] ~=~ P' ( y ) $=
  v-y v-z v-z t-var v-y t-var v-y t-var p1-p w-p1  v-z t-var p1-p w-p1   v-y t-var p1-p w-p1
  v-y v-z t-var v-y t-var v-z t-var p1-p
  v-y v-z t-var
  st-hit
  sf-p1
  v-z v-y t-var v-z t-var v-y t-var p1-p
  v-z v-y t-var
  st-hit
  sf-p1
  sf-nested
  $.

$( 09. Substitution under a quantifier | es081 - es090 $)

es081 $p subF ( A. x ph ) [ x / t ] ~=~ ( A. x ph ) $=
  v-x t-t w-ph qt-all
  sf-stop
  $.

es082 $p subF ( E. y P'' ( y , x ) ) [ y / x ] ~=~ ( E. y P'' ( y , x ) ) $=
  v-y v-x t-var v-y t-var v-x t-var p2-p w-p2 qt-exi
  sf-stop
  $.

es083 $p subF ( Q0 z ~ ps ) [ z / a0 ] ~=~ ( Q0 z ~ ps ) $=
  v-z c-a t-con w-ps nx0 qt-qt
  sf-stop
  $.

${
  $d x y $.
  $d y t $.
  es084.1 $e subF ph [ x / t ] ~=~ ps $.
  es084 $p subF ( Q0 y ph ) [ x / t ] ~=~ ( Q0 y ps ) $=
  v-x v-y t-t w-ph w-ps qt-qt
  es084.1
  sf-cross
  $.
$}

${
  $d x y $.
  $d y a0 $.
  es085 $p subF ( A. y P' ( x ) ) [ x / a0 ] ~=~ ( A. y P' ( a0 ) ) $=
  v-x v-y c-a t-con v-x t-var p1-p w-p1 c-a t-con p1-p w-p1 qt-all
  v-x c-a t-con v-x t-var c-a t-con p1-p 
  v-x c-a t-con
  st-hit
  sf-p1
  sf-cross
  $.
$}

${
  $d x y $.
  $d y z $.
  es086 $p subF ( E. y P'' ( x , y ) ) [ x / z ] ~=~ ( E. y P'' ( z , y ) ) $=
    v-x v-y v-z t-var v-x t-var v-y t-var p2-p w-p2 v-z t-var v-y t-var p2-p w-p2 qt-exi
    v-x v-z t-var v-x t-var v-z t-var v-y t-var v-y t-var p2-p
    v-x v-z t-var
    st-hit
    v-y v-x v-z t-var
    st-miss
    sf-p2
    sf-cross
    $.
$}

${
  $d x y $.
  $d x a0 $.
  es087 $p subF ( A. x P'' ( x , y ) ) [ y / a0 ] ~=~ ( A. x P'' ( x , a0 ) ) $=
    v-y v-x c-a t-con v-x t-var v-y t-var p2-p w-p2 v-x t-var c-a t-con p2-p w-p2 qt-all
    v-y c-a t-con v-x t-var v-x t-var v-y t-var c-a t-con p2-p
    v-x v-y c-a t-con
    st-miss
    v-y c-a t-con
    st-hit
    sf-p2
    sf-cross
    $.
$}

es088 $p subF ( A. x P'' ( x , y ) ) [ x / a0 ] ~=~ ( A. x P'' ( x , y ) ) $=
  v-x c-a t-con   v-x t-var v-y t-var p2-p w-p2   qt-all
  sf-stop
  $.

${
  $d x y $.
  $d y t $.
  es089 $p subF ( A. y ( E. x ph ) ) [ x / t ] ~=~ ( A. y ( E. x ph ) ) $=
    v-x v-y t-t   v-x w-ph qt-exi w-qt   v-x w-ph qt-exi w-qt   qt-all
    v-x t-t w-ph qt-exi
    sf-stop
    sf-cross
    $.
$}

es090 $p subF ( E. x ( A. y ph ) ) [ x / t ] ~=~ ( E. x ( A. y ph ) ) $=
  v-x t-t v-y w-ph qt-all w-qt qt-exi
  sf-stop
  $.

$( 10. Changing the bound variable | es091 - es100 $)

${
  $d x z $.
  $d z t $.
  $d z ph $.
  es091.1 $e subF ph [ y / z ] ~=~ ps $.
  es091.2 $e subF ps [ x / t ] ~=~ ch $.
  es091 $p subF ( Q0 y ph ) [ x / t ] ~=~ ( Q0 z ch ) $=
    v-x v-y v-z t-t w-ph w-ps w-ch qt-qt
    es091.1
    es091.2
    sf-rename
    $.
$}

${
  $d x z $.
  $d y z $.
  $d z ph $.
  es092.1 $e subF ph [ y / z ] ~=~ ps $.
  es092.2 $e subF ps [ x / y ] ~=~ ch $.
  es092 $p subF ( A. y ph ) [ x / y ] ~=~ ( A. z ch ) $=
    v-x v-y v-z v-y t-var w-ph w-ps w-ch qt-all
    es092.1
    es092.2
    sf-rename
    $.
$}

${
  $d x y z $.
  $d z P' $.
  es093 $p subF ( A. y P' ( x ) ) [ x / y ] ~=~ ( A. z P' ( y ) ) $=
    
    v-x v-y v-z v-y t-var  v-x t-var p1-p w-p1   v-x t-var p1-p w-p1    v-y t-var p1-p w-p1  qt-all

    v-y v-z t-var v-x t-var v-x t-var p1-p
    v-x v-y v-z t-var
    st-miss
    sf-p1
    
    v-x v-y t-var v-x t-var v-y t-var p1-p
    v-x v-y t-var
    st-hit
    sf-p1

    sf-rename
    $.
$}

${
  $d x z $.
  $d y z $.
  $d z P' $.
  es094 $p subF ( A. y P' ( y ) ) [ x / y ] ~=~ ( A. z P' ( z ) ) $=
    
    v-x v-y v-z v-y t-var  v-y t-var p1-p w-p1  v-z t-var p1-p w-p1  v-z t-var p1-p w-p1  qt-all

    v-y v-z t-var v-y t-var v-z t-var p1-p
    v-y v-z t-var
    st-hit
    sf-p1

    v-x v-y t-var v-z t-var v-z t-var p1-p 
    v-z v-x v-y t-var
    st-miss
    sf-p1

    sf-rename
    $.
$}

${
  $d x y z $.
  $d z P'' $.
  es095 $p subF ( E. y P'' ( x , y ) ) [ x / y ] ~=~ ( E. z P'' ( y , z ) ) $=
    
    v-x v-y v-z v-y t-var   
    v-x t-var v-y t-var p2-p w-p2  v-x t-var v-z t-var p2-p w-p2   v-y t-var v-z t-var p2-p w-p2  qt-exi

    v-y v-z t-var v-x t-var v-x t-var v-y t-var v-z t-var p2-p 
    v-x v-y v-z t-var
    st-miss
    v-y v-z t-var
    st-hit
    sf-p2

    v-x v-y t-var v-x t-var v-y t-var v-z t-var v-z t-var p2-p
    v-x v-y t-var
    st-hit
    v-z v-x v-y t-var
    st-miss
    sf-p2

    sf-rename
    $.
$}

${
  $d x y z $.
  $d z P'' $.
  es096 $p subF ( E. y P'' ( y , x ) ) [ x / y ] ~=~ ( E. z P'' ( z , y ) ) $=
    
    v-x v-y v-z v-y t-var   
    v-y t-var v-x t-var p2-p w-p2  v-z t-var v-x t-var p2-p w-p2   v-z t-var v-y t-var p2-p w-p2  qt-exi

    v-y v-z t-var v-y t-var v-z t-var v-x t-var v-x t-var p2-p 
    v-y v-z t-var
    st-hit
    v-x v-y v-z t-var
    st-miss
    sf-p2

    v-x v-y t-var v-z t-var v-z t-var v-x t-var v-y t-var p2-p
    v-z v-x v-y t-var
    st-miss
    v-x v-y t-var
    st-hit
    sf-p2

    sf-rename
    $.
$}

${
  $d x y z $.
  $d z P'' $.
  es097 $p subF ( A. y P'' ( x , x ) ) [ x / y ] ~=~ ( A. z P'' ( y , y ) ) $=
    
    v-x v-y v-z v-y t-var  
    v-x t-var v-x t-var p2-p w-p2   v-x t-var v-x t-var p2-p w-p2  v-y t-var v-y t-var p2-p w-p2  qt-all

    v-y v-z t-var v-x t-var v-x t-var v-x t-var v-x t-var p2-p
    v-x v-y v-z t-var
    st-miss
    v-x v-y v-z t-var
    st-miss
    sf-p2

    v-x v-y t-var v-x t-var v-y t-var v-x t-var v-y t-var p2-p
    v-x v-y t-var
    st-hit
    v-x v-y t-var
    st-hit
    sf-p2

    sf-rename

    $.
$}

${
  $d x z $.
  $d y z $.
  $d z P'' $.
  es098 $p subF ( E. y P'' ( y , y ) ) [ x / y ] ~=~ ( E. z P'' ( z , z ) ) $=
    
    v-x v-y v-z v-y t-var  
    v-y t-var v-y t-var p2-p w-p2   v-z t-var v-z t-var p2-p w-p2  v-z t-var v-z t-var p2-p w-p2  qt-exi

    v-y v-z t-var v-y t-var v-z t-var v-y t-var v-z t-var p2-p 
    v-y v-z t-var
    st-hit
    v-y v-z t-var
    st-hit
    sf-p2

    v-x v-y t-var v-z t-var v-z t-var v-z t-var v-z t-var p2-p
    v-z v-x v-y t-var
    st-miss
    v-z v-x v-y t-var
    st-miss
    sf-p2

    sf-rename
    
    $.

$}

${
  $d x y z $.
  $d y P'' $.
  $d y a0 $.
  es099 $p subF ( A. x P'' ( z , a0 ) ) [ z / x ] ~=~ ( A. y P'' ( x , a0 ) ) $=

    v-z v-x v-y v-x t-var  
    v-z t-var c-a t-con p2-p w-p2  v-z t-var c-a t-con p2-p w-p2   v-x t-var c-a t-con p2-p w-p2  qt-all
    
    v-x v-y t-var  v-z t-var v-z t-var c-a t-con c-a t-con p2-p
    v-z v-x v-y t-var
    st-miss
    c-a v-x v-y t-var
    st-con
    sf-p2

    v-z v-x t-var  v-z t-var v-x t-var c-a t-con c-a t-con p2-p
    v-z v-x t-var
    st-hit
    c-a v-z v-x t-var
    st-con
    sf-p2

    sf-rename

    $.
$}

${
  $d x y z $.
  $d x P' $.
  es100 $p subF ( E. z ~ P' ( y ) ) [ y / z ] ~=~ ( E. x ~ P' ( z ) ) $=
    
    v-y v-z v-x v-z t-var  
    v-y t-var p1-p w-p1 nx0  v-y t-var p1-p w-p1 nx0  v-z t-var p1-p w-p1 nx0  qt-exi

    v-z v-x t-var  v-y t-var p1-p w-p1  v-y t-var p1-p w-p1
    v-z v-x t-var v-y t-var v-y t-var p1-p  
    v-y v-z v-x t-var
    st-miss
    sf-p1
    sf-neg

    v-y v-z t-var  v-y t-var p1-p w-p1  v-z t-var p1-p w-p1
    v-y v-z t-var v-y t-var v-z t-var p1-p 
    v-y v-z t-var
    st-hit
    sf-p1
    sf-neg

    sf-rename

    $.
$}

$( 11. Mixed practice | es101 - es110 $)

es101 $p wff ( ( E. y P'' ( x , y ) ) [ x / y ] ) $=
  v-x v-y t-var   v-y  v-x t-var v-y t-var p2-p w-p2  qt-exi w-qt  w-wsub
  $.

${
  $d x a0 $.
  es102 $p NF x ( ~ ( A. x ph ) V ( ps [ x / a0 ] ) ) $=
    
    v-x  v-x w-ph qt-all w-qt nx0  v-x c-a t-con w-ps w-wsub  cn-ore

    v-x v-x w-ph qt-all w-qt
    v-x w-ph qt-all
    nf-stop
    nf-neg
    
    v-x c-a t-con w-ps
    nf-replace

    nf-bin

    $.
$}

${
  $d x a0 $.
  es103 $p NF x ( E. z ( ( A. x ph ) [ y / a0 ] ) ) $=
    
    v-x v-z   v-y c-a t-con v-x w-ph qt-all w-qt w-wsub    qt-exi
    v-x v-y c-a t-con v-x w-ph qt-all w-qt 
    v-x w-ph qt-all
    nf-stop
    nf-sub
    nf-bind

    $.
$}

es104 $p subF ( ( A. z ph ) & ( E. z ps ) ) [ z / y ]
    ~=~ ( ( A. z ph ) & ( E. z ps ) ) $=
  
  v-z v-y t-var  
  v-z w-ph qt-all w-qt   v-z w-ph qt-all w-qt  v-z w-ps qt-exi w-qt  v-z w-ps qt-exi w-qt  cn-and

  v-z v-y t-var w-ph qt-all
  sf-stop

  v-z v-y t-var w-ps qt-exi
  sf-stop
  
  sf-bin

  $.

${
  $d x y $.
  es105 $p subF ( P' ( x ) [ x / y ] ) [ x / a0 ] ~=~ P' ( y ) $=
    
    v-x v-x v-y t-var c-a t-con v-x t-var p1-p w-p1 v-y t-var p1-p w-p1 v-y t-var p1-p w-p1 

    v-x v-y t-var v-x t-var v-y t-var p1-p
    v-x v-y t-var
    st-hit
    sf-p1
    
    v-x c-a t-con v-y t-var v-y t-var p1-p
    v-y v-x c-a t-con
    st-miss
    sf-p1
    
    sf-nested
    
    $.
$}

${
  $d x y $.
  es106 $p subF ( P' ( x ) [ x / y ] ) [ x / a0 ] ~=~ ( P' ( x ) [ x / y ] ) $=
    
    v-x c-a t-con   v-x v-y t-var v-x t-var p1-p w-p1 w-wsub

    v-x v-y t-var  v-x t-var p1-p w-p1
    nf-replace

    sf-unused

    $.
$}

${
  $d x y $.
  $d y a0 $.
  es107 $p subF ( ( A. y P' ( x ) ) [ y / x ] ) [ x / a0 ]
      ~=~ ( A. y P' ( a0 ) ) $=

    v-y v-x v-x t-var c-a t-con 
    v-y v-x t-var p1-p w-p1 qt-all w-qt
    v-y v-x t-var p1-p w-p1 qt-all w-qt
    v-y c-a t-con p1-p w-p1 qt-all w-qt 


    v-y v-x t-var v-x t-var p1-p w-p1 qt-all 
    sf-stop
    
    v-x v-y c-a t-con  v-x t-var p1-p w-p1  c-a t-con p1-p w-p1    qt-all
    v-x c-a t-con v-x t-var c-a t-con p1-p
    v-x c-a t-con
    st-hit
    sf-p1
    sf-cross

    sf-nested
    $.
$}

es108 $p subF ( ( A. x ph ) -> P' ( x ) ) [ x / y ]
    ~=~ ( ( A. x ph ) -> P' ( y ) ) $=
  
  v-x v-y t-var  
  v-x w-ph qt-all w-qt  
  v-x w-ph qt-all w-qt  
  v-x t-var p1-p w-p1  
  v-y t-var p1-p w-p1   cn-imp

  v-x v-y t-var w-ph qt-all
  sf-stop

  v-x v-y t-var v-x t-var v-y t-var p1-p
  v-x v-y t-var
  st-hit
  sf-p1

  sf-bin

  $.

${
  $d x y $.
  $d y a0 $.
  es109 $p subF ( A. y P'' ( x , y ) ) [ x / a0 ] ~=~ ( A. y P'' ( a0 , y ) ) $=
    
    v-x v-y c-a t-con v-x t-var v-y t-var p2-p w-p2 c-a t-con v-y t-var p2-p w-p2 qt-all
    v-x c-a t-con v-x t-var c-a t-con v-y t-var v-y t-var p2-p 
    v-x c-a t-con
    st-hit
    v-y v-x c-a t-con
    st-miss
    sf-p2
    sf-cross

    $.
$}

${
  $d x y z $.
  $d z P'' $.
  es110 $p subF ( A. y P'' ( x , y ) ) [ x / y ] ~=~ ( A. z P'' ( y , z ) ) $=
    
    v-x v-y v-z v-y t-var
    v-x t-var v-y t-var p2-p w-p2
    v-x t-var v-z t-var p2-p w-p2
    v-y t-var v-z t-var p2-p w-p2
    qt-all

    v-y v-z t-var v-x t-var v-x t-var v-y t-var v-z t-var p2-p
    v-x v-y v-z t-var
    st-miss
    v-y v-z t-var
    st-hit
    sf-p2

    v-x v-y t-var v-x t-var v-y t-var v-z t-var v-z t-var p2-p
    v-x v-y t-var
    st-hit
    v-z v-x v-y t-var
    st-miss
    sf-p2

    sf-rename
    
    $.
$}

























