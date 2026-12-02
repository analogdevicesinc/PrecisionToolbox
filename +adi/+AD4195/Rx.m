classdef Rx < adi.common.Rx & adi.common.RxTx ...
        & adi.AD4170.Base
    % AD4195-4 Precision ADC Class
    % 
    % adi.AD4195.Rx Receives data from the AD4195-4 ADC
    % The adi.AD4195.Rx System object is a signal source that can receive
    % data from the AD4195-4.
    %
    %   `rx = adi.AD4195.Rx;`
    %   `rx = adi.AD4195.Rx('uri','ip:192.168.2.1');`
    %
    % `AD4195-4 Datasheet <https://www.analog.com/media/en/technical-documentation/data-sheets/ad4195-4.pdf>`_

    properties (Nontunable, Hidden)
        channel_names = {'voltage0','voltage1','voltage2'...
            'voltage3'};
    end

    methods
        %% Constructor
        function obj = Rx(varargin)
            obj = obj@adi.AD4170.Base('ad4195','ad4195',varargin{:});
        end
    end
    
 end