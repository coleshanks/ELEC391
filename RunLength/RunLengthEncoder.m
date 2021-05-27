function RunLengthEncoder(block)
%MSFUNTMPL_BASIC A Template for a Level-2 MATLAB S-Function
%   The MATLAB S-function is written as a MATLAB function with the
%   same name as the S-function. Replace 'msfuntmpl_basic' with the 
%   name of your S-function.

%   Copyright 2003-2018 The MathWorks, Inc.

%%
%% The setup method is used to set up the basic attributes of the
%% S-function such as ports, parameters, etc. Do not add any other
%% calls to the main body of the function.
%%
setup(block);

%endfunction

%% Function: setup ===================================================
%% Abstract:
%%   Set up the basic characteristics of the S-function block such as:
%%   - Input ports
%%   - Output ports
%%   - Dialog parameters
%%   - Options
%%
%%   Required         : Yes
%%   C MEX counterpart: mdlInitializeSizes
%%
function setup(block)

% Register number of ports
block.NumInputPorts  = 1;
block.NumOutputPorts = 16;

% Setup port properties to be inherited or dynamic
block.SetPreCompInpPortInfoToDynamic;
block.SetPreCompOutPortInfoToDynamic;

% Override input port properties
block.InputPort(1).Dimensions        = 16;
block.InputPort(1).DatatypeID  = 8;  % double
block.InputPort(1).Complexity  = 'Real';
block.InputPort(1).DirectFeedthrough = true;
block.InputPort(1).SamplingMode = 'Sample';

% Override output port properties
block.OutputPort(1).Dimensions       = 1;
block.OutputPort(1).DatatypeID  = 8; % double
block.OutputPort(1).Complexity  = 'Real';
block.OutputPort(1).SamplingMode = 'Sample';

block.OutputPort(2).Dimensions       = 1;
block.OutputPort(2).DatatypeID  = 8; % double
block.OutputPort(2).Complexity  = 'Real';
block.OutputPort(2).SamplingMode = 'Sample';

block.OutputPort(3).Dimensions       = 1;
block.OutputPort(3).DatatypeID  = 8; % double
block.OutputPort(3).Complexity  = 'Real';
block.OutputPort(3).SamplingMode = 'Sample';

block.OutputPort(4).Dimensions       = 1;
block.OutputPort(4).DatatypeID  = 8; % double
block.OutputPort(4).Complexity  = 'Real';
block.OutputPort(4).SamplingMode = 'Sample';

block.OutputPort(5).Dimensions       = 1;
block.OutputPort(5).DatatypeID  = 8; % double
block.OutputPort(5).Complexity  = 'Real';
block.OutputPort(5).SamplingMode = 'Sample';

block.OutputPort(6).Dimensions       = 1;
block.OutputPort(6).DatatypeID  = 8; % double
block.OutputPort(6).Complexity  = 'Real';
block.OutputPort(6).SamplingMode = 'Sample';

block.OutputPort(7).Dimensions       = 1;
block.OutputPort(7).DatatypeID  = 8; % double
block.OutputPort(7).Complexity  = 'Real';
block.OutputPort(7).SamplingMode = 'Sample';

block.OutputPort(8).Dimensions       = 1;
block.OutputPort(8).DatatypeID  = 8; % double
block.OutputPort(8).Complexity  = 'Real';
block.OutputPort(8).SamplingMode = 'Sample';

block.OutputPort(9).Dimensions       = 1;
block.OutputPort(9).DatatypeID  = 8; % double
block.OutputPort(9).Complexity  = 'Real';
block.OutputPort(9).SamplingMode = 'Sample';

block.OutputPort(10).Dimensions       = 1;
block.OutputPort(10).DatatypeID  = 8; % double
block.OutputPort(10).Complexity  = 'Real';
block.OutputPort(10).SamplingMode = 'Sample';

block.OutputPort(11).Dimensions       = 1;
block.OutputPort(11).DatatypeID  = 8; % double
block.OutputPort(11).Complexity  = 'Real';
block.OutputPort(11).SamplingMode = 'Sample';

block.OutputPort(12).Dimensions       = 1;
block.OutputPort(12).DatatypeID  = 8; % double
block.OutputPort(12).Complexity  = 'Real';
block.OutputPort(12).SamplingMode = 'Sample';

block.OutputPort(13).Dimensions       = 1;
block.OutputPort(13).DatatypeID  = 8; % double
block.OutputPort(13).Complexity  = 'Real';
block.OutputPort(13).SamplingMode = 'Sample';

block.OutputPort(14).Dimensions       = 1;
block.OutputPort(14).DatatypeID  = 8; % double
block.OutputPort(14).Complexity  = 'Real';
block.OutputPort(14).SamplingMode = 'Sample';

block.OutputPort(15).Dimensions       = 1;
block.OutputPort(15).DatatypeID  = 8; % double
block.OutputPort(15).Complexity  = 'Real';
block.OutputPort(15).SamplingMode = 'Sample';

block.OutputPort(16).Dimensions       = 1;
block.OutputPort(16).DatatypeID  = 8; % double
block.OutputPort(16).Complexity  = 'Real';
block.OutputPort(16).SamplingMode = 'Sample';



% Register parameters
block.NumDialogPrms     = 0;

% Register sample times
%  [0 offset]            : Continuous sample time
%  [positive_num offset] : Discrete sample time
%
%  [-1, 0]               : Inherited sample time
%  [-2, 0]               : Variable sample time
block.SampleTimes = [0 0];

% Specify the block simStateCompliance. The allowed values are:
%    'UnknownSimState', < The default setting; warn and assume DefaultSimState
%    'DefaultSimState', < Same sim state as a built-in block
%    'HasNoSimState',   < No sim state
%    'CustomSimState',  < Has GetSimState and SetSimState methods
%    'DisallowSimState' < Error out when saving or restoring the model sim state
block.SimStateCompliance = 'DefaultSimState';

%% -----------------------------------------------------------------
%% The MATLAB S-function uses an internal registry for all
%% block methods. You should register all relevant methods
%% (optional and required) as illustrated below. You may choose
%% any suitable name for the methods and implement these methods
%% as local functions within the same file. See comments
%% provided for each function for more information.
%% -----------------------------------------------------------------

block.RegBlockMethod('PostPropagationSetup',    @DoPostPropSetup);
block.RegBlockMethod('InitializeConditions', @InitializeConditions);
block.RegBlockMethod('Start', @Start);
block.RegBlockMethod('Outputs', @Outputs);     % Required
block.RegBlockMethod('Update', @Update);
block.RegBlockMethod('Derivatives', @Derivatives);
block.RegBlockMethod('Terminate', @Terminate); % Required

%end setup

%%
%% PostPropagationSetup:
%%   Functionality    : Setup work areas and state variables. Can
%%                      also register run-time methods here
%%   Required         : No
%%   C MEX counterpart: mdlSetWorkWidths
%%
function DoPostPropSetup(block)
block.NumDworks = 1;
  
  block.Dwork(1).Name            = 'x1';
  block.Dwork(1).Dimensions      = 1;
  block.Dwork(1).DatatypeID      = 0;      % double
  block.Dwork(1).Complexity      = 'Real'; % real
  block.Dwork(1).UsedAsDiscState = true;


%%
%% InitializeConditions:
%%   Functionality    : Called at the start of simulation and if it is 
%%                      present in an enabled subsystem configured to reset 
%%                      states, it will be called when the enabled subsystem
%%                      restarts execution to reset the states.
%%   Required         : No
%%   C MEX counterpart: mdlInitializeConditions
%%
function InitializeConditions(block)

%end InitializeConditions


%%
%% Start:
%%   Functionality    : Called once at start of model execution. If you
%%                      have states that should be initialized once, this 
%%                      is the place to do it.
%%   Required         : No
%%   C MEX counterpart: mdlStart
%%
function Start(block)

block.Dwork(1).Data = 0;

%end Start

%%
%% Outputs:
%%   Functionality    : Called to generate block outputs in
%%                      simulation step
%%   Required         : Yes
%%   C MEX counterpart: mdlOutputs
%%
function Outputs(block)
vector = block.InputPort(1).Data;
binary_sequence = [vector(16,1), vector(15,1),vector(14,1),vector(13,1),vector(12,1),vector(11,1),vector(10,1),vector(9,1),vector(8,1),vector(7,1),vector(6,1),vector(5,1),vector(4,1),vector(3,1),vector(2,1),vector(1,1)]; 
encoded_seq = [];
c_zero = 0; c_one = 0; n_index = 0; j = 1;
binary_val = [];
binary_converted = [];

fprintf("Sample Start\n");

fmt=['binary_seq =' repmat(' %1.0f ',1,numel(vector)) '\n'];
fprintf(fmt,vector)

fprintf("\n");

while j<=16
    while (vector(j, 1) == 0 && j <= 16 )
        c_zero = c_zero + 1;
        if (j == 16)
            break
        end
        j = j + 1;
    end
    
    binary_converted = de2bi(c_zero);
    for k = length(binary_converted):-1:1
       binary_val = [binary_val, binary_converted(k)]; 
    end
    
    if (c_zero>0)
       encoded_seq = [encoded_seq, 0, binary_val]; 
    end
    
    binary_val = [];
    binary_converted = [];
    
    while (vector(j, 1) == 1 && j <= 16 )
        c_one = c_one + 1;
        if (j == 16)
            break
        end
        j = j + 1;
    end
    
    binary_converted = de2bi(c_one);
    for k = length(binary_converted):-1:1
       binary_val = [binary_val, binary_converted(k)]; 
    end
    
    if (c_one>0)
       encoded_seq = [encoded_seq, 1, binary_val]; 
    end
   
    binary_val = [];
    binary_converted = [];
    
    
    
    %reset counts
    c_zero = 0;
    c_one = 0;
    
    
    if (j == 16)
        break
    end
end

%fprintf("zeros = %d \n", c_zero);
%fprintf("binary_seq = %s encoded_seq = %s \n", string(vector), string(encoded_seq));
%fprintf("%u, %u, %u, %u", encoded_seq(1), encoded_seq(2), encoded_seq(3), encoded_seq(4));


fmt2=['encoded_seq =' repmat(' %1.0f ',1,numel(encoded_seq)) '\n'];
fprintf(fmt2,encoded_seq)

fprintf("Sample End\n");



for i = 1:16
    block.OutputPort(i).Data = binary_sequence(1,17-i);
end
%end Outputs
%%
%% Update:
%%   Functionality    : Called to update discrete states
%%                      during simulation step
%%   Required         : No
%%   C MEX counterpart: mdlUpdate
%%
function Update(block)

%block.Dwork(1).Data = block.InputPort(1).Data;

%end Update

%%
%% Derivatives:
%%   Functionality    : Called to update derivatives of
%%                      continuous states during simulation step
%%   Required         : No
%%   C MEX counterpart: mdlDerivatives
%%
function Derivatives(block)

%end Derivatives

%%
%% Terminate:
%%   Functionality    : Called at the end of simulation for cleanup
%%   Required         : Yes
%%   C MEX counterpart: mdlTerminate
%%
function Terminate(block)

%end Terminate

