unit Unit_select_dat_files;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, IniFiles, FileCtrl, StrUtils;

type
  TForm_select_dat_files = class(TForm)
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Edit2: TEdit;
    Edit3: TEdit;
    Button1: TButton;
    Button2: TButton;
    BitBtn4: TBitBtn;
    Edit4: TEdit;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox; // niewidoczny, zachowany dla kompatybilności
    Label1: TLabel;
    Label2: TLabel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton; // English
    RadioButton2: TRadioButton; // German
    RadioButton3: TRadioButton;
    GroupBox3: TGroupBox;
    RadioButtonAuto: TRadioButton;
    Label3: TLabel;
    CheckBoxPolishEncoding: TCheckBox; // Russian
    // AUTO is created dynamically in FormCreate (for backward-compatible DFM)
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure RadioButtonAutoClick(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure CheckBoxPolishEncodingClick(Sender: TObject);
  private
    procedure SetDatFieldsEnabled(Enabled: Boolean);
    procedure EnsureAutoUI;
    procedure UpdateAutoDetection;
    procedure SavePolishEncodingToIni(Value: Boolean);
    // procedure AutoRadioClick(Sender: TObject);
    function GetSelectedLanguageForIni: string;
  public
  end;

var
  Form_select_dat_files: TForm_select_dat_files;
  dat_files_in_game_dir: String[1];

implementation

uses Unit_Main;

{$R *.dfm}

// --- Pomocnicza: włącza/wyłącza pola DAT --------------------------------
procedure TForm_select_dat_files.SetDatFieldsEnabled(Enabled: Boolean);
begin
  BitBtn1.Enabled := Enabled;
  BitBtn2.Enabled := Enabled;
  BitBtn3.Enabled := Enabled;
  Edit1.Enabled := Enabled;
  Edit2.Enabled := Enabled;
  Edit3.Enabled := Enabled;
end;

// --- UI: add AUTO radio + status label dynamically (no DFM change needed) ---
procedure TForm_select_dat_files.EnsureAutoUI;
// var
// R: TRadioButton;
// L: TLabel;
begin
  // if FindComponent('RadioButtonAuto') <> nil then
  // Exit;
  //
  // // Auto radio placed above existing language radios
  // R := TRadioButton.Create(Self);
  // R.Name := 'RadioButtonAuto';
  // R.Parent := GroupBox3;
  // R.Caption := 'Auto (from fallout2.cfg / DAT)';
  // R.Width := 180;
  // R.Left := 16;
  // R.Top := 24;
  /// /  if R.Top < 16 then
  /// /    R.Top := 16;
  // R.OnClick := AutoRadioClick;
  //
  // // Small status label under language group
  // L := TLabel.Create(Self);
  // L.Name := 'LabelAutoLang';
  // L.Parent := GroupBox3;
  // L.Caption := '';
  // L.Left := 16;
  // L.Top := 56;
  // L.AutoSize := True;
end;

// procedure TForm_select_dat_files.AutoRadioClick(Sender: TObject);
// begin
// UpdateAutoDetection;
// end;

procedure TForm_select_dat_files.RadioButtonAutoClick(Sender: TObject);
begin
  UpdateAutoDetection;
end;

procedure TForm_select_dat_files.UpdateAutoDetection;
var
  src, detected: string;
  isPolish: Boolean;
begin
  if RadioButtonAuto.Checked then
  begin
    detected := ResolveGameLanguage('AUTO', F2Folder, plik_master_dat, plik_patch000_dat, src);

    // Ustaw radio wizualnie odzwierciedlajacy wykryty jezyk
    if detected = '\german\' then
      RadioButton2.Checked := True
    else if detected = '\russian\' then
      RadioButton3.Checked := True
    else
      RadioButton1.Checked := True;

    // Automatyczne wykrywanie polskiej wersji jezykowej:
    // polska wersja uzywa folderu \english\ ale z plikami .msg w CP1250
    if detected = '\english\' then
    begin
      isPolish := Form_Main.DetectPolishEncoding(F2Folder);
      CheckBoxPolishEncoding.Checked := isPolish;
      polish_encoding := isPolish;
    end
    else
    begin
      // Dla german/russian polska wersja nie ma zastosowania
      CheckBoxPolishEncoding.Checked := False;
      polish_encoding := False;
    end;

    // Zapisz wykryty stan polish_encoding do INI
    SavePolishEncodingToIni(polish_encoding);

    Label3.Caption := 'Detected lang:   ' + detected + '    ' + '(source: ' + src + ')';
  end
  else
    Label3.Caption := '';

  RadioButtonAuto.Checked := False;
end;

function TForm_select_dat_files.GetSelectedLanguageForIni: string;
// var
// RAuto: TRadioButton;
begin
  // RAuto := TRadioButton(FindComponent('RadioButtonAuto'));
  // if (RAuto <> nil) and RAuto.Checked then
  // Exit('AUTO');

  if RadioButton2.Checked then
    Result := '\german\'
  else if RadioButton3.Checked then
    Result := '\russian\'
  else
    Result := '\english\';

  RadioButtonAuto.Checked := False;
end;

procedure TForm_select_dat_files.RadioButton1Click(Sender: TObject);
begin
  Label3.Caption := '';
  //RadioButtonTemp.Checked := True;
  RadioButtonAuto.Checked := False;
end;

procedure TForm_select_dat_files.RadioButton2Click(Sender: TObject);
begin
  Label3.Caption := '';
  //RadioButtonTemp.Checked := True;
  RadioButtonAuto.Checked := False;
end;

procedure TForm_select_dat_files.RadioButton3Click(Sender: TObject);
begin
  Label3.Caption := '';
  //RadioButtonTemp.Checked := True;
  RadioButtonAuto.Checked := False;
end;

procedure TForm_select_dat_files.SavePolishEncodingToIni(Value: Boolean);
// Zapisuje stan polish_encoding do f2wedit.ini
var
  ini: TMemIniFile;
begin
  if not FileExists(ExtractFilePath(Application.ExeName) + f2wedit_ini) then
    Exit;
  ini := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  try
    ini.WriteBool('Main', 'polish_encoding', Value);
    ini.UpdateFile;
  finally
    ini.Free;
  end;
end;

procedure TForm_select_dat_files.CheckBoxPolishEncodingClick(Sender: TObject);
begin
  polish_encoding := CheckBoxPolishEncoding.Checked;
  SavePolishEncodingToIni(polish_encoding);
end;

// --- [Game]\Data... ------------------------------------------------------
procedure TForm_select_dat_files.BitBtn4Click(Sender: TObject);
begin
  SelectDirectory('Select Fallout (1/2) MAIN directory:', '', F2Folder);
  Edit4.Text := F2Folder;
  CheckBox2.Caption := 'Select *.DAT files from game directory: [' + F2Folder + ']';

  if CheckBox2.Checked then
  begin
    plik_master_dat := F2Folder + '\master.dat';
    plik_critter_dat := F2Folder + '\critter.dat';
    Edit1.Text := plik_master_dat;
    Edit2.Text := plik_critter_dat;
    SetDatFieldsEnabled(False);
  end;

//  EnsureAutoUI;
  RadioButtonAuto.Checked := True;
  UpdateAutoDetection;

end;

// --- Przyciski wyboru pliku DAT ------------------------------------------
procedure TForm_select_dat_files.BitBtn1Click(Sender: TObject);
begin
  PromptForFileName(plik_master_dat, 'master.dat file (*.dat)|*.dat', '*.dat', 'Select MASTER.DAT file', '', False);
  Edit1.Text := plik_master_dat;
end;

procedure TForm_select_dat_files.BitBtn2Click(Sender: TObject);
begin
  PromptForFileName(plik_critter_dat, 'critter.dat file (*.dat)|*.dat', '*.dat', 'Select CRITTER.DAT file', '', False);
  Edit2.Text := plik_critter_dat;
end;

procedure TForm_select_dat_files.BitBtn3Click(Sender: TObject);
begin
  PromptForFileName(plik_patch000_dat, 'patch file (*.dat)|*.dat', '*.dat', 'Select any PATCH file', '', False);
  Edit3.Text := plik_patch000_dat;
end;

// --- CheckBox2: DAT z katalogu gry ---------------------------------------
procedure TForm_select_dat_files.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked then
  begin
    if Length(F2Folder) > 3 then
    begin
      plik_master_dat := F2Folder + '\master.dat';
      plik_critter_dat := F2Folder + '\critter.dat';
      plik_patch000_dat := '';
      Edit1.Text := plik_master_dat;
      Edit2.Text := plik_critter_dat;
      dat_files_in_game_dir := '1';
      SetDatFieldsEnabled(False);
      //EnsureAutoUI;
      RadioButtonAuto.Checked := True;
      UpdateAutoDetection;
    end
    else
      ShowMessage('First set the path to the directory with the game!');
  end
  else
  begin
    dat_files_in_game_dir := '0';
    SetDatFieldsEnabled(True);
    //EnsureAutoUI;
    RadioButtonAuto.Checked := True;
    UpdateAutoDetection;
  end;
end;

// --- OK ------------------------------------------------------------------
procedure TForm_select_dat_files.Button1Click(Sender: TObject);
begin
  // Język gry: ręcznie albo AUTO
  game_language := GetSelectedLanguageForIni;

  ReadOnlyAttr := IfThen(CheckBox1.Checked, '1', '0');

  if CheckBox2.Checked then
    dat_files_in_game_dir := '1'
  else
    dat_files_in_game_dir := '0';

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    program_INI.WriteString('Main', 'Fallout2_Directory', F2Folder);
    program_INI.WriteString('Main', 'master_dat', plik_master_dat);
    program_INI.WriteString('Main', 'critter_dat', plik_critter_dat);
    program_INI.WriteString('Main', 'patch000_dat', plik_patch000_dat);
    program_INI.WriteString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
    program_INI.WriteString('Main', 'dat_files_in_game_dir', dat_files_in_game_dir);
    program_INI.WriteString('Main', 'game_language', game_language);
  finally
    program_INI.Free;
  end;

  Close;
end;

// --- Cancel --------------------------------------------------------------
procedure TForm_select_dat_files.Button2Click(Sender: TObject);
begin
  Close;
end;

// --- FormCreate: wczytaj ustawienia z INI --------------------------------
procedure TForm_select_dat_files.FormCreate(Sender: TObject);
begin
  EnsureAutoUI;

  if not FileExists(ExtractFilePath(Application.ExeName) + f2wedit_ini) then
  begin
    // first run: default to AUTO
    TRadioButton(FindComponent('RadioButtonAuto')).Checked := True;
    UpdateAutoDetection;
    Exit;
  end;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  try
    F2Folder := program_INI.ReadString('Main', 'Fallout2_Directory', '');
    plik_master_dat := program_INI.ReadString('Main', 'master_dat', '');
    plik_critter_dat := program_INI.ReadString('Main', 'critter_dat', '');
    plik_patch000_dat := program_INI.ReadString('Main', 'patch000_dat', '');
    game_language := program_INI.ReadString('Main', 'game_language', '');
    polish_encoding := program_INI.ReadBool('Main', 'polish_encoding', False);
    ReadOnlyAttr := program_INI.ReadString('Main', 'ReadOnlyAttr', '1');
    dat_files_in_game_dir := program_INI.ReadString('Main', 'dat_files_in_game_dir', '0');
  finally
    program_INI.Free;
  end;

  Edit4.Text := F2Folder;
  Edit1.Text := plik_master_dat;
  Edit2.Text := plik_critter_dat;
  Edit3.Text := plik_patch000_dat;

  CheckBox2.Caption := 'Select *.DAT files from game directory: [' + F2Folder + ']';

  EnsureAutoUI;

  // Język gry → RadioButton (+ AUTO)
  if UpperCase(Trim(game_language)) = 'AUTO' then
  begin
    TRadioButton(FindComponent('RadioButtonAuto')).Checked := True;
  end
  else
  begin
    if game_language = '\german\' then
      RadioButton2.Checked := True
    else if game_language = '\russian\' then
      RadioButton3.Checked := True
    else
      RadioButton1.Checked := True; // domyślnie English
  end;

  UpdateAutoDetection;

  // Atrybut ReadOnly dla *.pro
  CheckBox1.Checked := (ReadOnlyAttr = '1');
  Form_Main.readonly1.Checked := CheckBox1.Checked;
  Form_Main.archive1.Checked := not CheckBox1.Checked;

  // DAT z katalogu gry
  CheckBox2.Checked := (dat_files_in_game_dir = '1');
  SetDatFieldsEnabled(dat_files_in_game_dir <> '1');

  // Polska wersja językowa
  CheckBoxPolishEncoding.Checked := polish_encoding;
end;

end.
