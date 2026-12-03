object formRelatorioUsuarios: TformRelatorioUsuarios
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio Usu'#225'rio'
  ClientHeight = 709
  ClientWidth = 1012
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  WindowState = wsMaximized
  TextHeight = 15
  object relatorioUsuarios: TRLReport
    Left = 1
    Top = 0
    Width = 992
    Height = 1403
    DataSource = DataSource2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -17
    Font.Name = 'Arial'
    Font.Style = []
    object tituloUsuarios: TRLBand
      Left = 47
      Top = 47
      Width = 898
      Height = 98
      BandType = btTitle
      object RlLLabel1: TRLLabel
        Left = 204
        Top = 20
        Width = 299
        Height = 38
        Caption = 'Relat'#243'rio Usu'#225'rios'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -33
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel3: TRLLabel
        Left = 121
        Top = 64
        Width = 157
        Height = 19
        Caption = 'Relat'#243'rio gerado em '
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 300
        Top = 64
        Width = 48
        Height = 19
        Info = itNow
        Text = ''
      end
    end
    object BandInformacoesColunas: TRLBand
      Left = 47
      Top = 233
      Width = 898
      Height = 64
      object RLDBText1: TRLDBText
        Left = 15
        Top = 17
        Width = 108
        Height = 19
        DataField = 'nome_usuario'
        DataSource = DataSource2
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 204
        Top = 16
        Width = 39
        Height = 19
        DataField = 'login'
        DataSource = DataSource2
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 385
        Top = 17
        Width = 47
        Height = 19
        DataField = 'status'
        DataSource = DataSource2
        Text = ''
      end
      object RLDBText5: TRLDBText
        Left = 522
        Top = 17
        Width = 171
        Height = 19
        DataField = 'data_cadastro_usuario'
        DataSource = DataSource2
        Text = ''
      end
    end
    object RLBand3: TRLBand
      Left = 47
      Top = 297
      Width = 898
      Height = 57
      BandType = btFooter
      object RLSystemInfo2: TRLSystemInfo
        Left = 647
        Top = 16
        Width = 112
        Height = 19
        Info = itPageNumber
        Text = ''
      end
    end
    object BandNomesColunas: TRLBand
      Left = 47
      Top = 145
      Width = 898
      Height = 88
      BandType = btColumnHeader
      object RLLabel2: TRLLabel
        Left = 15
        Top = 32
        Width = 60
        Height = 24
        Caption = 'Nome'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel4: TRLLabel
        Left = 204
        Top = 32
        Width = 59
        Height = 24
        Caption = 'Login'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel5: TRLLabel
        Left = 385
        Top = 32
        Width = 67
        Height = 24
        Caption = 'Status'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel7: TRLLabel
        Left = 522
        Top = 32
        Width = 170
        Height = 24
        Caption = 'Data de Cadastro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object DataSource2: TDataSource
    DataSet = DMusuarios.cdsUsuarios
    Left = 793
    Top = 413
  end
end
