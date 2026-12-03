object DMconexao: TDMconexao
  OnCreate = DataModuleCreate
  Height = 750
  Width = 1000
  PixelsPerInch = 120
  object SQLConexao: TFDConnection
    Params.Strings = (
      'Database=mydb'
      'User_Name=root'
      'Port=3307'
      'Password=123456'
      'DriverID=MySQL')
    LoginPrompt = False
    Left = 184
    Top = 96
  end
end
