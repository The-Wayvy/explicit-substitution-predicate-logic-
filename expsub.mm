$[ prop_log3.mm $]

$c var const prd1 prd2 term conn quant subT subF NF ~=~ [ ] / , A. E. $.

$v a0 x y z t s r u k P' R' S' P'' R'' S'' ph ps ch ts C0 Q0 $.

c-a $f const a0 $.

v-x $f var x $.
v-y $f var y $.
v-z $f var z $.

t-t $f term t $.
t-s $f term s $.
t-r $f term r $.
t-u $f term u $.
t-k $f term k $.

p1-p $f prd1 P' $.
p2-p $f prd2 P'' $.
p1-r $f prd1 R' $.
p2-r $f prd2 R'' $.
p1-s $f prd1 S' $.
p2-s $f prd2 S'' $.

w-ph $f wff ph $.
w-ps $f wff ps $.
w-ch $f wff ch $.
w-ts $f wff ts $.

cn-cn $f conn C0 $. $( why do we use the f instead of a $)
cn-imp $a conn -> $. 
cn-bic $a conn <-> $.
cn-and $a conn & $.
cn-ore $a conn V $.

qt-qt $f quant Q0 $. $( why do we use the f instead of a $)
qt-all $a quant A. $.
qt-exi $a quant E. $.

t-var $a term x $.
t-con $a term a0 $.
w-p1 $a wff P' ( t ) $.
w-p2 $a wff P'' ( s , u ) $. 
w-qt $a wff ( Q0 x ph ) $.
w-wsub $a wff ( ph [ x / t ] ) $.

st-hit $a subT x [ x / t ] ~=~ t $.

${
$d x y $.
st-miss $a subT x [ y / t ] ~=~ x $. 
$}
 
st-con $a subT a0 [ x / t ] ~=~ a0 $.

${
arg-sub $e subT s [ x / t ] ~=~ r $.
sf-p1 $a subF P' ( s ) [ x / t ] ~=~ P' ( r ) $.
$}

${
first-term $e subT s [ x / t ] ~=~ r $.
secnd-term $e subT u [ x / t ] ~=~ k $.
sf-p2 $a subF P'' ( s , u ) [ x / t ] ~=~ P'' ( r , k ) $.
$}

${
equiv $e subF ph [ x / t ] ~=~ ps $.
sf-neg $a subF ~ ph [ x / t ] ~=~ ~ ps $.
$}

${
equiv1 $e subF ph [ x / t ] ~=~ ps $.
equiv2 $e subF ch [ x / t ] ~=~ ts $.
sf-bin $a subF ( ph C0 ch ) [ x / t ] ~=~ ( ps C0 ts ) $.
$}

sf-id $a subF ph [ x / x ] ~=~ ph $.

${
nest1 $e subF ph [ x / t ] ~=~ ps $.
nest2 $e subF ps [ y / s ] ~=~ ch $.
sf-nested $a subF ( ph [ x / t ] ) [ y / s ] ~=~ ch  $.
$}

${
$d x ph $.
nf-fresh $a NF x ph $.
$}

nf-stop $a NF x ( Q0 x ph ) $.

${
nf-neg_ $e NF x ph $.
nf-neg $a NF x ~ ph $.
$}

${
nf-bin1 $e NF x ph $.
nf-bin2 $e NF x ps $.
nf-bin $a NF x ( ph C0 ps ) $. 
$}

${
nf-bind_ $e NF x ph $.
nf-bind $a NF x ( Q0 y ph ) $.
$}

${
$d t x $.
nf-replace $a NF x ( ph [ x / t ] ) $.
$}

${
$d t x $.
nf-sub_ $e NF x ph $.
nf-sub $a NF x ( ph [ y / t ] ) $.
$}

${
nf-unused_1 $e NF x ph $.
nf-unused_2 $e NF y ph $.
nf-unused $a NF x ( ph [ y / t ] ) $. 
$}

${
sf-unused_ $e NF x ph $. 
sf-unused $a subF ph [ x / t ] ~=~ ph $.
$}

sf-stop $a subF ( Q0 x ph ) [ x / t ] ~=~ ( Q0 x ph )  $.

${
$d y x $.
$d y t $.
sf-cross_ $e subF ph [ x / t ] ~=~ ps $.
sf-cross $a subF ( Q0 y ph ) [ x / t ] ~=~ ( Q0 y ps ) $.
$}

${
$d z x $.
$d z t $.
$d z ph $.
sf-rename.1 $e subF ph [ y / z ] ~=~ ps $.
sf-rename.2 $e subF ps [ x / t ] ~=~ ch $.
sf-rename $a subF ( Q0 y ph ) [ x / t ] ~=~ ( Q0 z ch )  $.
$}
















