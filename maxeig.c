#include "mex.h"

/*
   MAXEIG Largest eigenvalue of symmetric tridiagonal matrix.

   P.-O. Persson <persson@berkeley.edu>
   Department of Mathematics, UC Berkeley
*/

#if !defined(_WIN32)
#define dstebz dstebz_
#endif

extern void dstebz(char*, char*, mwSignedIndex*, double*, double*,
                   mwSignedIndex*, mwSignedIndex*, double*, double*, double*,
                   mwSignedIndex*, mwSignedIndex*, double*, mwSignedIndex*,
                   mwSignedIndex*, double*, mwSignedIndex*, mwSignedIndex*);

void mexFunction(int nlhs, mxArray *plhs[],
                 int nrhs, const mxArray *prhs[])
{
    double *D, *E, *W, *work;
    double vl = 0.0, vu = 0.0, abstol = 0.0;
    mwSignedIndex *iblock, *isplit, *iwork;
    mwSignedIndex nlapack, m, info, nsplit;
    mwSize n;

    if (nrhs != 2)
        mexErrMsgTxt("Must have exactly two input arguments.");
    if (nlhs != 1)
        mexErrMsgTxt("Must have exactly one output argument.");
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

    D = mxGetPr(prhs[0]);
    E = mxGetPr(prhs[1]);
    W = mxCalloc(n, sizeof(double));
    iblock = mxCalloc(n, sizeof(mwSignedIndex));
    isplit = mxCalloc(n, sizeof(mwSignedIndex));
    work = mxCalloc(4*n, sizeof(double));
    iwork = mxCalloc(3*n, sizeof(mwSignedIndex));

    dstebz("I", "B", &nlapack, &vl, &vu, &nlapack, &nlapack, &abstol,
           D, E, &m, &nsplit, W, iblock, isplit, work, iwork, &info);

    plhs[0] = mxCreateDoubleScalar(W[0]);

    mxFree(iwork);
    mxFree(work);
    mxFree(isplit);
    mxFree(iblock);
    mxFree(W);

    if (info)
        mexErrMsgTxt("Error in DSTEBZ.");
}
