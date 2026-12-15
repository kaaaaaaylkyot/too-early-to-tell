function [new, dates, first] = load_omicron(cfg)
% LOAD_OMICRON  Daily new reported cases in the Philippines, from the JHU file.
%   The file holds running totals. New cases = total today - total yesterday.
%   first = position of day 1 (cfg.e3.start) in new.
fid = fopen(cfg.data_file, 'r');
if fid < 0, error('Cannot find %s. Is the data folder here?', cfg.data_file); end
head = strsplit(strtrim(fgetl(fid)), ',', 'CollapseDelimiters', false);
row  = strsplit(strtrim(fgetl(fid)), ',', 'CollapseDelimiters', false);
fclose(fid);
if ~strcmp(row{2}, 'Philippines'), error('The second line must be the Philippines row.'); end
total = str2double(row(5:end)).';
new = [total(1); diff(total)];
dates = head(5:end);                                 % written month/day/year, e.g. 12/28/21
d = cfg.e3.start;
first = find(strcmp(dates, sprintf('%d/%d/%02d', d(2), d(3), mod(d(1), 100))));
fid = fopen(cfg.clean_file, 'w');                    % the 63 days we use, easy to read
fprintf(fid, 'day,date,new_cases\n');
for k = 1:cfg.e3.ndays, fprintf(fid, '%d,%s,%d\n', k, dates{first+k-1}, new(first+k-1)); end
fclose(fid);
end
