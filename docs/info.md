<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Stochastic Computing is a method of computing that uses values represented by probabilities. This project uses the bipolar format of stochastic computing to model a QIF neuron, which will spike if the input is large enough.

DIAGRAM

The QIF equation used is dx/dt = x^2 + I (from Wikipedia: https://en.wikipedia.org/wiki/Quadratic_integrate_and_fire). 
The model here is a feedback loop with only 1 direct input to the neuron, which is the added component 'I' in the equation. The inputs can control the value of I, whether 'I' is active and can reset the model. The outputs directly show the value in the integrator, which is also the neuron's value.

REFERENCES USED:
[1] 

## How to test
WIP
Use the inputs to set the input value for the b value. 
Set Input [1] high to activate the value of b. If it is low, b stays at 0.
Set Input [0] high to reset the value of the neuron.

The integrator's value is directly output as the neuron's current value. 

## External hardware

List external hardware used in your project (e.g. PMOD, LED display, etc), if any
