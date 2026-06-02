function display(nd)
mode = 2;
if (mode==1)%
  printf("Displaying node\n");
  printf("Type = ");disp(nd.type)
  printf("Data = ");disp(nd.data)
  printf("nchd: %d\n",nd.nchd);
  printf("nprnt: %d\n",nd.nprnt);
else
    switch(nd.type)
      case {"+", "*", "-", "/", "%"}
	display(nd.children{1})
	%disp(nd.type)
	printf("%s", nd.type);
	display(nd.children{2})
      case{"cos", "sin", "exp", "ln", "sqrt", "abs"}
	disp(nd.type);
	disp("(");disp(nd.children{1});disp(")");
      case {"un-"}
	disp("-")
	display(nd.children{1})
      case {"n"}
	printf("%f",nd.data);
      case{"v"}
	printf("x%d",nd.data);
      otherwise
	disp(nd.type)
    end

end
