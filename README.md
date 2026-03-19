Project Overview - Controller Design (Samir Rathore 2024)

This project implements a control system for precision pointing of a flexible space telescope used in coronagraph-based exoplanet detection. 
The objective is to design a controller that rapidly aligns the telescope with a target star and maintains extremely accurate pointing despite structural dynamics, disturbances, and sensor noise.

Key Features:

- System Modeling:
  Derived a second-order, two-body rotational dynamics model representing the flexible telescope structure, and formulated the transfer function 𝐺(𝑠)
  G(s) symbolically and numerically using simulated flight test data.

- System Identification:
  Estimated key parameters (natural frequency, damping ratio, stiffness, and damping coefficients) from noisy impulse response data to construct a realistic plant model.

- Controller Design:
  Designed and tuned compensators (including PI-lead and pole-zero shaping approaches) to meet strict performance requirements:

-  Fast acquisition of target (≤ 15 seconds)

-  High pointing accuracy (arcsecond to milliarcsecond level)

-  Robust disturbance rejection

-  Compliance with gain/phase margin and Nichols plot constraints

- Frequency Domain Analysis:
  Used Bode, Nyquist, Nichols, and root locus techniques to ensure stability, robustness, and performance.

- Discrete Implementation:
  Converted the continuous controller to a discrete-time form (10 Hz update rate) suitable for onboard spacecraft computation.

- Simulation & Validation:
  Evaluated performance using a mission simulation with realistic disturbances and noise, tracking:

- Time target remains in field of view

- Time target remains fully occluded

Outcome:
The final controller achieves stable, robust pointing performance under realistic operating conditions, maximizing observation time with the target star fully aligned under the coronagraph’s occlusion disk.
