function jac = eval_jac_val(prob, ncs, x)
% Evaluates a (slice) of the Jacobian (first derivative) of the constraints
% - prob: structure/object describing the problem (NonlinearProblem) 
% - ncs : list of constraints
% - x   : point to evaluate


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

jac = [];
for i=1:length(ncs)
  nc = ncs(i);
  gd = eval_grad_forwardAD(prob.constraints{nc}, x);
  gd = gd + prob.Jlin(nc,:)';
  jac = [jac gd];
end%for

return
