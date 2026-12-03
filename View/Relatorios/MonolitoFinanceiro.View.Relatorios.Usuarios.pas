unit MonolitoFinanceiro.View.Relatorios.Usuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport,
  MonolitoFinanceiro.Model.Usuarios, Data.DB;

type
  TformRelatorioUsuarios = class(TForm)
    relatorioUsuarios: TRLReport;
    RlLLabel1: TRLLabel;
    DataSource2: TDataSource;
    tituloUsuarios: TRLBand;
    BandInformacoesColunas: TRLBand;
    RLLabel3: TRLLabel;
    RLSystemInfo1: TRLSystemInfo;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText5: TRLDBText;
    RLBand3: TRLBand;
    RLSystemInfo2: TRLSystemInfo;
    BandNomesColunas: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel7: TRLLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formRelatorioUsuarios: TformRelatorioUsuarios;

implementation

{$R *.dfm}



end.
