classdef Rx < adi.common.Rx & adi.common.RxTx ...
        & adi.AD4170.Base
    % AD4171-8 Precision ADC Class
    % 
    % adi.AD4171_8.Rx Receives data from the AD4171-8 ADC
    % The adi.AD4171_8.Rx System object is a signal source that can receive
    % data from the AD4171-8.
    %
    %   `rx = adi.AD4171_8.Rx;`
    %   `rx = adi.AD4171_8.Rx('uri','ip:192.168.2.1');`
    %
    % `AD4171-8 Datasheet <https://www.analog.com/media/en/technical-documentation/data-sheets/ad4171-8.pdf>`_

    properties (Nontunable, Hidden)
        channel_names = {'voltage0','voltage1','voltage2'...
            'voltage3','voltage4','voltage5','voltage6','voltage7'};
    end

    methods
        %% Constructor
        function obj = Rx(varargin)
            obj = obj@adi.AD4170.Base('ad4171-8','ad4171-8',varargin{:});
        end
    end
    
 end