<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Stochastic Computing is a method of computing that uses values represented by probabilities. This project uses the bipolar format of stochastic computing to model a QIF neuron, which will spike if the input is large enough. Changing the reset value can also change the behavior of the model but it is constant here and only the input value can be changed.

DIAGRAM

The QIF equation used is $\frac {dx} {dt}\ = x^2 + b$, and in this digital design a rewritten version is used as $x_{(n)} = x_{(n-1)} + a(x_{(n-1)}^2 + b)$ $^[1]$. 
The model here is a feedback loop with only 1 direct input to the neuron, which is the added component 'b' in the equation. The inputs can control the value of I, whether 'I' is active. The outputs directly show the value in the integrator, which is also the neuron's value. 

REFERENCES:
[1] 

## How to test
Use the inputs {uio_in [0] and ui_in [7:0]} to set the input value of 9 bits for the b value. 
The integrator's value is directly output as the neuron's current value in as 9 bits : {uio_out[7], output [7:0]}. 

## External hardware

