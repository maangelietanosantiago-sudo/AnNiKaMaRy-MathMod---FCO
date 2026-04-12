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

Variable = [
"Total respondents";
"Peak restroom users";
"Users who proceed to sink";
"Average stall time";
"Average sink time"
];

Value = [
37;
28;
31;
2;
1
];

T1 = table(Variable,Value);
disp(T1);

Parameter = [
"D_stall (Number of stall users)";
"D_sink (Number of sink users)";
"Stall service time";
"Sink service time";
"Existing stalls";
"Existing sinks"
];

Value = [
37;
31;
2;
1;
5;
4
];

T2 = table(Parameter,Value);
disp(T2);

Constraint_Type = [
"Facility constraint (stall)";
"Facility constraint (sink)";
"Stall capacity";
"Sink capacity";
"Integer condition"
];

Mathematical_Form = [
"x >= 5";
"y >= 4";
"30x >= 28";
"60y >= 24";
"x,y ∈ Z+"
];

Description = [
"Minimum number of toilet stalls";
"Minimum number of sinks";
"Stalls must serve peak users";
"Sinks must serve users";
"Facilities must be whole numbers"
];

T3 = table(Constraint_Type,Mathematical_Form,Description);
disp(T3);

x_path = [5 6 7];
y_path = [4 5 6];

W_path = 37./x_path + 31./y_path;

figure;
plot(1:length(W_path), W_path, '-o', 'LineWidth', 2, 'Color', [0.4660 0.6740 0.1880]);
grid on;
hold on;

plot(1, W_path(1), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
text(1.2, W_path(1), ['Before: ', num2str(W_path(1), '%.2f'), ' min'], 'FontSize', 10, 'FontWeight', 'bold');

plot(length(W_path), W_path(end), 'gs', 'MarkerSize', 10, 'MarkerFaceColor', 'g');
text(length(W_path)-0.8, W_path(end)-0.5, ['After: ', num2str(W_path(end), '%.2f'), ' min'], 'FontSize', 10, 'FontWeight', 'bold');

ylim([1 16]);
title('Waiting Time Reduction: Before vs. After Optimization');
xlabel('Optimization Step (Increasing Facilities)');
ylabel('Waiting Time W (minutes)');
legend('Optimization Path', 'Location', 'northeast');

Configuration = [
"Current design";
"Proposed design"
];

Stalls = [
5;
7
];

Sinks = [
4;
6
];

Waiting_Time = [
15.15;
10.45
];

T4 = table(Configuration,Stalls,Sinks,Waiting_Time);
disp(T4);

iteration = 1:6;

W = [15.15 13.92 12.37 11.86 11.25 10.79];

figure
plot(iteration,W,'-o','LineWidth',2)

xlabel('Iteration')
ylabel('Waiting Time W (minutes)')
title('Optimization Iteration Trend')
grid on
