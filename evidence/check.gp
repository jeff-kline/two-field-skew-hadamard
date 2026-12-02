\\ Run with gp -fq -s 160M evidence/check.gp. All operations are exact.
\\ The finite points are 0, 1, g, ..., g^(s-2). Infinity is the last point.
read("evidence/paley.gp");

outer(p) = {
  if(p % 8 != 5, error("quartic character has wrong parity"));
  my(v = fieldpoints(p), ex = Map(), h, a, b, hist);
  for(j=2,p, mapput(ex,v[j],(j-2)%4));
  if(mapget(ex,-v[2]) != 2, error("outer skewness"));
  \\ The border is orthogonal to each finite row since every phase occurs equally.
  \\ By translation, test the rows indexed by 0 and by each nonzero h.
  for(i=2,p,
    h=v[i]; hist=[0,0,0,0];
    for(j=1,p, if(v[j]!=0 && v[j]!=h,
      a=mapget(ex,-v[j]); b=mapget(ex,h-v[j]);
      hist[1+(a-b)%4]++));
    if(hist[1]-hist[3]!=-1 || hist[2]!=hist[4],error("outer row Gram")));
  1;
}

phasearray(points, power) = {
  my(p=#points, ex=Map());
  for(i=2,p,mapput(ex,points[i],(power*(i-2))%4));
  matrix(p+1,p+1,i,j,if(i==j,-1,if(i==p+1,0,if(j==p+1,2,
    mapget(ex,points[i]-points[j])))));
}

materialize(phases, blocks) = {
  my(m=matsize(blocks[1])[1], n=matsize(phases)[1]*m);
  matrix(n,n,i,j,
    my(k=phases[(i-1)\m+1,(j-1)\m+1], r=(i-1)%m+1, c=(j-1)%m+1);
    if(k==-1,blocks[1][r,c],(-1)^(k\2)*blocks[2+k%2][r,c]));
}

towercontrol() = {
  my(K=fieldpoints(5), L=fieldpoints(125), idx=Map(), incl=ffembed(K[3],L[3]));
  for(i=1,#L,mapput(idx,L[i],i));
  my(coords=concat(vector(#K,i,mapget(idx,ffmap(incl,K[i]))),[#L+1]));
  \\ If the embedded generator is g^a, twisting by a gives i^(a*a)=i.
  my(power=(coords[3]-2)%4);
  if(power%2==0,error("incompatible generators"));
  my(blocks=inner(3,1), small=materialize(phasearray(K,1),blocks));
  my(big=materialize(phasearray(L,power),blocks));
  my(pos=vector(24,i,4*(coords[(i-1)\4+1]-1)+(i-1)%4+1));
  for(i=1,24,for(j=1,24,if(abs(small[i,j])!=1,error("sign entry"))));
  if(small+small~!=2*matid(24) || small*small~!=24*matid(24),error("order 24"));
  if(vecextract(big,pos,pos)!=small,error("tower restriction"));
  print("Order 24: sign, skew and Gram PASS; principal inclusion 24 in 504 PASS");
}

\\ Test Pender's four half-blocks in every signed coordinate basis with C=g,
\\ modulo simultaneous signed permutation of the half-size coordinates.
penderbases(q) = {
  my(m=q+1, n=m/2, b=inner(q,1), C=b[3]*b[2]~/m, pairs=List());
  my(first=vector(n,j,j), last=vector(n,j,n+j), I=matid(n));
  my(g=matconcat([0*I,I;-I,0*I]), count=0);
  for(j=1,m,for(i=j+1,m,if(C[i,j],listput(pairs,[j,i]))));
  if(#pairs!=n,error("coordinate pairs"));
  for(mask=0,2^n-1,
    my(indices=vector(n,j,pairs[j][1+bittest(mask,j-1)]));
    my(E=vecextract(matid(m),vector(m,i,i),indices), S=concat(E,-C*E));
    if(S~*C*S!=g,error("rotation basis"));
    my(a=S~*b[1]*S, h=S~*b[2]*S);
    my(blocks=[vecextract(a,first,first),vecextract(a,first,last),
               vecextract(h,first,first),vecextract(h,first,last)]);
    my(U=blocks[1],V=blocks[2],X=blocks[3],Y=blocks[4]);
    if(a!=matconcat([U,V;-V,U]) || h!=matconcat([X,Y;Y,-X]),error("array form"));
    if(U*U~+V*V~!=m*I || X*X~+Y*Y~!=m*I,error("suitability"));
    my(pass=1);
    for(i=1,3,for(j=i+1,4,
      if(blocks[i]*blocks[j]~!=blocks[j]*blocks[i]~,pass=0)));
    count+=pass);
  count;
}

runchecks() = {
  my(rows=[[173,19],[181,19],[61,67],[13,331],[109,43],[37,131],[181,27],
           [277,19],[37,163],[157,43],[13,523],[13,547],[277,27],[397,19],
           [37,243],[13,691],[349,27]], checked_p=Map(), checked_q=Map());
  my(oddparts=[435,455,527,581,605,627,637,695,779,869,917,959,973,995,
               1159,1211,1225]);
  for(i=1,#rows,
    my(p=rows[i][1],q=rows[i][2]);
    if((p+1)*(q+1)!=8*oddparts[i],error("order mismatch"));
    if(i<=14 && matsize(factor(2*oddparts[i]-1))[1]<2,error("Pender parameter"));
    if(!mapisdefined(checked_p,p),mapput(checked_p,p,outer(p)));
    if(!mapisdefined(checked_q,q),mapput(checked_q,q,inner(q)));
    print((p+1)*(q+1),"  p=",p,"  q=",q,"  structural identities PASS"));
  towercontrol();
  for(i=1,3,
    my(q=[3,7,19][i], k=penderbases(q));
    if(k!=[2,0,0][i],error("half-block count"));
    print("Pender half-blocks: q=",q,", pairwise amicable in ",k," of ",2^((q+1)/2)," choices"));
}
iferr(runchecks(),problem,print(problem);quit(1));
