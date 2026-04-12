Iteration = (1:6)';

Toilet_Stalls = [
5;
6;
7;
5;
6;
7
];

Sinks = [
4;
4;
4;
5;
5;
5
];

Waiting_Time = [
15.15;
13.92;
12.37;
11.86;
11.25;
10.79
];

T5 = table(Iteration,Toilet_Stalls,Sinks,Waiting_Time);
disp(T5);
