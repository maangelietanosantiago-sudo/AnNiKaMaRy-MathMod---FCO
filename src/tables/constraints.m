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

