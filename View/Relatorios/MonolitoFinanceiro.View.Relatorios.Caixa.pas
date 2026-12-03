unit MonolitoFinanceiro.View.Relatorios.Caixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, RLReport,
  MonolitoFinanceiro.Model.Caixa;

type
  TformRelatorioCaixa = class(TForm)
    relatorioCaixa: TRLReport;
    tituloCaixa: TRLBand;
    RlLLabel1: TRLLabel;
    RLLabel3: TRLLabel;
    RLSystemInfo1: TRLSystemInfo;
    BandInformacoesColunas: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText5: TRLDBText;
    RLBand3: TRLBand;
    RLSystemInfo2: TRLSystemInfo;
    DataSource2: TDataSource;
    RLDBText4: TRLDBText;
    BandNomeColunas: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel1: TRLLabel;
    RLLabel7: TRLLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formRelatorioCaixa: TformRelatorioCaixa;

implementation

{$R *.dfm}

end.
