function c = eval_cons(prob, ncs, x)

if (max(ncs)>prob.ncon)
   printf("Asking for constraint %d larger than prob.ncon = %d\n", max(ncs), prob.ncon);
   printf("STOP\n");
   stop;
end%if

if (min(ncs)<=0)
   printf("Constraint indices must be positive (%d)\n", min(ncs));
   printf("STOP\n");
   stop;
end%if

c = [];
for i=1:length(ncs)
  nc = ncs(i);
  val = eval_val(prob.constraints{nc}, x);
  val = val + prob.Jlin(nc, :)*x;
  c = [c; val];
end%for

return
