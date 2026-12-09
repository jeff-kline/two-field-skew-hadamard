\\ Quartic-character seed for p = 37 (37 = 5 mod 8; 2 is a primitive root mod 37).
\\ Index 0 is infinity (row phase 0, column phase 2); indices 1..37 are the field
\\ elements 0..36. Entry (x,y) is the discrete log base 2 of x-y, mod 4.
p = 37;
g = Mod(2,p);
cell(i,j) = {
  if(i==j, return(46));
  if(i==0, return(48));
  if(j==0, return(50));
  48 + znlog(Mod((i-1)-(j-1), p), g) % 4;
}
{
if(znorder(g) != p-1, error("2 not primitive"));
for(i=0, p, print(Strchr(vector(p+1, jj, cell(i, jj-1)))));
}
quit;
