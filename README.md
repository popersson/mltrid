# MLTRID

[![CI](https://github.com/popersson/mltrid/actions/workflows/ci.yml/badge.svg)](https://github.com/popersson/mltrid/actions/workflows/ci.yml)

MLTRID provides three small MATLAB MEX interfaces to LAPACK routines for
structured eigenvalue and singular-value problems:

- `trideig` computes all eigenvalues, and optionally eigenvectors, of a real
  symmetric tridiagonal matrix.
- `bidsvd` computes all singular values, and optionally singular vectors, of a
  real bidiagonal matrix.
- `maxeig` computes the largest eigenvalue of a real symmetric tridiagonal
  matrix.

The routines operate directly on the diagonal and off-diagonal vectors, avoiding
the cost of forming and processing a full matrix.

## Download

Download the ZIP file from the
[latest release](https://github.com/popersson/mltrid/releases/latest), extract it,
and add the extracted directory to the MATLAB path:

```matlab
addpath('/path/to/mltrid')
```

Each release contains precompiled MEX files for Linux x86-64, Windows x86-64,
and macOS Apple silicon. MATLAB automatically selects the binary for the current
platform.

To build from source instead, clone the repository and run the MATLAB build
tool from its root directory:

```console
git clone https://github.com/popersson/mltrid.git
cd mltrid
matlab -batch "buildtool test"
```

Building requires MATLAB R2022b or later and a supported C compiler. The MEX
files use the LAPACK library included with MATLAB and require no additional
toolboxes.

## Usage

```matlab
lambda = trideig(d,e);       % Eigenvalues
[lambda,V] = trideig(d,e);   % Eigenvalues and eigenvectors

s = bidsvd(d,e);             % Singular values
[s,U,VT] = bidsvd(d,e);      % Singular values and singular vectors

lambda_max = maxeig(d,e);    % Largest eigenvalue
```

Use `help trideig`, `help bidsvd`, or `help maxeig` for complete descriptions
and examples.

## Example

Consider the 1000-by-1000 symmetric tridiagonal matrix

![Symmetric tridiagonal test matrix](docs/img/eq1.png)

Its eigenvalues can be computed and plotted without forming the full matrix:

```matlab
n = 1000;
lambda = trideig(2*ones(n,1),-ones(n-1,1));
plot(lambda)
```

![Plot of the eigenvalues](docs/img/plt1.png)

The exact eigenvalues are

![Exact eigenvalue formula](docs/img/eq2.png)

and the numerical error is close to machine precision:

```matlab
lambda_exact = 2 - 2*cos(pi*(1:n)'/(n+1));
norm(lambda-lambda_exact,inf)
```

## License

MLTRID is distributed under the [MIT License](LICENSE).

Per-Olof Persson
Department of Mathematics, UC Berkeley
<persson@berkeley.edu>
