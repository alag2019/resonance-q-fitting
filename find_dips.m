function i = find_dips(T,depth,sep)
%FIND_DIPS  Indices of dips at least 'depth' below the median, 'sep' points apart.
T = T(:); lev = median(T)-depth; i = [];
c = find(T < lev & T <= [inf;T(1:end-1)] & T <= [T(2:end);inf]); [~,o] = sort(T(c));
for k = c(o).', if all(abs(i-k) >= sep), i(end+1) = k; end, end %#ok<AGROW>
i = sort(i);
end
