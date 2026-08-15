#include "mex.h"
#include <string.h>

/*
   TRIDEIG Eigenvalues/vectors of symmetric tridiagonal matrix.

   P.-O. Persson <persson@berkeley.edu>
   Department of Mathematics, UC Berkeley
*/

#if !defined(_WIN32)
#define dsteqr dsteqr_
#endif

extern void dsteqr(char*, mwSignedIndex*, double*, double*, double*,
                   mwSignedIndex*, double*, mwSignedIndex*);

void mexFunction(int nlhs, mxArray *plhs[],
                 int nrhs, const mxArray *prhs[])
{
    double *D, *E, *work;
    mwSize n;
    mwSignedIndex nlapack, info, o = 1;
    int do_vectors = 0;

    if (nrhs != 2)
        mexErrMsgTxt("Must have exactly two input arguments.");

    if (nlhs == 1)
        ;
    else if (nlhs == 2)
        do_vectors = 1;
    else
        mexErrMsgTxt("Must have either 1 or 2 output arguments.");

    if (!mxIsDouble(prhs[0]) || !mxIsDouble(prhs[1]))
        mexErrMsgTxt("Both inputs must be double arrays.");
    if (mxIsComplex(prhs[0]) || mxIsComplex(prhs[1]))
        mexErrMsgTxt("Both inputs must be real.");
    if (mxGetM(prhs[0]) != 1 && mxGetN(prhs[0]) != 1)
        mexErrMsgTxt("First input must be a vector.");
    if (mxGetM(prhs[1]) != 1 && mxGetN(prhs[1]) != 1)
        mexErrMsgTxt("Second input must be a vector.");

    n = mxGetNumberOfElements(prhs[0]);
    nlapack = (mwSignedIndex)n;

    if (mxGetNumberOfElements(prhs[1]) != n-1)
        mexErrMsgTxt("The input vectors must have length N and N-1.");

    plhs[0] = mxDuplicateArray(prhs[0]);
    D = mxGetPr(plhs[0]);
    E = mxCalloc(n, sizeof(double));
    memcpy(E, mxGetPr(prhs[1]), (n-1)*sizeof(double));

    if (do_vectors) {
        double *V;

        plhs[1] = mxCreateDoubleMatrix(n, n, mxREAL);
        V = mxGetPr(plhs[1]);
        work = mxCalloc(2*n, sizeof(double));

        dsteqr("I", &nlapack, D, E, V, &nlapack, work, &info);

        mxFree(work);
    }
    else {
        dsteqr("N", &nlapack, D, E, 0, &o, 0, &info);
    }

    mxFree(E);
    if (info)
        mexErrMsgTxt("No convergence in DSTEQR.");
}
