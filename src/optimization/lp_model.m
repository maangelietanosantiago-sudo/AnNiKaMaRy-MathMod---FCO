bestW = inf;
bestx = 0;
besty = 0;

x_range = 5:7;
y_range = 4:6;

for x = x_range
    for y = y_range
        
        if (30*x >= 28) && (60*y >= 24)
            
            W = 37/x + 31/y;
            
            if W < bestW
                bestW = W;
                bestx = x;
                besty = y;
            end
            
        end
        
    end
end

fprintf('Optimal Solution:\n');
fprintf('  Number of stalls (x): %d\n', bestx);
fprintf('  Number of sinks  (y): %d\n', besty);
fprintf('  Minimum waiting time W: %.4f\n', bestW);
