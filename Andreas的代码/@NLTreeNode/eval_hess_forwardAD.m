function [H, gd, val] = eval_hess_forwardAD(nd, x)

out = 0;
n = length(x); % get dimension of x

if (nd.nchd>=1)
  [H1, gd1, f1] = eval_hess_forwardAD(nd.children{1}, x);
end%if
if (nd.nchd>=2)
  [H2, gd2, f2] = eval_hess_forwardAD(nd.children{2}, x);
end%if
val = 0;

switch(nd.type)

 case{"n"}
     %print("n node: %f"%(self.data))
     val = nd.data;
     gd = zeros(n, 1);
     H = zeros(n);
 case{"v"}
     ix = nd.data;
     if (out>=1)
       printf("v node: ix= %d, %f", ix, x(ix+1));
     end%if
     val = x(ix+1);
     gd = zeros(n, 1);
     gd(ix+1) = 1;
     if (out>=1)
       x(ix+1)
       gd
     end%if
     H = zeros(n);
 case{"+"}
     if (out>=1)
       printf("+ node: %f+%f = %f\n", f1, f2, f1+f2);
       f1+f2
       gd1+gd2
       H1+H2
     end%if
     val = f1+f2;
     gd  = gd1+gd2;
     H   = H1+H2;
 case{"-"}
     if (out>=1)
       printf("- node: %f-%f = %f\n", f1, f2, f1-f2);
       f1-f2
       gd1-gd2
       H1-H2
     end%if
     val = f1-f2;
     gd  = gd1-gd2;
     H   = H1-H2;
 case{"un-"}
   val = -f1;
   gd  = -gd1;
   H   = -H1;
 case{"*"}
   if (out>=1)
     printf("* node:\n")
     f1*f2
     f2*gd1
     f1*gd2
   end%if
   val = f1*f2;
   gd  = f2*gd1+f1*gd2;
   H = f1*H2 + f2*H1 + gd1*gd2' + gd2*gd1';
 case{"^"}
     if (out>=1)
       printf("Eval grad ^ node\n")
     end%if
     if (out>=1)
       printf("f1 = %f, gd1 = \n", f1);
       gd1
       printf("f2 = %f, gd2 = \n", f2);
       gd2
     end%if
     %print("+ node: %f+%f = %f"%(f1, f2, f1+f2))
     val = f1^f2;
     gd = f2*(f1^(f2-1))*gd1;
     if (norm(gd2)>1e-6)
       gd = gd + (f1^f2)*log(f1)*gd2;
     end%if
     val;
     gd;
     H = f2*(f1^(f2-2))*(f1*H1 + (f2-1)*gd1*gd1');
     if (norm(gd2)>1e-6)
       printf("Operation not implemented yet: ")
       printf("Hessian for ^ with non-constant exponent\n")
     end%if
 case{"sum"}
     val = 0;
     gd = zeros(n,1);
     H = zeros(n);
     for i=1:nd.nchd
       [Hi, gdi, fi] = eval_hess_forwardAD(nd.children{i}, x);
       val = val + fi;
       gd = gd + gdi;
       H = H + Hi;
     end%for
 otherwise
     printf("eval_hess(): Operation not implemented yet:\n")
     nd.type
     stop;
end%switch

return

end%function
