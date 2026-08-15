%TRIDEIG Eigenvalues/vectors of symmetric tridiagonal matrix.
%   E = TRIDEIG(D,S) is a vector containing the eigenvalues of a square
%   symmetric tridiagonal matrix with diagonal elements D and subdiagonal
%   elements S. D and S should be real vectors of length N and N-1,
%   respectively, where N is the size of the matrix. E is a real vector of
%   length N.
%
%   [E,V] = TRIDEIG(D,S) also returns an N-by-N orthogonal matrix V whose
%   columns are the eigenvectors corresponding to E.
%
%   Example:
%      % Test problem
%      n = 100; d = randn(n,1); s = randn(n-1,1);
%      T = diag(d,0) + diag(s,1) + diag(s,-1);  % Full tridiagonal matrix
%      [V0,D0] = eig(T);                        % Full matrix eigensolve (slow!)
%
%      e = trideig(d,s);
%      norm(e - diag(D0))                       % Should be small
%
%      [e,V] = trideig(d,s);
%      T1 = V * diag(e) * V';                   % Reconstruct original matrix
%      norm(T - T1)                             % Should be small

%   P.-O. Persson <persson@berkeley.edu>
%   Department of Mathematics, UC Berkeley

error('No mex-file found for this platform.')
