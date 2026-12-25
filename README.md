# Models of the human body in Simulink

**Biomedical control practical sessions, University of Girona, 2025**

MATLAB · Simulink

Before you can control something, you need a model of it. These are the models of the practical sessions, in the order we did them, and each one is a bit more difficult than the one before. They are built from their differential equations, block by block, with Romà Barrera.

| | Model | What is new |
|---|---|---|
| 1 | [Propofol and the depth of anaesthesia](1_propofol_bis.slx) · [parameters](1_propofol_parameters.m) | 4 equations, and a function that is not linear at the end |
| 2 | [The same patient, second version](2_propofol_bis_variable_infusion.slx) · [parameters](2_propofol_parameters.m) | Each compartment is a subsystem, and the infusion changes with time |
| 3 | [Glucose and insulin in type 1 diabetes](3_glucose_insulin.slx) | 7 states, two inputs (food and insulin), and products between states |

## 1. Propofol and the depth of anaesthesia

How much anaesthetic reaches the brain, and how asleep the patient is.

- Three compartments: blood, fast tissues and slow tissues. The drug moves between them (`k12`, `k21`, `k13`, `k31`) and leaves the body (`k10`).
- A fourth equation for the brain, which receives the drug with some delay (`Ke`).
- A function that turns the concentration in the brain into the BIS, the index that anaesthetists see on the monitor:

$$BIS = BIS_0 - BIS_0\,\frac{C_e^{\gamma}}{C_e^{\gamma} + EC_{50}^{\gamma}}$$

The parameters are those of a sensitive patient: with a small dose, the BIS already goes down.

## 2. The second version

![The same model with one subsystem for each compartment](img/propofol_subsystems.png)

The equations are the same, but the first model was difficult to read. Here each compartment is one block, and the script prepares an infusion that grows with time (a ramp) and not only a constant one.

## 3. Glucose and insulin in type 1 diabetes

What happens to the glucose after eating and after injecting insulin. There are seven states, each one in its own subsystem:

| Part | States | Idea |
|---|---|---|
| Meal | `F`, `Ra` | Carbohydrates take time to reach the blood |
| Injected insulin | `S1`, `S2`, `I` | From under the skin to the plasma |
| Insulin action | `X` | The effect is slower than the insulin itself |
| Glucose | `G` | The balance of everything |

This delay everywhere is the reason why controlling diabetes is so difficult: when you see the glucose going up, it is already late.

## Run it

For the two propofol models, run the script with the same number first, and then open the model. In the script of the first one, `u` is the infusion and it starts at 0: change it to see the patient fall asleep. The first and the third are from R2019b, the second one from R2024b.

The parameters of the glucose model have to be defined in the workspace. We do not have that script, so it is not here.
