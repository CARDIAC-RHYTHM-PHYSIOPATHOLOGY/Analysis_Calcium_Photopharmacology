classdef Cal_Analyse_Neuron_ver1_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                       matlab.ui.Figure
        TabGroup                       matlab.ui.container.TabGroup
        NeuroneAnalyseTab              matlab.ui.container.Tab
        EcarttypeouMedianeCheckBox     matlab.ui.control.CheckBox
        SauvegardeButton               matlab.ui.control.Button
        CreationProtocoleButton        matlab.ui.control.Button
        SeuilEditField                 matlab.ui.control.NumericEditField
        SeuilEditFieldLabel            matlab.ui.control.Label
        ProtocoleCheckBox              matlab.ui.control.CheckBox
        dCadtouSignalCheckBox          matlab.ui.control.CheckBox
        DetectionButton                matlab.ui.control.Button
        ExclusionButton                matlab.ui.control.Button
        InclusionButton                matlab.ui.control.Button
        exclusionsecEditField          matlab.ui.control.NumericEditField
        exclusionsecEditFieldLabel     matlab.ui.control.Label
        UITable                        matlab.ui.control.Table
        NomFichierResultatsEditField   matlab.ui.control.EditField
        NomFichierResultatsEditFieldLabel  matlab.ui.control.Label
        NomfichieraanalyserEditField   matlab.ui.control.EditField
        NomfichieraanalyserLabel       matlab.ui.control.Label
        cheminEditField                matlab.ui.control.EditField
        cheminEditFieldLabel           matlab.ui.control.Label
        FrequenceEchantillonageHzEditField  matlab.ui.control.NumericEditField
        FrequenceEchantillonageHzEditFieldLabel  matlab.ui.control.Label
        FenetreDetectionsecEditField   matlab.ui.control.NumericEditField
        FenetreDetectionsecEditFieldLabel  matlab.ui.control.Label
        LissageDFFEditField            matlab.ui.control.NumericEditField
        LissageDFFLabel                matlab.ui.control.Label
        MethodesplinebaselineCheckBox  matlab.ui.control.CheckBox
        IntervalleminEditField         matlab.ui.control.NumericEditField
        IntervalleminEditFieldLabel    matlab.ui.control.Label
        EstimationFluominimaleButton   matlab.ui.control.Button
        fenetreestimationFluominimalesecEditField  matlab.ui.control.NumericEditField
        fenetreestimationFluominimalesecEditFieldLabel  matlab.ui.control.Label
        CellulesListBox                matlab.ui.control.ListBox
        CellulesListBox_2Label         matlab.ui.control.Label
        OuvrirfichiercsvButton         matlab.ui.control.Button
        UIAxes2                        matlab.ui.control.UIAxes
        UIAxes                         matlab.ui.control.UIAxes
        RasterTab                      matlab.ui.container.Tab
        correctionHeatMapdtensecEditField  matlab.ui.control.NumericEditField
        correctionHeatMapdtensecEditFieldLabel  matlab.ui.control.Label
        UIAxes3                        matlab.ui.control.UIAxes
    end


    properties (Access = private)
        Seuil
        Seuil_Cal_factor           % Seuil
        Fen_Baseline      % fenetre pour median mobile
        Fen_Lissage        % de filtrage du profil calcique
        Fen_detection
        Fen_Exclusion
        fr
        flag_protocol
        c_info
        P_be
        Time_DebFin_Protocol
        NameProtocol
        curChar
        fname
        pathname
        datname
        time
        Calcium
        Spectre
        Seuil_Power
        Numero_Cellules
        Numero_transitoire
        temps_Amplitude
        Amplitude
        temps_mont
        temps_decroi
        tempsm_10
        Amplitudem_10
        tempsm_50
        Amplitudem_50
        tempsm_90
        Amplitudem_90
        tempsd_10
        Amplituded_10
        tempsd_50
        Amplituded_50
        tempsd_90
        Amplituded_90
        dt
        AUC
        Debut_Transitoire
        Fin_transitoire
        Duree_Halfwith
        Result_Calcium
        calciumVarnames
        Calcium_normalise
        Calcium_normalise_lisse
        baseline_cal
        Baseline_Marker_Min
        dCadt
        ncellfList
        dir_result
        Nom_fichier_Res
        % Neuron
        Fen_BaseLine
        flag_baseline
        flag_estimatebl_done
        flag_dCadt_Signal
        flag_std_median
        minIntermin
       

    end




    methods (Access = private)




        function RemoveZero(app,Index)
            app.Numero_Cellules= app.Numero_Cellules(Index) ;
            app.Numero_transitoire= app.Numero_transitoire(Index) ;
            app.temps_Amplitude=app.temps_Amplitude(Index) ;
            app.Amplitude=app.Amplitude(Index)  ;
            app.Debut_Transitoire=app.Debut_Transitoire(Index) ;
            app.Fin_transitoire=app.Fin_transitoire(Index) ;
            app.temps_mont=app.temps_mont(Index) ;
            app.temps_decroi=app.temps_decroi(Index) ;
            app.tempsm_10=app.tempsm_10(Index) ;
            app. Amplitudem_10=app. Amplitudem_10(Index) ;
            app. tempsm_50= app. tempsm_50(Index) ;
            app. Amplitudem_50=app. Amplitudem_50(Index) ;
            app.tempsm_90=app.tempsm_90(Index) ;
            app.Amplitudem_90=app.Amplitudem_90(Index) ;
            app.tempsd_10=app.tempsd_10(Index) ;
            app.Amplituded_10=app.Amplituded_10(Index) ;
            app.tempsd_50=app.tempsd_50(Index) ;
            app.Amplituded_50=app.Amplituded_50(Index) ;
            app.tempsd_90=app.tempsd_90(Index) ;
            app.Amplituded_90=app.Amplituded_90(Index) ;
            app.AUC=app.AUC(Index) ;
            app.Duree_Halfwith=app.Duree_Halfwith(Index );
        end



        function InitMatrixResults(app)
            app.Spectre=[];

            app.Numero_Cellules=zeros(5000,1);
            app.Numero_transitoire=zeros(5000,1);
            app.temps_Amplitude =zeros(5000,1);
            app.Amplitude = zeros(5000,1);
            app.Debut_Transitoire =zeros(5000,1);
            app.Fin_transitoire =zeros(5000,1);

            app.temps_mont=zeros(5000,1) ;
            app.temps_decroi=zeros(5000,1) ;
            app.tempsm_10=zeros(5000,1) ;
            app. Amplitudem_10=zeros(5000,1) ;
            app. tempsm_50=zeros(5000,1) ;
            app. Amplitudem_50=zeros(5000,1) ;
            app.tempsm_90=zeros(5000,1) ;
            app.Amplitudem_90=zeros(5000,1) ;
            app.tempsd_10=zeros(5000,1) ;
            app.Amplituded_10=zeros(5000,1) ;
            app.tempsd_50=zeros(5000,1) ;
            app.Amplituded_50=zeros(5000,1) ;
            app.tempsd_90=zeros(5000,1) ;
            app.Amplituded_90=zeros(5000,1) ;
            app.AUC=zeros(5000,1);
            app.Duree_Halfwith =zeros(5000,1);

        end
    end


    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
            clc

            app.SeuilEditField.Value=2;            % Seuil
            app.Fen_Baseline=800;      % fenetre pour median mobile
            app.Fen_Lissage =0.00005 ;      % de filtrage du profil calcique
            app.LissageDFFEditField.Value= app.Fen_Lissage;
            app.Fen_detection=app.FenetreDetectionsecEditField.Value ;
            app.dCadtouSignalCheckBox.Value=1;
            app.EcarttypeouMedianeCheckBox.Value=1;
            app.ncellfList=[];
            app.Fen_Exclusion=50;
            app.Calcium_normalise=[];
            app.Calcium_normalise_lisse=[];
            app.baseline_cal=[];
            app.dCadt=[];
            app.Seuil=[];
            app.fr=1;
            app.FrequenceEchantillonageHzEditField.Value=app.fr;
            app.flag_baseline= app.MethodesplinebaselineCheckBox.Value;
            app.fenetreestimationFluominimalesecEditField.Value=500;
        
            app.minIntermin = app.IntervalleminEditField.Value;
            app.flag_estimatebl_done=0;

            app.exclusionsecEditField.Value=50;
        end

        % Callback function: NeuroneAnalyseTab, OuvrirfichiercsvButton
        function OuvrirfichiercsvButtonPushed(app, event)


            startupFcn(app);

            cla(app.UIAxes2,'reset')
            cla(app.UIAxes,'reset')

            [app.fname,app.pathname]=uigetfile('*.*',' file');%loads file



            if isequal([app.fname,app.pathname],[0,0])
                return
            else

                app.cheminEditField.Value=app.pathname;
                app.NomfichieraanalyserEditField.Value=app.fname;
                app.Nom_fichier_Res=[strtok(app.fname,'.'),'_Resultat.csv'];
                app.NomFichierResultatsEditField.Value= app.Nom_fichier_Res;
                app.datname=[app.pathname app.fname];
                app.dir_result=[app.pathname,'Resultat\'];
                flag_resultats=exist( app.dir_result,'dir');
                if flag_resultats==0
                    mkdir(app.dir_result);
                end


                dataCal=readtable(app.datname, "VariableNamingRule","preserve");
                app.calciumVarnames=dataCal.Properties.VariableNames;

                MatrixCal=table2array(dataCal);



                app.time=MatrixCal(:,1);
                app.Calcium=MatrixCal(:,2:end);
                %app.Seuil=MatrixCal(:,2:end);
                %***************************
                app.dt=mean(diff(app.time));
                app.FrequenceEchantillonageHzEditField.Value=1/app.dt;

                %***************************
                InitMatrixResults(app)
                %**************************

                app.Result_Calcium = table(app.Numero_Cellules,app.Numero_transitoire,...
                    app.temps_Amplitude ,app.Amplitude ,app.Debut_Transitoire,app.Fin_transitoire,...
                    app.temps_mont,app.temps_decroi,app.tempsm_10,app. Amplitudem_10,app. tempsm_50,...
                    app. Amplitudem_50,app.tempsm_90,app.Amplitudem_90,app.tempsd_10,...
                    app.Amplituded_10,app.tempsd_50,app.Amplituded_50,app.tempsd_90,...
                    app.Amplituded_90,app.AUC,app.Duree_Halfwith);

                plot(app.UIAxes,app.time,app.Calcium(:,:))

                EstimationFluominimaleButtonPushed(app, event);


                app.UITable.Data= app.Result_Calcium;

                num_cell=1:size(app.Calcium,2);
                app.ncellfList = arrayfun(@(x) num2str(x), num_cell,'UniformOutput',false);
                app.CellulesListBox.Items=app.ncellfList;
            end
        end

        % Button pushed function: EstimationFluominimaleButton
        function EstimationFluominimaleButtonPushed(app, event)
            app.flag_estimatebl_done=0;
            app.Fen_BaseLine=app.fenetreestimationFluominimalesecEditField.Value;
            app.flag_std_median=app.EcarttypeouMedianeCheckBox.Value;
            app.Seuil_Cal_factor=app.SeuilEditField.Value;
            for cal_num=1:size(app.Calcium,2)
                cl= app.Calcium(:,cal_num);
                bl=movmedian(cl,app.Fen_BaseLine );
                if app.flag_baseline==0
                    app.baseline_cal(:,cal_num)= bl;
                else
                    TH=islocalmin(app.Calcium(:,cal_num),'MinSeparation',app.minIntermin,'SamplePoints',app.time);
                    TH(1)=true;
                    TH(end)=true;
                    app.Baseline_Marker_Min(:,cal_num)=TH;
                    time1=app.time(TH);
                    cal=app.Calcium(TH,cal_num);
                    app.baseline_cal(:,cal_num)=interp1(time1,cal,app.time);
                end
                app.Calcium_normalise(:,cal_num)=(cl-bl)./bl;
                %Ampnegative=   find(app.Calcium_normalise(:,cal_num)<0);
                %app.Calcium_normalise(Ampnegative,cal_num)=0.0;
                app.Calcium_normalise_lisse(:,cal_num)= smooth(app.Calcium_normalise(:,cal_num),app.Fen_Lissage,'loess');

            end
             if app.flag_std_median==1

               app.Seuil=app.Seuil_Cal_factor*std( mean(app.Calcium_normalise_lisse,2));
             else

                app.Seuil=app.Seuil_Cal_factor*  median( abs( mean( app.Calcium_normalise_lisse,2)))/0.6745;
             end
            num_cell=1:size(app.Calcium,2);
            app.ncellfList = arrayfun(@(x) num2str(x), num_cell,'UniformOutput',false);
            app.CellulesListBox.Items=app.ncellfList;
        end

        % Button pushed function: DetectionButton
        function DetectionButtonPushed(app, event)
            app.ProtocoleCheckBox.Value=0;
            

            %***************************
            InitMatrixResults(app)
            %**************************

            app.flag_estimatebl_done=1;
            app.Fen_Exclusion=round(app.exclusionsecEditField.Value/ app.dt) ;
            app.minIntermin=app.IntervalleminEditField.Value;
            
            %*******************************************************


            Fenetre_detection=round(app.Fen_detection/ app.dt) ;    %conversio secondes Nbre points






            %******************************************************
            %start_calcium=[];end_calcium=[];
            f_detect = waitbar(0,'Detection en cours');
            k_detecte=1;
            for ncell=1:size(app.Calcium,2)






                dcadt=diff(app.Calcium_normalise_lisse(:,ncell),1,1);
                app.dCadt(:,ncell)=[dcadt(1);dcadt];

                TF=islocalmax(app.Calcium_normalise_lisse(:,ncell),'MinProminence',app.Seuil,'MinSeparation',app.minIntermin,'SamplePoints',app.time);
                pidx=find(TF);
                %[~,~,pidx,~] = peakdet( app.Calcium_normalise_lisse(:,ncell), app.Seuil,  'threshold');
                %ISI=diff(pidx).*pow.dt;
                debut_pic=app.Fen_Exclusion;fin_pic=abs(size( app.Calcium(:,ncell),1)-app.Fen_Exclusion);

                pidx=pidx(pidx>debut_pic & pidx<fin_pic);

                if ~isempty(pidx)



                   start_cal=zeros(1,length(pidx));End_cal=zeros(1,length(pidx));

                    indexm10=zeros(1,length(pidx));  indexm50=zeros(1,length(pidx));indexm90=zeros(1,length(pidx));
                    indexd10=zeros(1,length(pidx));  indexd50=zeros(1,length(pidx));  indexd90=zeros(1,length(pidx));
                   
                    for j=1:length(pidx)

                        if app.flag_dCadt_Signal==0
                            [s,f]=Recher_Start_Stop(app.dCadt(:,ncell),pidx(j),Fenetre_detection,0);
                        else
                            [s,f]=Recher_Start_Stop(app.Calcium_normalise_lisse(:,ncell),pidx(j),Fenetre_detection,1);
                        end
                       
                       
                            start_cal(j)=s;
                            End_cal(j)=f;

                            %

                            % montee
                            %******************************************************************************************************************
                            %Seuil10=app.Calcium_normalise_lisse(pidx(j),ncell)*0.1;%-abs((app.Calcium_normalise_lisse(pidx(j),ncell)-app.Calcium_normalise_lisse(start_cal(j),ncell))*0.1);
                            %Seuil50=app.Calcium_normalise_lisse(pidx(j),ncell)*0.5;%-abs((app.Calcium_normalise_lisse(pidx(j),ncell)-app.Calcium_normalise_lisse(start_cal(j),ncell))*0.5);
                            %Seuil90=app.Calcium_normalise_lisse(pidx(j),ncell)*0.9;%-abs((app.Calcium_normalise_lisse(pidx(j),ncell)-app.Calcium_normalise_lisse(start_cal(j),ncell))*0.9);


                            %Seuil90=Seuil90*sign(Seuil90);

                            %
                            %nbre=abs(start_cal(j)-pidx(j));
                            %indexm=find(app.Calcium_normalise_lisse(start_cal(j):end,ncell)>Seuil10,1,'first')-1;
                            indexm10(j)=0;%pidx(j)-abs((indexm-nbre));
                            %

                            %indexm=find(app.Calcium_normalise_lisse(start_cal(j):end,ncell)>Seuil50,1,'first')-1;
                            indexm50(j)=0;%pidx(j)-abs((indexm-nbre));

                            %
                            %indexm=find(app.Calcium_normalise_lisse(start_cal(j):end,ncell)>Seuil90,1,'first')-1;
                            indexm90(j)=0;%pidx(j)-abs((indexm-nbre));
                            % %
                            % % % descente
                            % % %********************************************************************************************************************
                            %indexd=find(app.Calcium_normalise_lisse(pidx(j):end,ncell)<Seuil10,1,'first')-1;
                            indexd90(j)=0;%pidx(j)+indexd;
                            %indexd=find(app.Calcium_normalise_lisse(pidx(j):end,ncell)<Seuil50,1,'first')-1;
                            indexd50(j)=0;%pidx(j)+indexd;
                            %indexd=find(app.Calcium_normalise_lisse(pidx(j):end,ncell)<Seuil90,1,'first')-1;
                            indexd10(j)=0;%pidx(j)+indexd;


                            %*******************************************************************************************************************
                            app.Numero_Cellules(k_detecte)=ncell;
                            app.Numero_transitoire(k_detecte)=j;
                            app.temps_Amplitude(k_detecte)=app.time( pidx(j));
                            app.Amplitude(k_detecte)=app.Calcium_normalise(  pidx(j),ncell);
                            app.Debut_Transitoire(k_detecte)= app.time(start_cal(j));%* pow.dt ;
                            app.Fin_transitoire (k_detecte)=app.time( End_cal(j));%* pow.dt ;

                            app.temps_mont(k_detecte)=abs(app.time( pidx(j))-app.time(start_cal(j)));%* pow.dt ;
                            app.temps_decroi(k_detecte)=abs(app.time( pidx(j))-app.time(End_cal(j)));%* pow.dt ;

                            app.tempsm_10(k_detecte)=0;%app.time(indexm10(j));%* pow.dt ;
                            app. Amplitudem_10(k_detecte)=0;%app.Calcium_normalise_lisse( indexm10(j),ncell);
                            app. tempsm_50(k_detecte)=0;%app.time(indexm50(j));%* pow.dt ;
                            app. Amplitudem_50(k_detecte)=0;%app.Calcium_normalise_lisse( indexm50(j),ncell);
                            app.tempsm_90(k_detecte)=0;%app.time(indexm90(j));%* pow.dt ;
                            app.Amplitudem_90(k_detecte)=0;%app.Calcium_normalise_lisse(indexm90(j),ncell);
                            app.tempsd_10(k_detecte)=0;%app.time(indexd90(j));%* pow.dt ;
                            app.Amplituded_10(k_detecte)=0;%app.Calcium_normalise_lisse(indexd90(j),ncell);
                            app.tempsd_50(k_detecte)=0;%app.time(indexd50(j));%* pow.dt ;
                            app.Amplituded_50(k_detecte)=0;%app.Calcium_normalise_lisse( indexd50(j),ncell);
                            app.tempsd_90(k_detecte)=0;%app.time(indexd10(j));%* pow.dt ;
                            app.Amplituded_90(k_detecte)=0;%app.Calcium_normalise_lisse(indexd10(j),ncell);

                            app.AUC(k_detecte) = trapz(app.Calcium_normalise(start_cal(j):End_cal(j),ncell));
                            app.Duree_Halfwith(k_detecte)=0;%abs(app.time(indexd50(j))-app.time( indexm50(j)));

                            k_detecte=  k_detecte+1;
                          
                        

                    end



                    app.Spectre{1,ncell}=0;
                    app.Spectre{2,ncell}=0;
                    app.Spectre{3,ncell}=pidx;
                    app.Spectre{4,ncell}=app.Seuil;
                    app.Spectre{5,ncell}=start_cal;
                    app.Spectre{6,ncell}= End_cal;
                    app.Spectre{7,ncell}= indexm10;
                    app.Spectre{8,ncell}=indexm50;
                    app.Spectre{9,ncell}=indexm90;
                    app.Spectre{10,ncell}=indexd10;
                    app.Spectre{11,ncell}=indexd50;
                    app.Spectre{12,ncell}=indexd90;

                    app.UIAxes.Title.String=['Cell', 'No :' ,num2str(ncell)];
                    plot(app.UIAxes,app.time,app.Calcium(:,ncell))
                    hold(app.UIAxes,'on')
                    plot(app.UIAxes,app.time,app.baseline_cal(:,ncell))
                    hold(app.UIAxes,'off')

                    app.UIAxes2.Title.String=['Resulat Detection Cell', 'No :' ,num2str(ncell)];
                    plot(app.UIAxes2,app.time,app.Calcium_normalise(:,ncell))
                    hold(app.UIAxes2,'on')
                    plot(app.UIAxes2,app.time,app.Calcium_normalise_lisse(:,ncell),'r','LineWidth',3)
                    plot(app.UIAxes2,app.time(pidx),app.Calcium_normalise(pidx,ncell),'bo','MarkerSize',5  )
                    if app.flag_dCadt_Signal==0
                        plot(app.UIAxes2,app.time(1:end),app.dCadt(:,ncell),'c','LineWidth',3)
                    end
                    %
                    plot(app.UIAxes2,app.time(start_cal),app.Calcium_normalise(start_cal,ncell),'r>','MarkerSize',8,'MarkerFaceColor','auto')
                    plot(app.UIAxes2,app.time(End_cal),app.Calcium_normalise(End_cal,ncell),'r<','MarkerSize',8,'MarkerFaceColor','auto')
                    %plot(app.UIAxes2,app.time( indexm10),app.Calcium_normalise( indexm10,ncell),'rd','MarkerSize',3,'MarkerFaceColor','auto')
                    % plot(app.UIAxes2,app.time( indexm50),app.Calcium_normalise( indexm50,ncell),'rd','MarkerSize',3,'MarkerFaceColor','auto')
                    % plot(app.UIAxes2,app.time( indexm90),app.Calcium_normalise( indexm90,ncell),'rd','MarkerSize',3,'MarkerFaceColor','auto')
                    % plot(app.UIAxes2,app.time( indexd10),app.Calcium_normalise( indexd10,ncell),'rd','MarkerSize',3,'MarkerFaceColor','auto')
                    % plot(app.UIAxes2,app.time( indexd50),app.Calcium_normalise( indexd50,ncell),'rd','MarkerSize',3,'MarkerFaceColor','auto')
                    % plot(app.UIAxes2,app.time( indexd90),app.Calcium_normalise( indexd90,ncell),'rd','MarkerSize',3,'MarkerFaceColor','auto')

                    %
                    plot(app.UIAxes2,[app.time(1) app.time(end)],[app.Seuil app.Seuil],'g','LineWidth',3)
                    hold(app.UIAxes2,'off')
             
                   
                end
                waitbar(ncell/size(app.Calcium,2), f_detect ,sprintf('%d',ncell))
            end
            close(f_detect)
            %****************************************************************************
            Index_MAJ=app.Numero_Cellules>0;
            RemoveZero(app,Index_MAJ);
            %******************************************************************************************

            app.Result_Calcium = table(app.Numero_Cellules,app.Numero_transitoire,...
                app.temps_Amplitude ,app.Amplitude ,app.Debut_Transitoire,app.Fin_transitoire,...
                app.temps_mont,app.temps_decroi, app.tempsm_10, app. Amplitudem_10,...
                app. tempsm_50,app. Amplitudem_50,app.tempsm_90,app.Amplitudem_90,...
                app.tempsd_10,app.Amplituded_10,app.tempsd_50,app.Amplituded_50,...
                app.tempsd_90,app.Amplituded_90,app.AUC,app.Duree_Halfwith);

            %app.Result_Calcium(k_detecte:end,:)=[];
            app.UITable.Data= app.Result_Calcium;
            %app.CellulesListBox.Items=app.ncellfList';
            Liste_cellules=1:size(app.Calcium,2);
         
            imagesc(app.UIAxes3,app.time,Liste_cellules,app.Calcium_normalise')
           
           axis(app.UIAxes3,"tight")
           app.correctionHeatMapdtensecEditField.Value=app.dt;


        end

        % Value changed function: CellulesListBox
        function CellulesListBoxValueChanged(app, event)
           nucell = event.ValueIndex;
              %nucell= event.InteractionInformation.Item;

            % if contains(app.CellulesListBox.Items(event.InteractionInformation.Item),'X')
            % 
            %     [nbre] = strtok(app.CellulesListBox.Items(event.InteractionInformation.Item),'X');
            %     nucell=str2double(nbre);
            % else
            %     nucell=str2double(app.CellulesListBox.Items(event.InteractionInformation.Item));
            % end




            app.UIAxes.Title.String=['Resultat Detection Cell', 'No :' ,num2str(nucell)];
            plot(app.UIAxes,app.time,app.Calcium(:, nucell))
            hold(app.UIAxes,'on')
            plot(app.UIAxes,app.time, app.baseline_cal(:,nucell))
            hold(app.UIAxes,'off')
            app.UIAxes2.Title.String=['Cell', 'No :' ,num2str(nucell)];
            plot(app.UIAxes2,app.time,app.Calcium_normalise(:, nucell),'r','LineWidth',3)
            hold(app.UIAxes2,'on')
            plot(app.UIAxes2,[app.time(1) app.time(end)],[app.Seuil app.Seuil],'g','LineWidth',3)
            plot(app.UIAxes2,[app.time(1) app.time(end)],[0 0],'k','LineWidth',3)
            hold(app.UIAxes2,'off')

            if app.flag_estimatebl_done==1
                pidx=app.Spectre{3,nucell };

                %Seuil=app.Spectre{4,nucell};
                start_cal= app.Spectre{5,nucell};
                End_cal=app.Spectre{6,nucell};
                %indexm10=app.Spectre{7,nucell};
                %indexm50=app.Spectre{8,nucell};
                %indexm90=app.Spectre{9,nucell};
                %indexd10=app.Spectre{10,nucell};
                %indexd50=app.Spectre{11,nucell};
                %indexd90=app.Spectre{12,nucell};


                plot(app.UIAxes2,app.time,app.Calcium_normalise(:, nucell))
                hold(app.UIAxes2,'on')
                plot(app.UIAxes2,app.time,app.Calcium_normalise_lisse(:, nucell),'r','LineWidth',3)
                plot(app.UIAxes2,app.time(pidx),app.Calcium_normalise(pidx, nucell),'bo','MarkerSize',5  )
                if app.flag_dCadt_Signal==0
                    plot(app.UIAxes2,app.time(1:end),app.dCadt(:,nucell),'c','LineWidth',3)
                end
                plot(app.UIAxes2,[app.time(1) app.time(end)],[app.Seuil app.Seuil],'g','LineWidth',3)
                plot(app.UIAxes2,app.time(start_cal),app.Calcium_normalise(start_cal,nucell),'r>','MarkerSize',8,'MarkerFaceColor','auto')
                plot(app.UIAxes2,app.time(End_cal),app.Calcium_normalise(End_cal,nucell),'r<','MarkerSize',8,'MarkerFaceColor','auto')
                plot(app.UIAxes2,[app.time(1) app.time(end)],[0 0],'k','LineWidth',3)
                hold(app.UIAxes2,'off')
            end

            
        end

        % Callback function
        function FenetreDetectionsecEditFieldValueChanged(app, event)
            app.Fen_detection = app.FenetreDetectionsecEditField.Value;

        end

        % Value changed function: SeuilEditField
        function SeuilDetectionEditFieldValueChanged(app, event)
            app.Seuil_Cal_factor  = app.SeuilEditField.Value;

            EstimationFluominimaleButtonPushed(app, event)

        end

        % Callback function
        function LissageDFFEditFieldValueChanged(app, event)
            app.Fen_Lissage = app.LissageDFFEditField.Value;

        end

        % Callback function
        function FenetreLigneBasesecEditFieldValueChanged(app, event)
            app.Fen_Baseline = app.FenetreLigneBasesecEditField.Value;

        end

        % Button pushed function: ExclusionButton
        function ExclusionButtonPushed(app, event)
            [~,cur_cell]=ismember(app.CellulesListBox.Value,app.CellulesListBox.Items,'legacy');
            app.CellulesListBox.Items(cur_cell)={[num2str(cur_cell) 'X']};
            app.CellulesListBox.Value=app.CellulesListBox.Items(cur_cell);
            drawnow
        end

        % Button pushed function: InclusionButton
        function InclusionButtonPushed(app, event)
            [~,cur_cell]=ismember(app.CellulesListBox.Value,app.CellulesListBox.Items,'legacy');
            app.CellulesListBox.Items(cur_cell)={num2str(cur_cell)};
            app.CellulesListBox.Value=app.CellulesListBox.Items(cur_cell);
            drawnow
        end

        % Button pushed function: SauvegardeButton
        function SauvegardeButtonPushed(app, event)
            %*************************************************************************************************************
            Ncellules=app.Numero_Cellules(app.Numero_Cellules>0);

            Index_Resultat=ones(length(Ncellules),1);

            Index_garde=find(contains(app.CellulesListBox.Items(:),'X'));

            if ~isempty(Index_garde)
                for i=1:length( Index_garde)
                    tmp=(Index_garde(i)~=Ncellules(:));
                    Index_Resultat=Index_Resultat.*tmp;


                end




                Index_MAJ=logical(Index_Resultat);
                RemoveZero(app,Index_MAJ);

                app.Result_Calcium = table(app.Numero_Cellules,app.Numero_transitoire,...
                    app.temps_Amplitude ,app.Amplitude ,app.Debut_Transitoire,app.Fin_transitoire,...
                    app.temps_mont,app.temps_decroi, app.tempsm_10, app. Amplitudem_10,...
                    app. tempsm_50,app. Amplitudem_50,app.tempsm_90,app.Amplitudem_90,...
                    app.tempsd_10,app.Amplituded_10,app.tempsd_50,app.Amplituded_50,...
                    app.tempsd_90,app.Amplituded_90,app.AUC,app.Duree_Halfwith);
                app.UITable.Data= app.Result_Calcium;
                Index_NX=find(~contains(app.CellulesListBox.Items(:),'X'));
                app.CellulesListBox.Items=app.ncellfList(1,Index_NX)';
            end
            %****************************************************************************************************************
            NomG=[app.dir_result,app.Nom_fichier_Res];
            app.Result_Calcium.Properties.VariableNames=["No Cellules","No Transitoire","Tps Amplitude","Amplitude",...
                "Deb Transitoire","Fin Transitoire","Tps Montee","Tps Decroissance",...
                "Temps montee 10%", "Amplitude montee 10%", "Temps montee 50%", "Amplitude montee50%",...
                "Temps montee 90%","Amplitude montee90%", "Temps decroissance 10%", "Amplitude decroissance10%",...
                "Temps decroissance 50%", "Amplitude decroissance 50%","Temps decroissance 90%",...
                "Amplitude decroissance 90%","AUC","Demi Largeur"];
            writetable( app.Result_Calcium,NomG,'Delimiter','tab')

            %**************************************************************************************************************
            %
            %*************************************************************************************************************
            NomParamDetection=[app.dir_result,strtok(app.Nom_fichier_Res,'.'),'_ParamDetection.csv'];


            R{1,1}=num2str(app.FrequenceEchantillonageHzEditField.Value);
            R{1,2}=num2str(app.Seuil);
            R{1,3}=num2str(app.FenetreDetectionsecEditField.Value);
            R{1,4}=num2str(app.LissageDFFEditField.Value);
            R{1,5}=num2str(app.fenetreestimationFluominimalesecEditField.Value);
            R{1,6}=num2str(app.exclusionsecEditField.Value);

            Result_ParamDetection=cell2table(R);
            Result_ParamDetection.Properties.VariableNames=["Frequence Echantillonage (Hz)","Facteur Seuil",...
                "Fenetre Detection (sec)","Lissage DFoF%","Fenetre Ligne base(sec)",...
                "Exclusion(sec)"];
            writetable(  Result_ParamDetection, NomParamDetection,'Delimiter','tab')



            NomBaseLine=[app.dir_result,strtok(app.Nom_fichier_Res,'.'),'_CalciumBaseLine.csv'];
            Temp_Calcium_bl=zeros(size(app.time,1),size(app.baseline_cal,2)+1);
            Temp_Calcium_bl(:,1)=app.time;Temp_Calcium_bl(:,2:end)=app.baseline_cal;
            Result_CalciumBaseline=array2table(Temp_Calcium_bl);
            writetable( Result_CalciumBaseline,NomBaseLine,'Delimiter','tab')




            NomCalNom=[app.dir_result,strtok(app.Nom_fichier_Res,'.'),'_CalciumDFoF.csv'];
            Temp_Calcium_norm=zeros(size(app.time,1),size(app.Calcium_normalise,2)+1);
            Temp_Calcium_norm(:,1)=app.time;Temp_Calcium_norm(:,2:end)=app.Calcium_normalise;
            Result_CalciumNormalise=array2table(Temp_Calcium_norm);

            Result_CalciumNormalise.Properties.VariableNames=[string(app.calciumVarnames)];
            writetable( Result_CalciumNormalise,NomCalNom,'Delimiter','tab')


            %
            % app.Numero_Cellules,app.Numero_transitoire,...
            %     app.temps_Amplitude ,app.Amplitude ,app.Debut_Transitoire,app.Fin_transitoire,...
            %     app.temps_mont,app.temps_decroi, app.tempsm_10, app. Amplitudem_10,...
            %                 app. tempsm_50,app. Amplitudem_50,app.tempsm_90,app.Amplitudem_90,...
            %                 app.tempsd_10,app.Amplituded_10,app.tempsd_50,app.Amplituded_50,...
            %                 app.tempsd_90,app.Amplituded_90,app.AUC,app.Duree_Halfwith
            if app.flag_protocol==1
                NomPT=[app.dir_result,strtok(app.Nom_fichier_Res,'.'),'_ProtocolTime.csv'];
                Result_Protocol=table(app.Time_DebFin_Protocol(:,1),app.Time_DebFin_Protocol(:,2));
                Result_Protocol.Properties.VariableNames=["Start","Stop"];
                writetable( Result_Protocol,NomPT,'Delimiter','tab')





                for i=1:size(app.Time_DebFin_Protocol,1)
                    NomP=[app.dir_result, app.NameProtocol{i},app.Nom_fichier_Res];
                    index=find(app.temps_Amplitude>app.Time_DebFin_Protocol(i,1) & app.temps_Amplitude<app.Time_DebFin_Protocol(i,2) );
                    Result_Calcium_Protocol= table( app.Numero_Cellules(index) ,app.Numero_transitoire(index) ,...
                        app.temps_Amplitude(index) ,app.Amplitude(index)  ,app.Debut_Transitoire(index) ,app.Fin_transitoire(index) ,...
                        app.temps_mont(index) ,app.temps_decroi(index) , app.tempsm_10(index) , app. Amplitudem_10(index) ,...
                        app. tempsm_50(index) ,app. Amplitudem_50(index) ,app.tempsm_90(index) ,app.Amplitudem_90(index) ,...
                        app.tempsd_10(index) ,app.Amplituded_10(index) ,app.tempsd_50(index) ,app.Amplituded_50(index) ,...
                        app.tempsd_90(index) ,app.Amplituded_90(index) ,app.AUC(index) ,app.Duree_Halfwith(index) );

                    Result_Calcium_Protocol.Properties.VariableNames=["No Cellules","No Transitoire","Tps Amplitude","Amplitude",...
                        "Deb Transitoire","Fin Transitoire","Tps Montee","Tps Decroissance",...
                        "Temps montee 10%", "Amplitude montee 10%", "Temps montee 50%", "Amplitude montee50%",...
                        "Temps montee 90%","Amplitude montee90%", "Temps decroissance 10%", "Amplitude decroissance10%",...
                        "Temps decroissance 50%", "Amplitude decroissance 50%","Temps decroissance 90%",...
                        "Amplitude decroissance 90%","AUC","Demi Largeur"];
                    writetable( Result_Calcium_Protocol,NomP,'Delimiter','tab')


                end
            end

        end

        % Callback function
        function NomFichierResultatsEditFieldValueChanged(app, event)
            app.Nom_fichier_Res = app.NomFichierResultatsEditField.Value;

        end

        % Value changed function: exclusionsecEditField
        function exclusionsecEditFieldValueChanged(app, event)
            app.Fen_Exclusion = app.exclusionsecEditField.Value;

        end

        % Value changed function: ProtocoleCheckBox
        function protocoleCheckBoxValueChanged(app, event)
            app.flag_protocol = app.ProtocoleCheckBox.Value;

        end

        % Button pushed function: CreationProtocoleButton
        function extractionprotocoleButtonPushed(app, event)
            if app.flag_protocol==1

                figure('Name','Press Return when Done','KeyPressFcn',@(obj,evt) 0)
                plot(app.time,app.Calcium(:,:))
                dcm_obj = datacursormode(gcf);
                waitfor(gcf,'CurrentCharacter');
                app.curChar=uint8(get(gcf,'CurrentCharacter'));
                app.c_info = getCursorInfo(dcm_obj);
                close(gcf)
                temp=struct2table(app.c_info);
                temp1=table2array(temp(:,2));
                % temp2=temp(:,3);

                ttrie=sort(temp1(:,1));
                app.P_be=reshape(ttrie,[2,round(size(ttrie,1)/2)])';
                %dt=mean(diff(app.time));
                ammp_max=max(max(app.Calcium(:,:)));
                colormap(jet(size(app.P_be,1)));
                cmap=colormap;
                plot(app.UIAxes,app.time,app.Calcium(:,:))
                hold(app.UIAxes,'on')
                for i=1:size(app.P_be,1)
                    app.NameProtocol{i}=['Protocol No ',num2str(i)];
                    x=[app.P_be(i,1) app.P_be(i,1) app.P_be(i,2)  app.P_be(i,2)];
                    y=[0 ammp_max  ammp_max 0];


                    %shape =
                    patch(app.UIAxes,x,y,cmap(i,:),'FaceAlpha',0.3,'EdgeColor','none');

                end
                close(gcf)
                hold(app.UIAxes,'off')
                app.Time_DebFin_Protocol=app.P_be(:,:);%.*dt;




            end
        end

        % Callback function
        function FrequenceEchantillonageHzEditFieldValueChanged(app, event)
            app.fr = app.FrequenceEchantillonageHzEditField.Value;

        end

        % Value changed function: fenetreestimationFluominimalesecEditField
        function fenetreestimationFluominimalesecEditFieldValueChanged(app, event)
            app.Fen_BaseLine = app.fenetreestimationFluominimalesecEditField.Value;
            EstimationFluominimaleButtonPushed(app, event)

        end

        % Value changed function: MethodesplinebaselineCheckBox
        function MethodesplinebaselineCheckBoxValueChanged(app, event)
            app.flag_baseline = app.MethodesplinebaselineCheckBox.Value;

        end

        % Value changed function: IntervalleminEditField
        function IntervalleminEditFieldValueChanged(app, event)
            app.minIntermin = app.IntervalleminEditField.Value;

        end

        % Value changed function: dCadtouSignalCheckBox
        function dCadtouSignalCheckBoxValueChanged(app, event)
            app.flag_dCadt_Signal = app.dCadtouSignalCheckBox.Value;
           
        end

        % Value changed function: EcarttypeouMedianeCheckBox
        function EcarttypeouMedianeCheckBoxValueChanged(app, event)
            app.flag_std_median = app.EcarttypeouMedianeCheckBox.Value;
            
        end

        % Value changed function: correctionHeatMapdtensecEditField
        function correctionHeatMapdtensecEditFieldValueChanged(app, event)
            deltat = app.correctionHeatMapdtensecEditField.Value;

             Liste_cellules=1:size(app.Calcium,2);
           timeraster=(deltat:deltat:app.time(end));
            yy=zeros(size(app.Calcium,2),length(timeraster));
            for cell=1:size(app.Calcium,2)

                yy(cell,:)=interp1(app.time,app.Calcium_normalise(:,cell),timeraster);

            end
            imagesc(app.UIAxes3,timeraster,Liste_cellules,yy)
          
           axis(app.UIAxes3,"tight")
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 1422 963];
            app.UIFigure.Name = 'MATLAB App';

            % Create TabGroup
            app.TabGroup = uitabgroup(app.UIFigure);
            app.TabGroup.Position = [17 16 1397 942];

            % Create NeuroneAnalyseTab
            app.NeuroneAnalyseTab = uitab(app.TabGroup);
            app.NeuroneAnalyseTab.SizeChangedFcn = createCallbackFcn(app, @OuvrirfichiercsvButtonPushed, true);
            app.NeuroneAnalyseTab.Title = 'Neurone Analyse';

            % Create UIAxes
            app.UIAxes = uiaxes(app.NeuroneAnalyseTab);
            title(app.UIAxes, 'Calcium')
            xlabel(app.UIAxes, 'time (sec)')
            ylabel(app.UIAxes, 'UA')
            zlabel(app.UIAxes, 'Z')
            app.UIAxes.FontWeight = 'bold';
            app.UIAxes.Position = [452 566 877 287];

            % Create UIAxes2
            app.UIAxes2 = uiaxes(app.NeuroneAnalyseTab);
            title(app.UIAxes2, 'Calcium')
            xlabel(app.UIAxes2, 'time(sec)')
            ylabel(app.UIAxes2, 'dfof')
            zlabel(app.UIAxes2, 'Z')
            app.UIAxes2.FontWeight = 'bold';
            app.UIAxes2.Position = [452 267 877 277];

            % Create OuvrirfichiercsvButton
            app.OuvrirfichiercsvButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.OuvrirfichiercsvButton.ButtonPushedFcn = createCallbackFcn(app, @OuvrirfichiercsvButtonPushed, true);
            app.OuvrirfichiercsvButton.Position = [12 850 104 23];
            app.OuvrirfichiercsvButton.Text = 'Ouvrir fichier csv';

            % Create CellulesListBox_2Label
            app.CellulesListBox_2Label = uilabel(app.NeuroneAnalyseTab);
            app.CellulesListBox_2Label.HorizontalAlignment = 'right';
            app.CellulesListBox_2Label.Position = [60 688 48 22];
            app.CellulesListBox_2Label.Text = 'Cellules';

            % Create CellulesListBox
            app.CellulesListBox = uilistbox(app.NeuroneAnalyseTab);
            app.CellulesListBox.Items = {};
            app.CellulesListBox.ValueChangedFcn = createCallbackFcn(app, @CellulesListBoxValueChanged, true);
            app.CellulesListBox.Position = [123 412 146 300];
            app.CellulesListBox.Value = {};

            % Create fenetreestimationFluominimalesecEditFieldLabel
            app.fenetreestimationFluominimalesecEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.fenetreestimationFluominimalesecEditFieldLabel.HorizontalAlignment = 'right';
            app.fenetreestimationFluominimalesecEditFieldLabel.FontWeight = 'bold';
            app.fenetreestimationFluominimalesecEditFieldLabel.Position = [43 325 226 22];
            app.fenetreestimationFluominimalesecEditFieldLabel.Text = 'fenetre estimation Fluo minimale (sec)';

            % Create fenetreestimationFluominimalesecEditField
            app.fenetreestimationFluominimalesecEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.fenetreestimationFluominimalesecEditField.Limits = [2 5000];
            app.fenetreestimationFluominimalesecEditField.ValueChangedFcn = createCallbackFcn(app, @fenetreestimationFluominimalesecEditFieldValueChanged, true);
            app.fenetreestimationFluominimalesecEditField.Position = [268 327 58 22];
            app.fenetreestimationFluominimalesecEditField.Value = 500;

            % Create EstimationFluominimaleButton
            app.EstimationFluominimaleButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.EstimationFluominimaleButton.ButtonPushedFcn = createCallbackFcn(app, @EstimationFluominimaleButtonPushed, true);
            app.EstimationFluominimaleButton.Position = [12 813 149 23];
            app.EstimationFluominimaleButton.Text = 'Estimation Fluo minimale';

            % Create IntervalleminEditFieldLabel
            app.IntervalleminEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.IntervalleminEditFieldLabel.HorizontalAlignment = 'right';
            app.IntervalleminEditFieldLabel.FontWeight = 'bold';
            app.IntervalleminEditFieldLabel.Position = [34 76 82 22];
            app.IntervalleminEditFieldLabel.Text = 'Intervalle min';

            % Create IntervalleminEditField
            app.IntervalleminEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.IntervalleminEditField.Limits = [0.01 5000];
            app.IntervalleminEditField.ValueChangedFcn = createCallbackFcn(app, @IntervalleminEditFieldValueChanged, true);
            app.IntervalleminEditField.FontWeight = 'bold';
            app.IntervalleminEditField.Position = [122 76 84 22];
            app.IntervalleminEditField.Value = 300;

            % Create MethodesplinebaselineCheckBox
            app.MethodesplinebaselineCheckBox = uicheckbox(app.NeuroneAnalyseTab);
            app.MethodesplinebaselineCheckBox.ValueChangedFcn = createCallbackFcn(app, @MethodesplinebaselineCheckBoxValueChanged, true);
            app.MethodesplinebaselineCheckBox.Text = 'Methode spline baseline';
            app.MethodesplinebaselineCheckBox.Position = [39 111 151 22];

            % Create LissageDFFLabel
            app.LissageDFFLabel = uilabel(app.NeuroneAnalyseTab);
            app.LissageDFFLabel.HorizontalAlignment = 'right';
            app.LissageDFFLabel.FontWeight = 'bold';
            app.LissageDFFLabel.Position = [51 287 76 22];
            app.LissageDFFLabel.Text = 'Lissage DFF';

            % Create LissageDFFEditField
            app.LissageDFFEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.LissageDFFEditField.FontWeight = 'bold';
            app.LissageDFFEditField.Position = [184 287 58 22];

            % Create FenetreDetectionsecEditFieldLabel
            app.FenetreDetectionsecEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.FenetreDetectionsecEditFieldLabel.HorizontalAlignment = 'right';
            app.FenetreDetectionsecEditFieldLabel.FontWeight = 'bold';
            app.FenetreDetectionsecEditFieldLabel.Position = [43 218 131 22];
            app.FenetreDetectionsecEditFieldLabel.Text = 'FenetreDetection(sec)';

            % Create FenetreDetectionsecEditField
            app.FenetreDetectionsecEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.FenetreDetectionsecEditField.FontWeight = 'bold';
            app.FenetreDetectionsecEditField.Position = [184 218 66 22];

            % Create FrequenceEchantillonageHzEditFieldLabel
            app.FrequenceEchantillonageHzEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.FrequenceEchantillonageHzEditFieldLabel.HorizontalAlignment = 'right';
            app.FrequenceEchantillonageHzEditFieldLabel.FontWeight = 'bold';
            app.FrequenceEchantillonageHzEditFieldLabel.Position = [45 357 174 22];
            app.FrequenceEchantillonageHzEditFieldLabel.Text = 'FrequenceEchantillonage(Hz)';

            % Create FrequenceEchantillonageHzEditField
            app.FrequenceEchantillonageHzEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.FrequenceEchantillonageHzEditField.FontWeight = 'bold';
            app.FrequenceEchantillonageHzEditField.Position = [234 359 100 22];

            % Create cheminEditFieldLabel
            app.cheminEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.cheminEditFieldLabel.HorizontalAlignment = 'right';
            app.cheminEditFieldLabel.Position = [268 888 44 22];
            app.cheminEditFieldLabel.Text = 'chemin';

            % Create cheminEditField
            app.cheminEditField = uieditfield(app.NeuroneAnalyseTab, 'text');
            app.cheminEditField.Position = [327 888 333 22];

            % Create NomfichieraanalyserLabel
            app.NomfichieraanalyserLabel = uilabel(app.NeuroneAnalyseTab);
            app.NomfichieraanalyserLabel.HorizontalAlignment = 'right';
            app.NomfichieraanalyserLabel.Position = [691 888 124 22];
            app.NomfichieraanalyserLabel.Text = 'Nom fichier a analyser';

            % Create NomfichieraanalyserEditField
            app.NomfichieraanalyserEditField = uieditfield(app.NeuroneAnalyseTab, 'text');
            app.NomfichieraanalyserEditField.Position = [830 888 167 22];

            % Create NomFichierResultatsEditFieldLabel
            app.NomFichierResultatsEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.NomFichierResultatsEditFieldLabel.HorizontalAlignment = 'right';
            app.NomFichierResultatsEditFieldLabel.Position = [1016 888 123 22];
            app.NomFichierResultatsEditFieldLabel.Text = 'Nom Fichier Resultats';

            % Create NomFichierResultatsEditField
            app.NomFichierResultatsEditField = uieditfield(app.NeuroneAnalyseTab, 'text');
            app.NomFichierResultatsEditField.Position = [1154 888 175 22];

            % Create UITable
            app.UITable = uitable(app.NeuroneAnalyseTab);
            app.UITable.ColumnName = {'No Cellules'; 'No Transitoire'; 'Tps Amplitude'; 'Amplitude'; 'Deb Transitoire'; 'Fin Transitoire'; 'Tps Montee'; 'Tps Decroissance'; 'Temps montee 10%'; 'Amplitude montee 10%'; 'Temps montee 50%'; 'Amplitude montee50%'; 'Temps montee 90%'; 'Amplitude montee90%'; 'Temps decroissance 10%'; 'Amplitude decroissance10%'; 'Temps decroissance 50%'; 'Amplitude decroissance 50%'; 'Temps decroissance 90%'; 'Amplitude decroissance 90%'; 'AUC'; 'Demi Largeur'};
            app.UITable.RowName = {};
            app.UITable.Position = [301 38 1050 185];

            % Create exclusionsecEditFieldLabel
            app.exclusionsecEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.exclusionsecEditFieldLabel.HorizontalAlignment = 'right';
            app.exclusionsecEditFieldLabel.FontWeight = 'bold';
            app.exclusionsecEditFieldLabel.Position = [43 182 92 22];
            app.exclusionsecEditFieldLabel.Text = 'exclusion (sec)';

            % Create exclusionsecEditField
            app.exclusionsecEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.exclusionsecEditField.ValueChangedFcn = createCallbackFcn(app, @exclusionsecEditFieldValueChanged, true);
            app.exclusionsecEditField.FontWeight = 'bold';
            app.exclusionsecEditField.Position = [184 182 66 22];

            % Create InclusionButton
            app.InclusionButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.InclusionButton.ButtonPushedFcn = createCallbackFcn(app, @InclusionButtonPushed, true);
            app.InclusionButton.Position = [283 687 100 23];
            app.InclusionButton.Text = 'Inclusion';

            % Create ExclusionButton
            app.ExclusionButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.ExclusionButton.ButtonPushedFcn = createCallbackFcn(app, @ExclusionButtonPushed, true);
            app.ExclusionButton.Position = [283 642 100 23];
            app.ExclusionButton.Text = 'Exclusion';

            % Create DetectionButton
            app.DetectionButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.DetectionButton.ButtonPushedFcn = createCallbackFcn(app, @DetectionButtonPushed, true);
            app.DetectionButton.Position = [12 779 100 23];
            app.DetectionButton.Text = 'Detection';

            % Create dCadtouSignalCheckBox
            app.dCadtouSignalCheckBox = uicheckbox(app.NeuroneAnalyseTab);
            app.dCadtouSignalCheckBox.ValueChangedFcn = createCallbackFcn(app, @dCadtouSignalCheckBoxValueChanged, true);
            app.dCadtouSignalCheckBox.Text = 'dCadt ou Signal';
            app.dCadtouSignalCheckBox.Position = [178 779 107 22];

            % Create ProtocoleCheckBox
            app.ProtocoleCheckBox = uicheckbox(app.NeuroneAnalyseTab);
            app.ProtocoleCheckBox.ValueChangedFcn = createCallbackFcn(app, @protocoleCheckBoxValueChanged, true);
            app.ProtocoleCheckBox.Text = 'Protocole Check';
            app.ProtocoleCheckBox.Position = [192 850 110 22];

            % Create SeuilEditFieldLabel
            app.SeuilEditFieldLabel = uilabel(app.NeuroneAnalyseTab);
            app.SeuilEditFieldLabel.HorizontalAlignment = 'right';
            app.SeuilEditFieldLabel.FontWeight = 'bold';
            app.SeuilEditFieldLabel.Position = [45 245 34 22];
            app.SeuilEditFieldLabel.Text = 'Seuil';

            % Create SeuilEditField
            app.SeuilEditField = uieditfield(app.NeuroneAnalyseTab, 'numeric');
            app.SeuilEditField.Limits = [0.01 100];
            app.SeuilEditField.ValueChangedFcn = createCallbackFcn(app, @SeuilDetectionEditFieldValueChanged, true);
            app.SeuilEditField.FontWeight = 'bold';
            app.SeuilEditField.Position = [184 245 66 22];
            app.SeuilEditField.Value = 2;

            % Create CreationProtocoleButton
            app.CreationProtocoleButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.CreationProtocoleButton.ButtonPushedFcn = createCallbackFcn(app, @extractionprotocoleButtonPushed, true);
            app.CreationProtocoleButton.Position = [190 813 114 23];
            app.CreationProtocoleButton.Text = 'Creation Protocole';

            % Create SauvegardeButton
            app.SauvegardeButton = uibutton(app.NeuroneAnalyseTab, 'push');
            app.SauvegardeButton.ButtonPushedFcn = createCallbackFcn(app, @SauvegardeButtonPushed, true);
            app.SauvegardeButton.Position = [12 739 100 23];
            app.SauvegardeButton.Text = 'Sauvegarde';

            % Create EcarttypeouMedianeCheckBox
            app.EcarttypeouMedianeCheckBox = uicheckbox(app.NeuroneAnalyseTab);
            app.EcarttypeouMedianeCheckBox.ValueChangedFcn = createCallbackFcn(app, @EcarttypeouMedianeCheckBoxValueChanged, true);
            app.EcarttypeouMedianeCheckBox.Text = 'Ecart-type ou Mediane';
            app.EcarttypeouMedianeCheckBox.Position = [268 245 143 22];

            % Create RasterTab
            app.RasterTab = uitab(app.TabGroup);
            app.RasterTab.Title = 'Raster';

            % Create UIAxes3
            app.UIAxes3 = uiaxes(app.RasterTab);
            title(app.UIAxes3, 'Amplitude Raster')
            xlabel(app.UIAxes3, 'time(sec)')
            ylabel(app.UIAxes3, 'No Cellules')
            zlabel(app.UIAxes3, 'Z')
            app.UIAxes3.Position = [150 170 998 681];

            % Create correctionHeatMapdtensecEditFieldLabel
            app.correctionHeatMapdtensecEditFieldLabel = uilabel(app.RasterTab);
            app.correctionHeatMapdtensecEditFieldLabel.HorizontalAlignment = 'right';
            app.correctionHeatMapdtensecEditFieldLabel.Position = [36 76 170 22];
            app.correctionHeatMapdtensecEditFieldLabel.Text = 'correction HeatMap dt en (sec)';

            % Create correctionHeatMapdtensecEditField
            app.correctionHeatMapdtensecEditField = uieditfield(app.RasterTab, 'numeric');
            app.correctionHeatMapdtensecEditField.ValueChangedFcn = createCallbackFcn(app, @correctionHeatMapdtensecEditFieldValueChanged, true);
            app.correctionHeatMapdtensecEditField.Position = [221 76 100 22];

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = Cal_Analyse_Neuron_ver1_exported

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end