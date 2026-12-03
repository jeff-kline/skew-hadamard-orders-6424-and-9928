fieldpoints(s) = {
  my(f = factor(s));
  if(matsize(f)[1] != 1, error("expected a prime power"));
  my(t = ffgen(ffinit(f[1,1], f[1,2])), g = ffprimroot(t));
  concat([0*t], vector(s-1, j, g^(j-1)));
}

inner(q, blocks=0) = {
  if(q%4!=3,error("inner field has wrong parity"));
  my(v=fieldpoints(q), idx=Map(), eta=Map(), n=q+1);
  my(core, rot=vector(n), rs=vector(n), ref=vector(n), fs=vector(n));
  for(i=1,q, mapput(idx,v[i],i); mapput(eta,v[i],if(i==1,0,(-1)^(i-2))));
  core=matrix(n,n,i,j,if(i==n,j!=n,if(j==n,-1,mapget(eta,v[i]-v[j]))));
  if(core+core~!=0,error("inner skewness"));
  \\ Translation of the finite points preserves the core and fixes infinity.
  \\ These two rows of the Gram cover all ordered pairs up to that action.
  my(gramrows=vecextract(core,[1,n],vector(n,j,j))*core~);
  if(gramrows!=q*vecextract(matid(n),[1,n],vector(n,j,j)),error("inner Gram"));
  for(i=1,q,
    if(i==1, rot[i]=n; rs[i]=-1,
      rot[i]=mapget(idx,-1/v[i]); rs[i]=mapget(eta,v[i]));
    ref[i]=mapget(idx,-v[i]); fs[i]=-1);
  rot[n]=1; rs[n]=1; ref[n]=n; fs[n]=1;
  for(i=1,n,
    if(rot[rot[i]]!=i || rs[i]*rs[rot[i]]!=-1,error("rotation square"));
    if(ref[ref[i]]!=i || fs[i]*fs[ref[i]]!=1,error("reflection square"));
    if(rot[ref[i]]!=ref[rot[i]] || fs[i]*rs[ref[i]]!=-rs[i]*fs[rot[i]],
      error("reflection and rotation"));
    for(j=1,n,
      if(core[rot[i],rot[j]]!=rs[i]*rs[j]*core[i,j],error("core rotation"));
      if(core[ref[i],ref[j]]!=-fs[i]*fs[j]*core[i,j],error("core reflection"))));
  if(!blocks, return(1));
  my(A=matid(n)+core);
  [A, matrix(n,n,i,j,fs[i]*A[ref[i],j]),
      matrix(n,n,i,j,fs[i]*rs[ref[i]]*A[rot[ref[i]],j])];
}
