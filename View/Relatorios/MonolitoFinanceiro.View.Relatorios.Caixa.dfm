object formRelatorioCaixa: TformRelatorioCaixa
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio Caixas'
  ClientHeight = 767
  ClientWidth = 996
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object relatorioCaixa: TRLReport
    Left = -4
    Top = 8
    Width = 992
    Height = 1403
    DataSource = DataSource2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -17
    Font.Name = 'Arial'
    Font.Style = []
    object tituloCaixa: TRLBand
      Left = 47
      Top = 47
      Width = 898
      Height = 90
      BandType = btTitle
      object RlLLabel1: TRLLabel
        Left = 201
        Top = 20
        Width = 370
        Height = 38
        Caption = 'Movimenta'#231#245'es Caixas'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -33
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel3: TRLLabel
        Left = 138
        Top = 65
        Width = 157
        Height = 19
        Caption = 'Relat'#243'rio gerado em '
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 313
        Top = 64
        Width = 48
        Height = 19
        Info = itNow
        Text = ''
      end
    end
    object BandInformacoesColunas: TRLBand
      Left = 47
      Top = 196
      Width = 898
      Height = 77
      object RLDBText1: TRLDBText
        Left = 15
        Top = 33
        Width = 96
        Height = 19
        DataField = 'numero_doc'
        DataSource = DataSource2
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 185
        Top = 33
        Width = 39
        Height = 19
        DataField = 'valor'
        DataSource = DataSource2
        Text = ''
      end
      object RLDBText5: TRLDBText
        Left = 495
        Top = 33
        Width = 155
        Height = 19
        DataField = 'data_cadastro_caixa'
        DataSource = DataSource2
        Text = ''
      end
      object RLDBText4: TRLDBText
        Left = 264
        Top = 33
        Width = 31
        Height = 19
        DataField = 'tipo'
        DataSource = DataSource2
        Text = ''
      end
    end
    object RLBand3: TRLBand
      Left = 47
      Top = 273
      Width = 898
      Height = 61
      BandType = btFooter
      object RLSystemInfo2: TRLSystemInfo
        Left = 727
        Top = 16
        Width = 112
        Height = 19
        Info = itPageNumber
        Text = ''
      end
    end
    object BandNomeColunas: TRLBand
      Left = 47
      Top = 137
      Width = 898
      Height = 59
      BandType = btColumnHeader
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -20
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      object RLLabel2: TRLLabel
        Left = 15
        Top = 14
        Width = 129
        Height = 24
        Caption = 'N'#250'mero Doc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel5: TRLLabel
        Left = 185
        Top = 14
        Width = 55
        Height = 24
        Caption = 'Valor'
      end
      object RLLabel1: TRLLabel
        Left = 264
        Top = 14
        Width = 225
        Height = 24
        Caption = 'Tipo Receita/Despesa'
      end
      object RLLabel7: TRLLabel
        Left = 495
        Top = 14
        Width = 170
        Height = 24
        Caption = 'Data de Cadastro'
      end
    end
  end
  object DataSource2: TDataSource
    DataSet = DMcaixa.cdsCaixa
    Left = 777
    Top = 357
  end
end
