# Two models of the human body in Simulink

**Biomedical control practical sessions, University of Girona, 2025**

MATLAB · Simulink (R2019b)

Before you can control something, you need a model of it. These are two that I built from their differential equations, block by block. The propofol one was done with Romà Barrera.

## Propofol and the depth of anaesthesia: `propofol_bis.slx`

How much anaesthetic reaches the brain, and how asleep the patient is.

- Three compartments: blood, fast tissues and slow tissues. The drug moves between them (`k12`, `k21`, `k13`, `k31`) and leaves the body (`k10`).
- A fourth equation for the brain, which receives the drug with some delay (`Ke`).
- A function that turns the concentration in the brain into the BIS, the index that anaesthetists see on the monitor:

$$BIS = BIS_0 - BIS_0\,\frac{C_e^{\gamma}}{C_e^{\gamma} + EC_{50}^{\gamma}}$$

## Glucose and insulin in type 1 diabetes: `glucose_insulin.slx`

What happens to the glucose after eating and after injecting insulin. There are seven states, each one in its own subsystem:

| Part | States | Idea |
|---|---|---|
| Meal | `F`, `Ra` | Carbohydrates take time to reach the blood |
| Injected insulin | `S1`, `S2`, `I` | From under the skin to the plasma |
| Insulin action | `X` | The effect is slower than the insulin itself |
| Glucose | `G` | The balance of everything |

This delay everywhere is the reason why controlling diabetes is so difficult: when you see the glucose going up, it is already late.

## Run it

Open the files in Simulink. The parameters are variables with the names above, and they have to be defined in the MATLAB workspace first. The values we used come from the course material, so they are not included.
