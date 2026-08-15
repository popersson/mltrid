%MAXEIG Largest eigenvalue of symmetric tridiagonal matrix.
%   L = MAXEIG(D,S) computes the largest eigenvalue of a square symmetric
%   tridiagonal matrix with diagonal elements D and subdiagonal elements S.
%   D and S should be real vectors of length N and N-1, respectively, where
%   N is the size of the matrix.
%
%   Example:
%      % Test problem
%      n = 100; d = randn(n,1); s = randn(n-1,1);
%      T = diag(d,0) + diag(s,1) + diag(s,-1);  % Full tridiagonal matrix
%
%      l = maxeig(d,s);
%      abs(l - max(eig(T)))                     % Should be small

%   P.-O. Persson <persson@berkeley.edu>
%   Department of Mathematics, UC Berkeley

error('No mex-file found for this platform.')
