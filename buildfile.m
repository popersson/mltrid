function plan = buildfile
%BUILDFILE Build and test the MLTRID MEX functions.

plan = buildplan(localfunctions);
plan.DefaultTasks = "test";
plan("test").Dependencies = "mex";
end

function mexTask(~)
% Compile all MEX functions and link against MATLAB's LAPACK library.

sources = ["bidsvd.c" "trideig.c" "maxeig.c"];
for source = sources
    mex("-R2017b",char(source),"-lmwlapack");
end
rehash;
end

function testTask(~)
% Run the MATLAB unit tests.

root = fileparts(mfilename("fullpath"));
oldPath = path;
pathCleanup = onCleanup(@() path(oldPath));
addpath(root);
rehash;

results = runtests(fullfile(root,"tests"));
assertSuccess(results);
end
