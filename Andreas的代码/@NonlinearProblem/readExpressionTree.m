function [cnd, prob] = readExpressionTree(prob, f)
% parameters:
%  prob: the problem to be defined (not sure why? Variables?)
%  f   : the file to read from
% return: root node of the expression tree

  prob.varnodes = cell(1,prob.nvar);
  [cnd, prob] = rreadExpressionTree(prob, f, 0);
  return; 
endfunction

function [cnd, prob] = rreadExpressionTree(prob, f, level)

  out = prob.out;
  line = fgetl(f);

  c = line(1);
  nd = NLTreeNode(-1, 0);

  if (c=='o')
    if (out>=2)
      printf("Level %d: operand: ", level);
    end%if
    tok = strsplit(line);
    op = str2num(tok{1,1}(2:end));
    if (op==0)
      if (out>=2)
        printf("+\n")
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      [c2, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "+");
      nd = add_chd(nd, c1);
      nd = add_chd(nd, c2);
      %nd.set_type("+");
      %nd.add_chd(c1);
      %nd.add_chd(c2);
    elseif (op==1)
      if (out >= 2)
        printf("-\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      [c2, prob] = rreadExpressionTree(prob, f, level+1);
      nd.set_type("-");
      nd.add_chd(c1);
      nd.add_chd(c2);
    elseif (op==2)
      if (out>=2)
        printf("*\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      [c2, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "*");
      nd = add_chd(nd, c1);
      nd = add_chd(nd, c2);
      %nd.set_type("*");
      %nd.add_chd(c1);
      %nd.add_chd(c2);
    elseif (op==3)
      if (out>=2)
        printf("/\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      [c2, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "/");
      nd = add_chd(nd, c1);
      nd = add_chd(nd, c2);
    elseif (op==4)
      if (out>=2)
        printf("%\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      [c2, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "%");
      nd = add_chd(nd, c1);
      nd = add_chd(nd, c2);
    elseif (op==5)
      if (out>=2)
        printf("^\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      [c2, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "^");
      nd = add_chd(nd, c1);
      nd = add_chd(nd, c2);
    elseif (op==15)
      if (out>=2)
        printf("abs()\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "abs")
      nd = add_chd(nd, c1)
    elseif (op==16)
      if (out>=2)
        printf("un-\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "un-")
      nd = add_chd(nd, c1)
    elseif (op==39)
      if (out>=2)
        printf("sqrt()\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "sqrt")
      nd = add_chd(nd, c1)
    elseif (op==41)
      if (out>=2)
        printf("sin()\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "sin");
      nd = add_chd(nd, c1);
    elseif (op==43)
      if (out>=2)
        printf("ln()\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "ln")
      nd = add_chd(nd, c1)
    elseif (op==44)
      if (out>=2)
        printf("exp()\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "exp");
      nd = add_chd(nd, c1);
    elseif (op==46)
      if (out>=2)
        printf("cos()\n");
      end%if
      [c1, prob] = rreadExpressionTree(prob, f, level+1);
      nd = set_type(nd, "cos")
      nd = add_chd(nd, c1)
    elseif (op==54)
      if (out>=2)
        printf("sum()\n");
      end%if
      line = fgetl(f);
      tok = strsplit(line);
      nop = str2num(tok{1,1})
      nd = set_type(nd, "sum")
      for i=1:nop
        [ci, prob] = rreadExpressionTree(prob, f, level+1);
        nd = add_chd(nd, ci);
      end%for
    else
      printf("Operator not implemented yet: %d\n",op);
      stop;
    end%if
      
  elseif (c=='n')
    tok = strsplit(line);
    const = str2num(tok{1,1}(2:end));
    if (out>=2)
      printf("Level %d: number: %f\n", level,const);
    end%if
    nd = NLTreeNode("n", const);
  elseif (c=='v')
    tok = strsplit(line);
    ix = str2num(tok{1,1}(2:end));
    if (out>=2)
      printf("Level %d: variable: %d\n",level, ix);
    end%if
    if (isempty(prob.varnodes{ix+1}))
      if (out>=2)
        printf("Not registered yet\n");
      end%if
      nd = NLTreeNode("v", ix);
      varnodes{ix+1} = nd;
    else
      nd = prob.varnodes{ix+1};
      % FIXME: unclear how the variables nodes gets assigned
      % more than one parent
    end%if
  end%if
  cnd = nd;
  return 

endfunction
