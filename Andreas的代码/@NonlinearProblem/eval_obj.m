function f = eval_obj(prob, x)

f = eval_val(prob.objective{1}, x);
f = f + prob.glin'*x;
return
