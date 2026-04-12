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


Iteration = (1:6)';

Stalls = [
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

T5 = table(Iteration,Stalls,Sinks,Waiting_Time);
disp(T5);
