function [bl, bu] = setBoundsFromLine(prob, line)

  tok = strsplit(line);
  tk0 = tok{1,1}(1);
  if (tk0=='0')
    bl = str2num(tok{1,2});
    bu = str2num(tok{1,3});
  elseif (tk0=='1')
    bl = -inf;
    bu = str2num(tok{1,2});
  elseif (tk0=='2')
    bl = str2num(tok{1,2});
    bu = inf;
  elseif (tk0=='3')
    bl = -inf;
    bu = inf;
  elseif (tk0=='4')
    bl = str2num(tok{1,2});
    bu = str2num(tok{1,2});
  elseif (tk0=='5')
    % "body complements variable"
    print("bounds type 5 not implemented")
    stop;
  else
    printf("unknown bound type: %s\n", tk0);
    stop
  end%if

return;
