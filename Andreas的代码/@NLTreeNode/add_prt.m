function nd = add_prt(nd, prt)
  nd.nprnt = nd.nprnt + 1;
  nd.parents = {nd.parents;prt};
end%function
