function nd = NLTreeNode(type, data)

nd.type = type;
nd.data = data;
nd.nchd = 0;
nd.children = {};
nd.nprnt = 0;
nd.parents = {};

nd = class(nd, 'NLTreeNode');
