#!/bin/sh
set -eu
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir evidence
ruby "$here/evidence/seed.rb" > evidence/seed-146.txt
"${CXX:-c++}" -O3 -std=c++20 "$here/evidence/check.cpp" -o check
cp "$here/evidence/paley.gp" .
for q in 43 67; do
    cat > inner.gp <<EOF
read("paley.gp");
emit(q)={my(b=inner(q,1));print(q);for(k=1,3,for(r=1,q+1,print(Strchr(vector(q+1,c,if(b[k][r,c]==1,43,45))))))};
iferr(emit($q),e,print(e);quit(1));
quit;
EOF
    gp -fq -D nbthreads=1 inner.gp > blocks
    ./check 146 "$q" blocks
done
