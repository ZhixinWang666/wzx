function prob = NonlinearProblem(varargin)%
	

filename = varargin{1};
narg = length(varargin);
out = 0;
if (narg>=2)
   out = varargin{2};
end%if
%f = fopen("ph1sm.nl");
f = fopen(filename);

% - - - - - - - - -  reading header - - - - - - - 
% read first line: just problem name
line = fgetl(f);
tok = strsplit(line);
prob.name = tok{1,7};

% read second line: vars, constraints, objectives, ranges, eqns
line = fgetl(f);
tok = strsplit(strtrim(line));
prob.nvar = str2num(tok{1,1});
prob.ncon = str2num(tok{1,2});
prob.nobj = str2num(tok{1,3});
prob.nrange = str2num(tok{1,4});
prob.neqns = str2num(tok{1,5});

% read third line: nonlinear c/s, objectives
line = fgetl(f);
tok = strsplit(strtrim(line));
prob.nlcons = str2num(tok{1,1});
prob.nlobj = str2num(tok{1,2});

% read fourth line: network constraints: nonlinear, linear
line = fgetl(f);

% read fifth line:  nonlinear vars in constraints, objectives, both
line = fgetl(f);
tok = strsplit(strtrim(line));
prob.nlvar_cs = str2num(tok{1,1});
prob.nlvar_obj = str2num(tok{1,2});
prob.nlvar_both = str2num(tok{1,3});

% read sixth line: linear network variables; 
line = fgetl(f);

% read seventh line: discrete variables: bin, int, nonlinear (b,c,o)
line = fgetl(f);

% read eighth line: nonzeros in Jacobian, gradients
line = fgetl(f);
tok = strsplit(strtrim(line));
prob.nzjac = str2num(tok{1,1});
prob.nzgrad = str2num(tok{1,2});

% read ninth line: max name length
line = fgetl(f);

% read tenth line: common exprs
line = fgetl(f);

if (out>=1)
    printf("Defining nonlinear problem with ");
    printf("nvar = %d, ncon = %d\n", prob.nvar, prob.ncon);
end%if

prob.out = out;

if (out>2)
  prob
end%if
% - - - - - - - - -  end of reading header - - - - - - - 
% declare problem arrays

prob.bl = zeros(prob.nvar, 1);
prob.bu = inf*ones(prob.nvar, 1);
prob.cl = zeros(prob.ncon, 1);
prob.cu = inf*ones(prob.ncon, 1);

prob.constraints = {};
prob.objective = {};
prob.varnodes = {};

prob.glin = zeros(prob.nvar, 1);  % linear part of objective gradient
prob.Jlin = zeros(prob.ncon,prob.nvar); % lin part of Jacobian
prob.colpts = [];

prob.sense = 1;

prob = class(prob, 'NonlinearProblem');

% Master loop to read the remaining segments
while (true)
  line = fgetl(f);
  if (line==-1)
    return;
  end%if
  line = strtrim(line);

    if (line(1)=='b')
        % read the b-section: table 17: bounds on variables

        for i=1:prob.nvar
            l1 = strtrim(fgetl(f));
            [prob.bl(i), prob.bu(i)] = setBoundsFromLine(prob, l1);
            if (out>=2)
                printf("Set bounds var %d: %g %g\n",i, prob.bl(i), prob.bu(i))
	    end%if
	end%for
    elseif (line(1)=='r')
	% read the r-section: table 17: bounds on constraints

        for i=1:prob.ncon
            l1 = strtrim(fgetl(f));
            [prob.cl(i), prob.cu(i)] = setBoundsFromLine(prob, l1);
            if (out>=2)
                printf("Set bounds con %d: %g %g\n",i, prob.cl(i), prob.cu(i));
	    end%if
	end%for
    elseif (line(1)=='k')
        % read the k-section: table 19/20: columns pointers for J
        prob.colpts = [];
        npts = str2num(line(2:end));
        if (npts~=prob.nvar-1)
            printf("Wrong number in k section\n");
            stop
	end%if
        for i=1:npts
            l1 = strtrim(fgetl(f));
            prob.colpts = [prob.colpts; str2num(l1)];
	end%for
        if (out>=2)
            printf("Column pointers are:\n");
            disp(prob.colpts)
	end%if
    elseif (line(1)=='C')
        tok = strsplit(line);
	ncstr = tok{1,1};
        nc = str2num(ncstr(2:end));
        if (out>=2)
            printf("Defining constraint %d\n",nc)
	end%if
        [cnd, prob] = readExpressionTree(prob, f);
        prob.constraints{1,end+1} = cnd;
        
    elseif (line(1)=='O')
        tok = strsplit(line);
        nc = str2num(tok{1,1}(2:end));
        if (out>=2)
          printf("Defining objective %d\n",nc);
	end%if
        prob.sense = 1;  % by default minimize
        if (str2num(tok{1,2})==1)
          prob.sense = -1;
	end%if
        ond = readExpressionTree(prob, f);
        prob.objective{1,end+1} = ond;
    elseif (line(1)=='J')
        tok = strsplit(line);
        nj = str2num(tok{1,1}(2:end));
        if (out>=2)
          printf("Reading J (Jacobian) section: constraint %d\n",nj);
	end%if
        cnt = str2num(tok{1,2});
        for i=1:cnt
          l1 = strtrim(fgetl(f));
          tok1 = strsplit(l1);
          ix = str2num(tok1{1,1}); % is the variable index
          nty = str2num(tok1{1,2}); % is the Jacobian entry
          prob.Jlin(nj+1,ix+1) = nty;
	end%for
    elseif (line(1)=='G')
        tok = strsplit(line);
        ng = str2num(tok{1,1}(2:end));
        cnt = str2num(tok{1,2});
        if (out>=2)
          printf("Reading G (objective gradient) section: objective %d\n",ng);
	end%if
        for i=1:cnt
          l1 = strtrim(fgetl(f));
          tok1 = strsplit(l1);
          ix = str2num(tok1{1,1}); % is the variable index
          nty = str2num(tok1{1,2}); % is the gradient entry
          prob.glin(ix+1) = nty;
	end%for
   end%if
end%while
	
if (out>=2)
  printf("J = \n");
  prob.Jlin
  printf("G = \n");
  prob.glin
end%if
f.close()
