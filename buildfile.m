function plan = buildfile
%BUILDFILE Build and test the MLTRID MEX functions.

plan = buildplan(localfunctions);
plan.DefaultTasks = "test";
plan("test").Dependencies = "mex";
end

function mexTask(~)
% Compile all MEX functions and link against MATLAB's LAPACK library.

if isunix && ~ismac
    platformOptions = {'LDFLAGS=$LDFLAGS -Wl,-z,noexecstack'};
else
    platformOptions = {};
end

sources = ["bidsvd.c" "trideig.c" "maxeig.c"];
for source = sources
    mex('-R2017b',char(source),'-lmwlapack',platformOptions{:});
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
