function HybridGrowthWeb()
% Create figure
f = figure('Name','Hybrid Physics-AI Cell Growth','Position',[200 200 900 500]);

% Axes for plot
ax = axes(f,'Position',[0.35 0.1 0.6 0.8]);

% --- INPUT CONTROLS ---
uicontrol(f,'Style','text','String','r (Growth Rate)','Position',[20 430 100 20]);
rEdit = uicontrol(f,'Style','edit','String','0.5','Position',[130 430 80 25]);

uicontrol(f,'Style','text','String','K (Carrying Capacity)','Position',[20 390 120 20]);
KEdit = uicontrol(f,'Style','edit','String','100','Position',[150 390 60 25]);

uicontrol(f,'Style','text','String','N0 (Initial Population)','Position',[20 350 130 20]);
N0Edit = uicontrol(f,'Style','edit','String','2','Position',[160 350 50 25]);

uicontrol(f,'Style','text','String','Noise (%)','Position',[20 310 80 20]);
noiseSlider = uicontrol(f,'Style','slider','Min',0,'Max',50,'Value',5,'Position',[110 315 100 20]);

uicontrol(f,'Style','text','String','Time End','Position',[20 270 60 20]);
tEndEdit = uicontrol(f,'Style','edit','String','10','Position',[90 270 50 25]);

uicontrol(f,'Style','text','String','Points','Position',[20 230 60 20]);
pointsEdit = uicontrol(f,'Style','edit','String','100','Position',[90 230 50 25]);

% Button to run simulation
uicontrol(f,'Style','pushbutton','String','Run Simulation','Position',[50 180 120 30],...
    'Callback',@(src,event) runSimulation());

% Metrics display
mseLabel = uicontrol(f,'Style','text','String','MSE: ','Position',[20 130 200 20]);
r2Label = uicontrol(f,'Style','text','String','R²: ','Position',[20 100 200 20]);

    function runSimulation()
        % Get input values
        r = str2double(rEdit.String);
        K = str2double(KEdit.String);
        N0 = str2double(N0Edit.String);
        noise = noiseSlider.Value/100;
        tEnd = str2double(tEndEdit.String);
        nPoints = str2double(pointsEdit.String);

        t = linspace(0,tEnd,nPoints);

        % True logistic growth
        true_N = K ./ (1 + ((K-N0)/N0).*exp(-r*t));
        exp_data = true_N + noise*K*randn(size(true_N));

        % Physics model
        phys_model = K ./ (1 + ((K-N0)/N0).*exp(-r*t));

        % AI correction
        x = t'; y = (exp_data - phys_model)';
        net = feedforwardnet(10);
        net.trainParam.showWindow = false;
        net.trainParam.epochs = 200;
        net = train(net,x,y);
        hybrid_pred = phys_model + net(x)';

        % Plot
        cla(ax)
        plot(ax,t,exp_data,'k.','MarkerSize',10); hold(ax,'on');
        plot(ax,t,phys_model,'b-','LineWidth',2);
        plot(ax,t,hybrid_pred,'r-','LineWidth',2.5);
        legend(ax,'Experimental','Physics','Hybrid','Location','best');
        xlabel(ax,'Time'); ylabel(ax,'Population');
        title(ax,'Hybrid Physics-AI Cell Growth');
        grid(ax,'on'); hold(ax,'off');

        % Metrics
        mse_hybrid = mean((exp_data - hybrid_pred).^2);
        r2_hybrid = 1 - sum((exp_data - hybrid_pred).^2)/sum((exp_data - mean(exp_data)).^2);
        mseLabel.String = sprintf('MSE (Hybrid): %.3f', mse_hybrid);
        r2Label.String = sprintf('R² (Hybrid): %.3f', r2_hybrid);
    end
end
