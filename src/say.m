function say(fid, varargin)
% SAY  Print the same text to the Command Window and to the results file.
fprintf(varargin{:});
fprintf(fid, varargin{:});
if exist('OCTAVE_VERSION', 'builtin'), fflush(stdout); end
end
