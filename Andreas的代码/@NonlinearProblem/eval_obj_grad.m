function gd = eval_obj_grad(prob, x)

gd = eval_grad_forwardAD(prob.objective{1}, x);
gd = gd + prob.glin;
return
