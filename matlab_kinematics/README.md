# Kinematics 
Guides for the physical parameters of the length and joint limits. [^1] [^2] 
## Steps Made
1) Initial Optimization Setup: Configured fmincon with the Sequential Quadratic Programming (SQP) algorithm to optimize all 16 joint angles so that the five fingertips wrap around a target sphere while maintaining opposition between the thumb and the other four fingers. Kept the hand’s natural joint limits intact, moved pad alignment and lower-hemisphere preference into the objective function as soft penalties, and introduced a multi-start loop with diverse initial postures to avoid local minima.
  
2) Kinematics & Orientation Adjustments: Hand’s modified Denavit–Hartenberg (DH) parameters so that its links incline naturally toward the palm rather than curling away from it.

3) Iterative Constraint & Objective Tuning: Progressed from basic fingertip-only distance constraints to full-body non-penetration checks across joints and link midpoints, incorporated palm-plane awareness, and experimented with thumb positioning and pad-facing alignment.


## Challenges Encountered
1) Object Positioned Behind the Hand: Early runs stalled within two iterations with a very high cost because the sphere was placed on the back side of the palm, forcing joints against their limits while trying to reach backward.
2) Thumb Reaching & Positioning: The thumb initially maxed out its joint limits with large surface errors, later tucked into the gap between the palm and the sphere, and at other times swung too far out to the side or pressed against the object using its nail instead of its pad.
3) Little Finger Geometric Limit: With the sphere centered along the middle plane and a radius smaller than the little finger’s lateral offset, the little finger consistently stopped short at an 8 mm error because it lacks side-to-side (abduction/adduction) motion. The fix of this challenge is beyond the scope of the project since will require more DOF and further improvement of the mechanical model 
4) Link Penetration Through the Sphere: Even when fingertip errors hit 0.00 mm, checking only the fingertips allowed the ring finger—and later the thumb—to pass straight through the interior of the sphere.
5) Over-Constraining & Local Minima: Adding hard walls for thumb height, pad normal direction, and tighter distal joint limits prevented the thumb from reaching the sphere at all or trapped the solver in undesirable nail-contact poses.


Solutions Applied
+ Object Placement & Palm Modeling: Aligned the sphere in front of the palm and accounted for the palm plane as a collision boundary so objects rest naturally against it rather than floating or passing behind the hand.
+ Thumb DH Reconfiguration: Flipped the sign of the thumb’s link twist angle so the distal links curl inward toward the palm, bringing the thumb comfortably into reach without hitting joint ceilings.
+ Recognizing the Little Finger’s Physical Bound: Identified the 8 mm gap as a real kinematic limit for smaller spheres centered at zero, which can be resolved either by shifting the sphere laterally, using a larger radius, or treating smaller spheres as four-finger grasps.
+ Full-Body Collision & Angle Verification: Expanded collision checks from fingertips alone to multiple sampled points along every link with a thickness buffer, restored full visibility of iteration progress when needed, and pinpointed the remaining thumb penetration to double-counting the joint angle inside the manual DH loop after SynGrasp had already updated it.


## Improvements required
+ Soft Objectives & Multi-Start Search: Replace rigid thumb constraints with weighted objective terms encouraging pad-facing contact and lower-hemisphere placement, paired with multiple initial guesses so the solver selects the lowest-cost grasp automatically.
+ Improvements in Cost Function of the Optimization: Provide a better balance of the parameters in the cost function to achieve a more natural grasp.
+ Apply Physics Simulation to the Cost Function: Make a realistic model requires the physics for the object to being properly grabbed. 


[^1]: Chen Chen, F., Favetto, A., Mousavi, M., Ambrosio, E., Appendino, S., Manfredi, D., Pescarmona, F., Calafiore, G., & Bona, B. (2011). Human Hand: Kinematics, Statics, and Dynamics. 41st International Conference on Environmental Systems. https://doi.org/10.2514/6.2011-5249
[^2]: Buchholz, B., & Armstrong, T. J. (1992). A kinematic model of the human hand to evaluate its prehensile capabilities. Journal of Biomechanics, 25(2), 149–162. https://doi.org/10.1016/0021-9290(92)90272-3
