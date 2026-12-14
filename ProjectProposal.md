# AI-Based Visual Recognition and Adaptive Object Interaction for a Robotic Hand
## Motivation of project 
The development of a robotic vision and manipulation system is a valuable project because of the increasing importance of automation, precision, and adaptability in modern industries. Robots are widely used in manufacturing, logistics, healthcare, and other fields, but enabling them to accurately perceive their surroundings and interact with objects remains a significant challenge. By integrating camera-based vision with robotic control, a robot can obtain information about an object's appearance, position, and spatial characteristics, allowing it to perform tasks more accurately and efficiently.

This project provides an opportunity to explore how visual perception can be integrated with robotic manipulation to address practical challenges, such as grasping objects of different shapes, detecting object positions, and adapting to changes in the environment. If tactile sensing is also incorporated, the system could potentially gain additional information about physical contact, improving its ability to handle delicate or irregularly shaped objects.

Overall, this project is valuable because it combines computer vision, robotics, and intelligent control in a practical engineering application. The knowledge gained through its development could contribute to more reliable and adaptable robotic systems while providing hands-on experience in sensor selection, image processing, system integration, and performance evaluation.

In order to achieve an proper grasping, a hand must be trained, the same applies to a dexterous robotic hand. In order to train and perform simulations with the 
robotic hand, a proper model of a Dexterous Robotic hand with 16 Degrees Of Freedom (DOF) on Matlab will be generated, using DH parameters for each joint, the kinematics of the hand can be computed. To provide mechanical constrains and properties, such as Range Of Motion (ROM) of joints, weight and inertia of the parts, a model of the hand will be created in SolidWorks. The physical simulation will be performed on either Isaac Lab or Simscape Multibody toolbox of Matlab, depending on the requirements of the processes. An optimization process will also be used to ensure a good performance.  

## Scope 
Machine vision using AI object recognition selects a patter for the hand to grasp the object

There will be 2 principal works to do: the simulation of the robotic hand, including the Kinematics, model, physical behavior and mathematical control. The main use of the AI will be the optimization of the motion for grasping system. The second work is the robotic vision, including the set-up, object recognition and image analysis. The final result should be a system with a controlled and optimized dexterous robotic hand with 16 DOF working together with a visual detection system, using AI object recognition. The machine vision will interact with the controller of the robotic hand, such that the hand is capable to apply a proper grasping motion for different objects, without any human intervention, more than pulling closer the object.

All of the DOF of the robotic hand will be on the fingers, this implies that the hand won't be able to perform a wrist motion. the four fingers, without including thumb (this is: index, middle, ring and little fingers), have 3 DOF each, in a human hand this DOF represent each phalange bone (distal, intermediate, and proximal [^8]), while in thumb will have 4 DOF, 2 for the phalange, 1 for the metacarpal and 1 for the opposition motion.

## Methods 
1. Software:
    + Mathlab (fmincon)
    + SynGrasp ToolBox [^6]
    + Isaac Lab (or some other physical simulator)(MuJoCo)(Gazebo)(Simscape Multibody)
    + SolidWorks
    + URDF (Gives physical properties)
    + python (Pythorch)
    + GitHub
    + ROS
2. Hardware(future step):
    + Robotic hand: 16 DOF, tendon-based (inspired on ORCA Dexterity [^7])
    + Raspberry Pi HQ camera (tentative)
3. Methodology 
    + Robotic hand design, joint parameters.
    + Mathematical model, with DH parameters and kinematics.
    + Mechanical design, hand and fingers dimensions/geometries.
    + Design the joint-actuator structure.
    + Calculate mass and inertia properties of the hand.
    + Create a physical simulation with physics and collisions.
    + Create an URDF model.
    + Grasp optimization, including objectives, different configurations and stability.
      + (**To be decided**)
      + Large language model
      + Inverse reinforcement learning
      + Imitation learning [^3]
      + Deep reinforced learning (used by some papers)
      + Deep deterministic policy gradient algorithm (used by some papers, according to  Wang, J. Wang, K. Li (2026)[^1] is the best method)
      + A table- and geometry-constrained gesture-aware pose generation method (TGGP)[^2]
      + Inverse kinematics solver for a robotic hand [^5] (seems antique)
4. Books:
    + Intro to robotics, 3rd edition. Craig.
    + Robotic toolbox for python, peter corke
      
## Expected results 
A schematic fully completed of an eye-hand coordinated system that allows a dexterous robotic hand to grasp different objects.

The main objective (for the time being) is to finish the robotic hand simulation, physical behavior and optimization, without having a physical model. There will be calculations and a material list for the building case, yet mainly for time constrains, the physical robot fully assembled is beyond the goal. 
The object detection using machine vision is planned to have working in a physical camera, including the connection to a microprocessor for the hand, or a computer.

## Further research
A skin for the robotic hand to sense the force applied, provide friction to enhance grip for different object surface properties. [^4]  
Robotic wrist or arm to increment the degrees of freedom of the robotic hand, thus making it more versatile. 
## Further investigation
https://www.researchgate.net/publication/389590395_Geometry-Aware_3D_Hand-Object_Pose_Estimation_Under_Occlusion_via_Hierarchical_Feature_Decoupling  
https://www.researchgate.net/publication/394014243_Deep_Learning_for_Computer_Vision_Application  
#### References
[^1]: X. Wang, J. Wang, K. Li (2026). EP-DDPG: A deep reinforcement learning framework for visual-tactile fusion in grasping control of humanoid robotic hand. Biomedical Signal Processing and Control.  https://doi.org/10.1016/j.bspc.2026.109897
[^2]: Li, Sheng, Nie, Wang, Zhang, Lu (2027). Lightweight vision-guided pose generation for dexterous-hand grasping in cluttered scenes. Expert Systems with Applications. https://doi.org/10.1016/j.eswa.2026.134811
[^3]: Li, Y., Guo, C., Ren, J., Chen, B., Cheng, C., Zhang, H., & Lu, H. (2025). SoftGrasp: Adaptive grasping for dexterous hand based on multimodal imitation learning. Biomimetic Intelligence and Robotics, 5(2), 100217. https://doi.org/10.1016/j.birob.2025.100217
[^4]: Gerratt, A. P., Sommer, N., Lacour, S. P., & Billard, A. (2014). Stretchable capacitive tactile skin on humanoid robot fingers — First experiments and results. 2014 IEEE-RAS International Conference on Humanoid Robots, 238–245. https://doi.org/10.1109/humanoids.2014.7041366
[^5]: Claret, J.-A., & Suárez, R. (2011). Efficient and practical determination of grasping configurations for anthropomorphic hands. IFAC Proceedings Volumes, 44(1), 14660–14666. https://doi.org/10.3182/20110828-6-it-1002.00711
[^6]: https://sites.google.com/unisi.it/syngrasp/home-page
[^7]: https://www.orcahand.com/ 
[^8]: https://en.wikipedia.org/wiki/Phalanx_bone 

