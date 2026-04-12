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

iteration = 1:6;

W = [15.15 13.92 12.37 11.86 11.25 10.79];

figure
plot(iteration,W,'-o','LineWidth',2)

xlabel('Iteration')
ylabel('Waiting Time W (minutes)')
title('Optimization Iteration Trend')
grid on
