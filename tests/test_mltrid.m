function tests = test_mltrid
tests = functiontests(localfunctions);
end

function testTrideig(testCase)
n = 40;
d = linspace(-1,2,n)' + 0.1*sin((1:n)');
e = 0.4*cos((1:(n-1))');
T = diag(d) + diag(e,1) + diag(e,-1);
lambdaExact = eig(T);

lambda = trideig(d,e);
[lambdaVectors,V] = trideig(d,e);

verifyLessThan(testCase,norm(lambda-lambdaExact,inf),1e-11);
verifyLessThan(testCase,norm(lambdaVectors-lambdaExact,inf),1e-11);
verifyLessThan(testCase,norm(T*V-V*diag(lambdaVectors),'fro'),1e-11);
verifyLessThan(testCase,norm(V'*V-eye(n),'fro'),1e-11);
end

function testBidsvd(testCase)
n = 40;
d = linspace(-2,1,n)' + 0.1*cos((1:n)');
e = 0.3*sin((1:(n-1))');
B = diag(d) + diag(e,1);
sExact = svd(B);

s = bidsvd(d,e);
[sVectors,U,VT] = bidsvd(d,e);

verifyLessThan(testCase,norm(s-sExact,inf),1e-11);
verifyLessThan(testCase,norm(sVectors-sExact,inf),1e-11);
verifyLessThan(testCase,norm(B-U*diag(sVectors)*VT,'fro'),1e-11);
verifyLessThan(testCase,norm(U'*U-eye(n),'fro'),1e-11);
verifyLessThan(testCase,norm(VT*VT'-eye(n),'fro'),1e-11);
end

function testMaxeig(testCase)
n = 40;
d = linspace(-1,2,n)' + 0.1*sin((1:n)');
e = 0.4*cos((1:(n-1))');
e(5:7:end) = 0;  % Include exact block splits.
T = diag(d) + diag(e,1) + diag(e,-1);

lambda = maxeig(d,e);

verifyLessThan(testCase,abs(lambda-max(eig(T))),1e-11);
end

function testScalarMatrices(testCase)
emptyOffDiagonal = zeros(0,1);

verifyEqual(testCase,trideig(3,emptyOffDiagonal),3);
verifyEqual(testCase,bidsvd(-3,emptyOffDiagonal),3);
verifyEqual(testCase,maxeig(3,emptyOffDiagonal),3);
end
