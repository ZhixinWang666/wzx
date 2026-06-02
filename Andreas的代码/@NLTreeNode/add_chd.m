function nd = add_chd(nd, chd)
  nd.nchd = nd.nchd + 1;
  nd.children{1,end+1} = chd;
  add_prt(chd, nd);
end%function
