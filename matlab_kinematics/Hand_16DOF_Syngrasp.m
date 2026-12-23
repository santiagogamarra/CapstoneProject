%% 16-DOF Robotic Hand Model in SynGrasp (Final Dimensions in mm)
clear; clc; close all;

% Ensure SynGrasp is on the MATLAB path (adjust path if needed)


% -------------------------------------------------------------------------
% 1. Final Link Lengths (millimeters)
% -------------------------------------------------------------------------
L.thumb  = [33, 28, 22]; % [Metacarpal, Proximal, Distal] -> Total: 83 mm
L.index  = [45, 27, 20]; % [Proximal, Intermediate, Distal] -> Total: 92 mm
L.middle = [50, 30, 23]; % [Proximal, Intermediate, Distal] -> Total: 103 mm
L.ring   = [47, 28, 21]; % [Proximal, Intermediate, Distal] -> Total: 96 mm
L.little = [37, 23, 18]; % [Proximal, Intermediate, Distal] -> Total: 78 mm

% -------------------------------------------------------------------------
% 2. Base Transforms from Palm Frame {B} to each finger's first joint (mm)
%    - Palm frame {B}: +X out of palm, +Y toward thumb, +Z along fingers
% -------------------------------------------------------------------------
R_finger = [ 0, 1,  0;
    0,  0, 1;
    1,  0,  0];

T_base.index  = [R_finger, [0;  25; 85]; 0 0 0 1];
T_base.middle = [R_finger, [0;   0; 90]; 0 0 0 1];
T_base.ring   = [R_finger, [0; -25; 85]; 0 0 0 1];
T_base.little = [R_finger, [0; -48; 75]; 0 0 0 1];

% Thumb CMC base
R_thumb = [ 0,  0, 1;
    0,  1, 0;
    1,  0, 0];
T_base.thumb = [R_thumb, [0; 35; 20]; 0 0 0 1];

% -------------------------------------------------------------------------
% 3. Build Each Finger in SynGrasp: SGmakeFinger(dhpar, base, q)
%    SynGrasp DH format per row: [alpha, a, theta, d]
% -------------------------------------------------------------------------
q0_thumb  = zeros(4, 1);
q0_finger = zeros(3, 1);

dh_thumb = [ 2*pi/3, 0,          0, 0;
            pi/4,    L.thumb(1), 0, 0;
            0,       L.thumb(2), 0, 0;
            0,       L.thumb(3), 0, 0];
F{1} = SGmakeFinger(dh_thumb, T_base.thumb, q0_thumb);

dh_index = [ 0, L.index(1), 0, 0;
    0, L.index(2), 0, 0;
    0, L.index(3), 0, 0 ];
F{2} = SGmakeFinger(dh_index, T_base.index, q0_finger);

dh_middle = [ 0, L.middle(1), 0, 0;
    0, L.middle(2), 0, 0;
    0, L.middle(3), 0, 0 ];
F{3} = SGmakeFinger(dh_middle, T_base.middle, q0_finger);

dh_ring = [ 0, L.ring(1), 0, 0;
    0, L.ring(2), 0, 0;
    0, L.ring(3), 0, 0 ];
F{4} = SGmakeFinger(dh_ring, T_base.ring, q0_finger);

dh_little = [ 0, L.little(1), 0, 0;
    0, L.little(2), 0, 0;
    0, L.little(3), 0, 0 ];
F{5} = SGmakeFinger(dh_little, T_base.little, q0_finger);

% -------------------------------------------------------------------------
% 4. Assemble the 16-DOF Hand & Define Joint Limits
% -------------------------------------------------------------------------
hand = SGmakeHand(F);
hand.name = 'Capstone_16DOF_Hand';

hand.limit = deg2rad([ ...
    0,  120;   0,  60;   0,  80;   0,  85;  % Thumb
    0,  90;   0, 100;   0,  80;            % Index
    0,  90;   0, 100;   0,  80;            % Middle
    0,  90;   0, 100;   0,  80;            % Ring
    0,  90;   0, 100;   0,  80 ]);         % Little

% -------------------------------------------------------------------------
% 5. Move Hand to a Test Grasping Pose & Plot
% -------------------------------------------------------------------------
q_test = deg2rad([90, 70, 30, 25, ...  % Thumb
    30, 20, 20, ...      % Index
    30, 20, 20, ...      % Middle
    30, 20, 20, ...      % Ring
    30, 10, 20]);        % Little

hand = SGmoveHand(hand, q_test);

figure('Name', 'SynGrasp 16-DOF Hand (mm)', 'Color', 'w');
SGplotHand(hand);
axis equal; grid on;
xlabel('X (mm) - Out of Palm');
ylabel('Y (mm) - Toward Thumb');
zlabel('Z (mm) - Along Fingers');
view(135, 25);
title('16-DOF Hand Model (mm)');