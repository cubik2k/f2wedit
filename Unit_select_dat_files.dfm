object Form_select_dat_files: TForm_select_dat_files
  Left = 587
  Top = 322
  BorderStyle = bsDialog
  Caption = 'Setup - F2wedit'
  ClientHeight = 441
  ClientWidth = 630
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 15
  object Label1: TLabel
    Left = 12
    Top = 12
    Width = 610
    Height = 18
    AutoSize = False
    Caption = 'PLEASE PAY ATTENTION WHICH FALLOUT GAME YOU SELECT.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 8
    Top = 199
    Width = 614
    Height = 18
    AutoSize = False
    Caption = 
      'ATTENTION! *.DAT FILES MUST CORRESPOND WITH THE PROPER VERSION O' +
      'F GAME.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object BitBtn4: TBitBtn
    Left = 12
    Top = 36
    Width = 110
    Height = 25
    Caption = '[Game] Data...'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = BitBtn4Click
  end
  object Edit4: TEdit
    Left = 128
    Top = 38
    Width = 482
    Height = 23
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 408
    Top = 70
    Width = 214
    Height = 112
    Caption = ' Select game'#39's language '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object RadioButton1: TRadioButton
      Left = 16
      Top = 22
      Width = 129
      Height = 20
      Caption = 'data\text\english'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object RadioButton2: TRadioButton
      Left = 16
      Top = 52
      Width = 129
      Height = 20
      Caption = 'data\text\german'
      TabOrder = 1
      OnClick = RadioButton2Click
    end
    object RadioButton3: TRadioButton
      Left = 16
      Top = 82
      Width = 129
      Height = 20
      Caption = 'data\text\russian'
      TabOrder = 2
      OnClick = RadioButton3Click
    end
  end
  object CheckBox2: TCheckBox
    Left = 12
    Top = 223
    Width = 610
    Height = 20
    Caption = 'Select *.DAT files from game directory.'
    Checked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    State = cbChecked
    TabOrder = 3
    OnClick = CheckBox2Click
  end
  object GroupBox2: TGroupBox
    Left = 12
    Top = 249
    Width = 610
    Height = 108
    Caption = ' DAT Files '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object BitBtn1: TBitBtn
      Left = 8
      Top = 18
      Width = 100
      Height = 23
      Caption = 'master.dat...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object Edit1: TEdit
      Left = 114
      Top = 20
      Width = 484
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object BitBtn2: TBitBtn
      Left = 8
      Top = 48
      Width = 100
      Height = 23
      Caption = 'critter.dat...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn2Click
    end
    object Edit2: TEdit
      Left = 114
      Top = 50
      Width = 484
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object BitBtn3: TBitBtn
      Left = 8
      Top = 76
      Width = 100
      Height = 23
      Caption = 'patch file *.dat...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = BitBtn3Click
    end
    object Edit3: TEdit
      Left = 114
      Top = 78
      Width = 484
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
  end
  object CheckBox1: TCheckBox
    Left = 12
    Top = 363
    Width = 225
    Height = 20
    Caption = 'Set READ_ONLY attrib for *.pro files'
    Checked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    State = cbChecked
    TabOrder = 5
  end
  object CheckBox3: TCheckBox
    Left = 0
    Top = 0
    Width = 0
    Height = 0
    TabOrder = 6
    Visible = False
  end
  object Button1: TButton
    Left = 200
    Top = 401
    Width = 100
    Height = 28
    Caption = 'OK'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 330
    Top = 401
    Width = 100
    Height = 28
    Cancel = True
    Caption = 'Cancel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    OnClick = Button2Click
  end
  object GroupBox3: TGroupBox
    Left = 12
    Top = 70
    Width = 390
    Height = 112
    Caption = 'Auto detect language'
    TabOrder = 9
    object Label3: TLabel
      Left = 16
      Top = 52
      Width = 36
      Height = 15
      Caption = 'Label3'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object RadioButtonAuto: TRadioButton
      Left = 16
      Top = 22
      Width = 360
      Height = 17
      Caption = 'Click for autodetect (from fallout2.cfg / DAT)'
      TabOrder = 0
      OnClick = RadioButtonAutoClick
    end
    object CheckBoxPolishEncoding: TCheckBox
      Left = 16
      Top = 82
      Width = 360
      Height = 20
      Caption = 'polish font encoding (CP1250, \english\ folder)'
      Color = clBtnFace
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsItalic]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      OnClick = CheckBoxPolishEncodingClick
    end
  end
end
