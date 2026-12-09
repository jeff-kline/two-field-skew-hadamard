read("evidence/paley.gp");

exportblocks() = {
  my(fields = [243,523,211,131,691,163,523]);
  for(i=1,#fields,
    my(q=fields[i], blocks=inner(q,1), m=q+1);
    print(q);
    for(b=1,3,
      for(r=1,m,print(Strchr(vector(m,c,if(blocks[b][r,c]==1,43,
        if(blocks[b][r,c]==-1,45,error("non-sign block entry")))))))));
}
iferr(exportblocks(),problem,print(problem);quit(1));
