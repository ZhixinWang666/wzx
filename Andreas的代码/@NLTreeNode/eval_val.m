function val = eval_val(nd, x)

if (nd.nchd>=1)
  f1 = eval_val(nd.children{1}, x);
end%if
if (nd.nchd>=2)
  f2 = eval_val(nd.children{2}, x);
end%if
switch(nd.type)
  case{"n"}
     val = nd.data;
  case{"v"}
     ix = nd.data;
     %print("v node: ix= %d, %f"%(ix, x[ix]))
     val = x(ix+1);
  case{"+"}
     val = f1+f2;
  case{"-"}
     val = f1-f2;
  case{"un-"}
     val = -f1;
  case{"*"}
     val = f1*f2;
  case{"/"}
     val = f1/f2;
  case{"^"}
     val = f1^f2;
  case{"exp"}
     val = exp(f1);
  case{"sin"}
     val = sin(f1);
  case{"sum"}
     val = 0;
     for i=1:nd.nchd
       fi = eval_val(nd.children{1,i}, x);
       val = val + fi;
     end%for
  otherwise
    printf("eval_val(): Operation not implemented yet: ")
    disp(self.type)
    stop;
end%switch

return
