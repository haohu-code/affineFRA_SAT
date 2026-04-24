function satProblem = loadSATLIB(filename)
    % Open the DIMACS CNF file
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename);
    end

    satProblem.clauses = {};
    satProblem.numVars = 0;
    satProblem.numClauses = 0;

    while ~feof(fid)
        line = strtrim(fgets(fid));
        
        % Skip empty lines or comments
        if isempty(line) || startsWith(line, 'c')
            continue;
        end
        
        % Parse the problem line: p cnf [vars] [clauses]
        if startsWith(line, 'p')
            parts = strsplit(line);
            satProblem.numVars = str2double(parts{3});
            satProblem.numClauses = str2double(parts{4});
            continue;
        end
        
        % Parse clauses (lines ending in 0)
        % Note: Some files spread one clause over multiple lines
        nums = sscanf(line, '%d');
        if ~isempty(nums)
            % Remove the trailing 0 which denotes end of clause
            clean_clause = nums(nums ~= 0)';
            if ~isempty(clean_clause)
                satProblem.clauses{end+1} = clean_clause;
            end
        end
    end
    fclose(fid);
    
    % Optional: Convert to a numeric matrix if all clauses have same length (e.g., 3-SAT)
    if all(cellfun(@length, satProblem.clauses) == 3)
        satProblem.clauseMatrix = cell2mat(satProblem.clauses');
    end
end