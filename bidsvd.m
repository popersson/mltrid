%BIDSVD Singular values/vectors of bidiagonal matrix.
%   S = BIDSVD(D,E) is a vector containing the singular values of a square
%   bidiagonal matrix with diagonal elements D and superdiagonal elements E.
%   D and E should be real vectors of length N and N-1, respectively, where
%   N is the size of the matrix. S is a real vector of length N.
%
%   [S,U,VT] = BIDSVD(D,E) also returns N-by-N orthogonal matrices U and VT
%   which contain the left and right singular vectors.
%
%   Example:
%      % Test problem
%      n = 100; d = randn(n,1); e = randn(n-1,1);
%      B = diag(d,0) + diag(e,1);  % Full bidiagonal matrix
%      [U,S,V] = svd(B);           % Full matrix SVD factorization (slow!)
%
%      s = bidsvd(d,e);
%      norm(s - diag(S))           % Should be small
%
%      [s,U,VT] = bidsvd(d,e);
%      B1 = U * diag(s) * VT;      % Reconstruct original matrix
%      norm(B - B1)                % Should be small

%   P.-O. Persson <persson@berkeley.edu>
%   Department of Mathematics, UC Berkeley

error('No mex-file found for this platform.')
