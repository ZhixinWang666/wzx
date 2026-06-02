function f = eval_cons_val(prob, nc, x)

if (nc>prob.ncon)
   printf("Asking for constraint %d larger than prob.ncon = %d\n", nc, prob.ncon);
   printf("STOP\n");
   stop;
end%if

f = eval_val(prob.constraints{nc}, x);
f = f + prob.Jlin(nc, :)*x;
return
