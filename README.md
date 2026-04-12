# Female Restroom Waiting Time Optimization Using INLP
### Mathematical Modeling FCO – BSM AS 3B

## Project Overview
This project focuses on minimizing waiting time in a female restroom located on the second floor of Federizo Hall at Bulacan State University. The study applies Integer Nonlinear Programming (INLP) and the Enumeration Method to determine the optimal number of toilet stalls and sinks based on actual user demand. Data was collected through an online survey among female students in the Bachelor of Science in Mathematics program. The goal is to reduce congestion during peak periods (between classes) and improve restroom efficiency.

## How to Setup
[SetupRequirements.txt](SetupRequirements.txt)

## How to Run
[Process.txt](Process.txt)

## Optimization Model Outputs

### Tables (`outputs/tables/`)
| File | Description |
|------|-------------|
| `constraints.csv` | Summary of model constraints|
| `iteration.csv` | Iteration results for restroom facility configurations|
| `model_parameters.csv` | Model parameters and description|
| `survey_summary.csv` |Summary of survey responses|
| `waiting_time_comparison.csv` | Waiting time comparison between configurations|

### Figures (`outputs/figures/`)
| File | Description |
|------|-------------|
| `iteration_graph.jpeg` | Iteration results|
| `line_graph.jpeg` | Waiting time reduction trend|

## Folder Structure
- `data/` — Raw input dataset (.csv)
- `src/figures/` — Line graph, Iteration graph (Visualization)
- `src/optimization/` — INLP Model
- `src/tables/` — Survey summary, Model parameters, Constraints, Comparison, Iterations 
- `outputs/tables/` — Exported result tables (.csv)
- `outputs/figures/` — Generated figures (.jpeg)
