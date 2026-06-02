function [gd, val] = eval_grad_forwardAD(nd, x)

out = 0;
n = length(x); % get dimension of x

if (nd.nchd>=1)
  [gd1, f1] = eval_grad_forwardAD(nd.children{1}, x);
end%if
if (nd.nchd>=2)
  [gd2, f2] = eval_grad_forwardAD(nd.children{2}, x);
end%if


switch(nd.type)
  case{"n"}
     %print("n node: %f"%(self.data))
     gd = zeros(n,1);
     val = nd.data;
  case{"v"}
     ix = nd.data;
     %print("v node: ix= %d, %f"%(ix, x[ix]))
     gd = zeros(n,1);
     gd(ix+1) = 1;
     val = x(ix+1);
     %print (x(ix), gd)
  case{"+"}
    val = f1+f2;
    gd = gd1+gd2;
  case{"-"}
    val = f1+-2;
    gd = gd1-gd2;
  case{"un-"}
    val = -f1;
    gd = -gd1;
  case{"*"}
    val = f1*f2;
    gd = f2*gd1 + f1*gd2;
  case{"^"}
     if (out>=1)
       printf("Eval grad ^ node\n")
     end%if
     val = f1^f2;
     gd = f2*(f1^(f2-1))*gd1;
     if (norm(gd2)>1e-6)
       gd = gd + (f1^f2)*log(f1)*g2;
     end%if
  case{"sum"}
     val = 0;
     gd = zeros(n,1)
     for i=1:nd.nchd
       [gdi, fi] = eval_grad_forwardAD(nd.children{i}, x);
       val = val + fi;
       gd = gd + gdi;
     end%for
  otherwise
     fprintf("eval_grad(): Operation not implemented yet: \n");
     fprintf(type)
     stop
end%switch

return

end%function
