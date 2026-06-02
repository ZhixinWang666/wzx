function H = eval_hesslag(prob, lam, x)
% Evaluates the Hessian of the Lagrangian of the problem
%     d^2/dx^2 [f(x) + sum \lam_i c(i)]
%
% - prob: structure/object describing the problem (NonlinearProblem) 
% - lam : Lagrange multipliers
% - x   : point to evaluate


if (length(lam)~=prob.ncon)
   printf("Dimension of lam must equal number of constraint: %d vs %d\n", length(lam), prob.ncon);
   printf("STOP\n");
   stop;
end%if


H = eval_hess_forwardAD(prob.objective{1}, x);
for i=1:prob.ncon
  H = H + lam(i)*eval_hess_forwardAD(prob.constraints{i}, x);
end%for

return
