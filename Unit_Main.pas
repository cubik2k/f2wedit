unit Unit_Main;

interface

uses
  Windows, SysUtils, Forms, System.IOUtils,
  Buttons, FileCtrl, Menus, ComCtrls, StdCtrls, Controls,
  Classes, ExtCtrls, Dialogs, Graphics, IniFiles, ShellAPI, messages,
  ExtDlgs, URLMon, unlzss32;

// -----------------------------------------------------------------------------
// Language resolution (AUTO + fallout2.cfg + folder + DAT validation)
// -----------------------------------------------------------------------------
function NormalizeLangToFolder(const S: string): string;
function ReadLanguageFromFallout2CFG(const GameFolder: string): string;
function ResolveGameLanguage(const IniValue, GameFolder, MasterDat, PatchDat: string; out Source: string): string;

type
  TForm_Main = class(TForm)
    ListViewFiles: TListView;
    PageControl1: TPageControl;
    TabSheetArmor: TTabSheet;
    TabSheetContainer: TTabSheet;
    TabSheetDrug: TTabSheet;
    TabSheetWeapon: TTabSheet;
    TabSheetAmmo: TTabSheet;
    TabSheetMisc: TTabSheet;
    TabSheetKey: TTabSheet;
    MainMenu1: TMainMenu;
    Plik1: TMenuItem;
    Ustawienia1: TMenuItem;
    Help1: TMenuItem;
    Save1: TMenuItem;
    Exit1: TMenuItem;
    About1: TMenuItem;
    N2: TMenuItem;
    Armor1: TMenuItem;
    Weapon1: TMenuItem;
    Ammo1: TMenuItem;
    All1: TMenuItem;
    N3: TMenuItem;
    Ustawienia2: TMenuItem;
    Setup1: TMenuItem;
    Readme1: TMenuItem;
    Drugs1: TMenuItem;
    Misc1: TMenuItem;
    Keys1: TMenuItem;
    Container1: TMenuItem;
    New1: TMenuItem;
    New_Weapon: TMenuItem;
    New_Ammo: TMenuItem;
    New_Armor: TMenuItem;
    New_Drug: TMenuItem;
    Container3: TMenuItem;
    Key2: TMenuItem;
    Misc3: TMenuItem;
    Panel5: TPanel;
    StaticText38: TStaticText;
    StaticText40: TStaticText;
    StaticText39: TStaticText;
    Label1: TLabel;
    EditDRnormal: TEdit;
    EditDTnormal: TEdit;
    StaticText32: TStaticText;
    StaticText33: TStaticText;
    StaticText34: TStaticText;
    StaticText35: TStaticText;
    StaticText36: TStaticText;
    StaticText37: TStaticText;
    EditDTexplosion: TEdit;
    EditDTEMP: TEdit;
    EditDTelectrical: TEdit;
    EditDTplasma: TEdit;
    EditDTfire: TEdit;
    EditDTlaser: TEdit;
    EditDRlaser: TEdit;
    EditDRfire: TEdit;
    EditDRplasma: TEdit;
    EditDRelectrical: TEdit;
    EditDREMP: TEdit;
    EditDRexplosion: TEdit;
    Label8: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    Panel8: TPanel;
    StaticText25: TStaticText;
    ComboBoxAmmoType: TComboBox;
    StaticText26: TStaticText;
    Panel9: TPanel;
    ComboBoxATmode1: TComboBox;
    ComboBoxATmode2: TComboBox;
    ComboBoxDefaultAmmo: TComboBox;
    Label28: TLabel;
    Label29: TLabel;
    EditRangeMode1: TEdit;
    EditRangeMode2: TEdit;
    Label30: TLabel;
    EditAPmode1: TEdit;
    EditAPmode2: TEdit;
    Panel6: TPanel;
    StaticText22: TStaticText;
    ComboBoxDmgType: TComboBox;
    StaticText28: TStaticText;
    ComboBoxFiringFrame: TComboBox;
    Panel11: TPanel;
    StaticText27: TStaticText;
    ComboBoxHoldFrame: TComboBox;
    CheckBox_1Hand: TCheckBox;
    CheckBox_2Hand: TCheckBox;
    CheckBox_BigGun: TCheckBox;
    CheckBox_Energy: TCheckBox;
    Panel12: TPanel;
    EditMinDmg: TEdit;
    EditMaxDmg: TEdit;
    StaticText6: TStaticText;
    StaticText8: TStaticText;
    StaticText3: TStaticText;
    ComboBox_Perk: TComboBox;
    Label23: TLabel;
    Panel13: TPanel;
    StaticText9: TStaticText;
    EditMinStrenght: TEdit;
    archive1: TMenuItem;
    readonly1: TMenuItem;
    N5: TMenuItem;
    Editprotomsg1: TMenuItem;
    BitBtnSave: TBitBtn;
    Label32: TLabel;
    ComboBox_Scripts: TComboBox;
    Label9: TLabel;
    Edit_ItemID: TEdit;
    StaticTextWeight: TStaticText;
    EditWeight: TEdit;
    StaticTextPrice: TStaticText;
    EditPrice: TEdit;
    Label_material: TLabel;
    ComboBox_Material_Type: TComboBox;
    Edit_item_name: TEdit;
    Editor: TRichEdit;
    Label31: TLabel;
    Label26: TLabel;
    ComboBoxInventoryFrame: TComboBox;
    StaticText2: TStaticText;
    Image1: TImage;
    Image2: TImage;
    StaticText1: TStaticText;
    ComboBoxGroundFrame: TComboBox;
    StaticText31: TStaticText;
    EditArmorClass: TEdit;
    Label2: TLabel;
    Label27: TLabel;
    ComboBox_Armor_Perk: TComboBox;
    Panel1: TPanel;
    Label25: TLabel;
    Edit_max_size: TEdit;
    Panel2: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    ComboBox_Stat1: TComboBox;
    ComboBox_Stat2: TComboBox;
    ComboBox_Stat3: TComboBox;
    Edit_mid_begin: TEdit;
    Edit_long_begin: TEdit;
    Label10: TLabel;
    Label22: TLabel;
    Label11: TLabel;
    Label21: TLabel;
    Label12: TLabel;
    Label20: TLabel;
    Edit_st1_imm: TEdit;
    Edit_st2_imm: TEdit;
    Edit_st3_imm: TEdit;
    Edit_st1_mid: TEdit;
    Edit_st2_mid: TEdit;
    Edit_st3_mid: TEdit;
    Edit_st1_long: TEdit;
    Edit_st2_long: TEdit;
    Edit_st3_long: TEdit;
    Label24: TLabel;
    ComboBox_WD_effect: TComboBox;
    Label18: TLabel;
    Edit_addict_begin: TEdit;
    Label19: TLabel;
    Edit_addict_rate: TEdit;
    Panel3: TPanel;
    EditDmgmodA: TEdit;
    EditDmgmodB: TEdit;
    EditAmmoInMag: TEdit;
    ComboBoxCaliberType: TComboBox;
    EditACmod: TEdit;
    EditDRmod: TEdit;
    Panel4: TPanel;
    Panel7: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    Image3: TImage;
    Image4: TImage;
    ComboBox_FireSoundID: TComboBox;
    StaticText30: TStaticText;
    ComboBox_CriticalFail: TComboBox;
    StaticText24: TStaticText;
    Label43: TLabel;
    CheckBoxUse_Cont: TCheckBox;
    CheckBoxUseOn_Cont: TCheckBox;
    CheckBoxLook_Cont: TCheckBox;
    CheckBoxTalk_Cont: TCheckBox;
    CheckBoxPickup_Cont: TCheckBox;
    CheckBoxMagicHands_Cont: TCheckBox;
    CheckBoxCantPickup_Cont: TCheckBox;
    Label44: TLabel;
    Label42: TLabel;
    CheckBoxUse_Key: TCheckBox;
    CheckBoxUseOn_Key: TCheckBox;
    CheckBoxLook_Key: TCheckBox;
    CheckBoxTalk_Key: TCheckBox;
    CheckBoxPickup_Key: TCheckBox;
    Label41: TLabel;
    CheckBoxUse_Misc: TCheckBox;
    CheckBoxUseOn_Misc: TCheckBox;
    CheckBoxLook_Misc: TCheckBox;
    CheckBoxTalk_Misc: TCheckBox;
    CheckBoxPickup_Misc: TCheckBox;
    Label47: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    EditPowerPID_Misc: TEdit;
    EditPowerType_misc: TEdit;
    EditCharges_Misc: TEdit;
    StaticText29: TStaticText;
    EditAmmoCapacity: TEdit;
    StaticText23: TStaticText;
    EditBurstRound: TEdit;
    Label48: TLabel;
    Label50: TLabel;
    Unpack_dat_files: TMenuItem;
    BitBtn_EDIT: TBitBtn;
    N4: TMenuItem;
    Unpackfiles1: TMenuItem;
    Weapon2: TMenuItem;
    Ammo2: TMenuItem;
    Drug1: TMenuItem;
    Armor2: TMenuItem;
    Container2: TMenuItem;
    Key1: TMenuItem;
    Misc2: TMenuItem;
    N6: TMenuItem;
    Allfiles1: TMenuItem;
    Enable1: TMenuItem;
    Disable1: TMenuItem;
    Label51: TLabel;
    Edit_ItemSize: TEdit;
    Label49: TLabel;
    BitBtn1: TBitBtn;
    Edit_Search: TEdit;
    BitBtnCancel: TBitBtn;
    Checkforupdate1: TMenuItem;
    SavePictureDialog1: TSavePictureDialog;
    SavePictureDialog2: TSavePictureDialog;
    PopupMenu1: TPopupMenu;
    PopupMenu2: TPopupMenu;
    Saveasbmp1: TMenuItem;
    Cancel1: TMenuItem;
    N7: TMenuItem;
    Cancel2: TMenuItem;
    N8: TMenuItem;
    Saveasbmp2: TMenuItem;
    Homepage1: TMenuItem;
    N9: TMenuItem;
    Image5: TImage;
    Label52: TLabel;
    Image6: TImage;
    ools1: TMenuItem;
    Addnewinvenfrm1: TMenuItem;
    OpenDialog1: TOpenDialog;
    Properties1: TMenuItem;
    OpenDialog2: TOpenDialog;
    Properties2: TMenuItem;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    N1: TMenuItem;
    ExtractFRMfiles1: TMenuItem;
    N10: TMenuItem;
    Options1: TMenuItem;
    CheckBox_Use: TCheckBox;
    StaticText4: TStaticText;
    StaticText7: TStaticText;
    Label_AI_weapon_priority: TLabel;
    Label_AI_armor_priority: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure ListViewFilesSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtnSaveClick(Sender: TObject);
    procedure EditorKeyPress(Sender: TObject; var Key: Char);
    procedure Exit1Click(Sender: TObject);
    procedure ComboBoxChange(Sender: TObject);
    procedure Ammo1Click(Sender: TObject);
    procedure All1Click(Sender: TObject);
    procedure Weapon1Click(Sender: TObject);
    procedure Armor1Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
    procedure ComboBoxDefaultAmmoKeyPress(Sender: TObject; var Key: Char);
    procedure Drugs1Click(Sender: TObject);
    procedure Misc1Click(Sender: TObject);
    procedure Keys1Click(Sender: TObject);
    procedure Container1Click(Sender: TObject);
    procedure Edit_item_nameClick(Sender: TObject);
    procedure EditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ComboBoxInventoryFrameChange(Sender: TObject);
    procedure ComboBoxGroundFrameChange(Sender: TObject);
    procedure Readme1Click(Sender: TObject);
    procedure New_AmmoClick(Sender: TObject);
    procedure New_WeaponClick(Sender: TObject);
    procedure New_ArmorClick(Sender: TObject);
    procedure New_DrugClick(Sender: TObject);
    procedure Container3Click(Sender: TObject);
    procedure Key2Click(Sender: TObject);
    procedure Misc3Click(Sender: TObject);
    procedure CheckBox_1HandClick(Sender: TObject);
    procedure CheckBox_2HandClick(Sender: TObject);
    procedure CheckBox_BigGunClick(Sender: TObject);
    procedure archive1Click(Sender: TObject);
    procedure readonly1Click(Sender: TObject);
    procedure Editprotomsg1Click(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure ComboBox2Change(Sender: TObject);
    procedure ComboBox_CriticalFailChange(Sender: TObject);
    procedure BitBtn_EDITClick(Sender: TObject);
    procedure Armor2Click(Sender: TObject);
    procedure Allfiles1Click(Sender: TObject);
    procedure Weapon2Click(Sender: TObject);
    procedure Ammo2Click(Sender: TObject);
    procedure Drug1Click(Sender: TObject);
    procedure Misc2Click(Sender: TObject);
    procedure Container2Click(Sender: TObject);
    procedure Key1Click(Sender: TObject);
    procedure Disable1Click(Sender: TObject);
    procedure Enable1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Edit_SearchClick(Sender: TObject);
    procedure Edit_SearchKeyPress(Sender: TObject; var Key: Char);
    procedure ComboBox_CriticalFailDropDown(Sender: TObject);
    procedure ComboBox_FireSoundIDDropDown(Sender: TObject);
    procedure BitBtnCancelClick(Sender: TObject);
    procedure Checkforupdate1Click(Sender: TObject);
    procedure Saveasbmp1Click(Sender: TObject);
    procedure Saveasbmp2Click(Sender: TObject);
    procedure Homepage1Click(Sender: TObject);
    procedure Saveasbmp32bit1Click(Sender: TObject);
    procedure Saveimageasbmp32bit1Click(Sender: TObject);
    procedure Image1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Image2MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Addnewinvenfrm1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure Convertbmptofrm1Click(Sender: TObject);
    procedure PopupMenu2Popup(Sender: TObject);
    procedure ExtractFRMfiles1Click(Sender: TObject);
    procedure CheckBoxUse_ContMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Options1Click(Sender: TObject);
    procedure CheckBox_1HandMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CheckBox_2HandMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CheckBox_BigGunMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CheckBox_EnergyClick(Sender: TObject);
    procedure CheckBox_EnergyMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

  private
    { Private declarations }

    function RysujFRM(const NazwaPliku: String; Img: TImage; CenterInImg: Boolean; PivotX: Integer = 0; PivotY: Integer = 0): Boolean;
    procedure ShowFrmNotFound(Img: TImage);

    procedure All_components_Not_Visible;
    procedure All_components_Visible;

    procedure UpdateList_Items(rozmiar_pliku: Byte);
    procedure UpdateList_Items_and_unpack(rozmiar_pliku: Integer);
    procedure UpdateList_and_unpack_all;

    procedure Update_ile_plikow_pro;
    procedure Lista_ammo;

    procedure Show_Frm(NazwaPlikuObrazka_FRM: String; numer_okienka: Byte);

    procedure ListOfGroundFrame;
    procedure ListOfInventoryFrame;
    procedure ListOfArmorFrame;

    Procedure Ini2Msg(nazwa_ini, nazwa_msg: String);
    //function DetectPolishEncoding(const GameFolder: string): Boolean;
    function GetMsgEncoding: TEncoding;
    Procedure CheckF2weditIni;
    Function Sprawdzanie_plikow: Boolean; { nowsza wersja proc chekF2weditIni }

    Procedure ZapiszWartosc(NazwaPliku: String; pozycja: Integer; Ile_bajtow: Byte; EditText: String);

    Procedure New_Item(rozmiar_pliku: Byte; item_type: Byte);

    Procedure Czytaj_BasicAttributes(ActualFile: String);
    Procedure Czytaj_Ammo(ActualFile: String);
    Procedure Czytaj_Armor(ActualFile: String);
    Procedure Czytaj_Weapon(ActualFile: String);
    Procedure Czytaj_Container(ActualFile: String); { container attributes }
    Procedure Czytaj_Drug(ActualFile: String); { drug attributes }
    Procedure Czytaj_Misc(ActualFile: String); { misc attributes }
    Procedure Czytaj_Key(ActualFile: String); { key attributes }

    Procedure Zapisz_BasicAttributes(ActualFile: String);
    Procedure Zapisz_Ammo(ActualFile: String);
    Procedure Zapisz_Armor(ActualFile: String);
    Procedure Zapisz_Weapon(ActualFile: String);
    Procedure Zapisz_Container(ActualFile: String); { container attributes }
    Procedure Zapisz_Drug(ActualFile: String); { drug attributes }
    Procedure Zapisz_Misc(ActualFile: String); { misc attributes }
    Procedure Zapisz_Key(ActualFile: String); { key attributes }

    Procedure Zapisz(ActualFile: string); { Ogólna procedura zapisu danych }

    Procedure Wypakowuj_plik_critter(MainPath, path, nazwa_pliku: String);

    Procedure Wypakowuj_plik_wg_rozmiaru(MainPath, path, nazwa_pliku: String { ;rozmiar:Longint } ); { wypakowuje wskazany plik z plikow *.dat }

    Procedure UstawAtrybut(s: string);

    function GetExeVersion(sFileName: string): string;

    procedure Addnewinvenfrm(nazwa_pliku_inven_frm: String);

  public
    { Public declarations }
    Function CzytajWartosc(NazwaPliku: String; pozycja: Integer; Ile_bajtow: Byte): Integer;
    Procedure Wypakowuj_plik(MainPath, path, nazwa_pliku: String); { wypakowuje wskazany plik z plikow *.dat }

    procedure ShowSelected(Item: TListItem);
    procedure UpdateList;
    Procedure Msg2Ini(nazwa_msg, nazwa_ini: String);
    function FindTextLV(ListView: TListView; Text: string; SelectItem: Integer): Boolean;

    // FO1 unpacker
    function ReadReverseDD(var f: file): longint;
    function ReadString(var f: file): string;
    function TrailZeros(d: longint): string;
    procedure Unpack(len: Integer);
    procedure MyCreateDir(s: string);
    procedure CopyPlik(var ffrom: file; sto: string; l, att: longint);
    Procedure WypakujFO1(dat_file: String; sciezka_plik: String);

    // ustawianie atrybutu plików bez zmiany daty modyfikacji
    procedure UstawAtrybutPliku(nazwa_pliku: String; atrybut: Integer);

    function DetectPolishEncoding(const GameFolder: string): Boolean;

  end;

const
  Items_pro_LstFileName = 'items.lst';
  Item_LstFileName = 'items.lst';
  Inven_LstFileName = 'inven.lst';
  // added 04-05-2008
  Critters_LstFileName = 'critters.lst';

  pro_misc_msg = 'pro_misc.msg';
  pro_misc_ini = 'pro_misc.ini';

  stat_msg = 'stat.msg'; // added 6-05-2008
  stat_ini = 'stat.ini';

  perk_msg = 'perk.msg';
  perk_ini = 'perk.ini';

  pro_item_msg = 'pro_item.msg';
  pro_item_ini = 'pro_item.ini';

  proto_msg = 'proto.msg';
  proto_ini = 'proto.ini';

  f2wedit_ini = 'f2wedit.ini';
  TemporaryEditorFile = 'editor.txt';

  sciezka_do_plikow_pro_items = '\data\proto\items\';
  sciezka_do_plikow_art_items_lst = '\data\art\items\';
  sciezka_do_plikow_art_inven_lst = '\data\art\inven\';
  // added 04-05-2008
  sciezka_do_plikow_art_critters_lst = '\data\art\critters\';

  kolor1: array [0 .. 229] of Byte = ( { 255 } 65, 236, 220, 204, 188, 176, 160, 144, 128, 116, 100, 84, 72, 56, 40, 32, 252, 236, 220, 208, 192, 176, 164, 148, 132, 120, 104, 88, 76, 60, 44, 32, 236,
    216, 196, 176, 160, 144, 128, 112, 96, 84, 68, 56, 44, 36, 24, 16, 252, 196, 104, 76, 56, 40, 36, 28, 252, 252, 228, 204, 184, 164, 144, 124, 108, 88, 72, 52, 32, 216, 180, 152, 120, 92, 64, 40,
    112, 84, 56, 104, 112, 112, 96, 76, 56, 156, 120, 88, 64, 56, 48, 40, 32, 28, 20, 16, 24, 16, 8, 4, 4, 140, 120, 100, 80, 64, 48, 44, 40, 32, 28, 24, 156, 56, 80, 88, 56, 188, 172, 160, 148, 136,
    124, 112, 100, 88, 252, 252, 252, 252, 252, 252, 252, 252, 224, 196, 168, 144, 116, 88, 64, 252, 252, 252, 252, 252, 252, 252, 252, 220, 192, 164, 132, 104, 76, 48, 248, 216, 200, 188, 172, 156,
    140, 124, 112, 96, 80, 64, 52, 252, 232, 212, 196, 176, 160, 144, 132, 120, 108, 92, 72, 60, 252, 248, 244, 240, 240, 240, 216, 192, 168, 144, 120, 96, 72, 56, 100, 20, 0, 80, 0, 140, 28, 104, 48,
    140, 72, 12, 60, 108, 120, 136, 148, 88, 96, 60, 56, 52, 48, 40, 252, 240, 208, 152, 104, 80, 52, 24, 0, 0);
  kolor2: array [0 .. 229] of Byte = ( { 255 } 110, 236, 220, 204, 188, 176, 160, 144, 128, 116, 100, 84, 72, 56, 40, 32, 236, 216, 196, 176, 160, 144, 128, 112, 96, 84, 68, 56, 44, 36, 24, 16, 236,
    216, 196, 176, 160, 144, 128, 112, 96, 84, 68, 56, 44, 36, 24, 16, 176, 96, 36, 20, 12, 16, 4, 12, 252, 252, 216, 184, 156, 136, 120, 104, 88, 72, 56, 40, 24, 252, 216, 184, 152, 120, 88, 56, 96,
    72, 48, 120, 120, 104, 96, 68, 48, 172, 148, 124, 104, 88, 76, 68, 60, 48, 40, 32, 48, 36, 28, 20, 12, 156, 148, 136, 124, 108, 88, 76, 68, 56, 48, 40, 164, 72, 88, 104, 64, 188, 164, 144, 124,
    104, 88, 72, 60, 48, 204, 176, 152, 124, 100, 72, 48, 0, 0, 0, 0, 0, 0, 0, 0, 224, 196, 184, 172, 156, 148, 136, 124, 108, 96, 80, 68, 52, 36, 24, 212, 176, 160, 144, 128, 116, 100, 88, 76, 64,
    52, 40, 32, 228, 200, 172, 144, 116, 92, 76, 60, 44, 32, 20, 12, 4, 232, 212, 192, 176, 160, 148, 128, 112, 96, 80, 64, 48, 36, 24, 228, 152, 164, 80, 108, 140, 28, 80, 40, 112, 56, 12, 60, 116,
    132, 148, 164, 104, 112, 248, 212, 180, 148, 116, 252, 236, 184, 124, 88, 64, 40, 16, 0, 0);
  kolor3: array [0 .. 229] of Byte = ( { 255 } 155, 236, 220, 204, 188, 176, 160, 144, 128, 116, 100, 84, 72, 56, 40, 32, 236, 216, 196, 176, 160, 144, 128, 112, 96, 84, 68, 56, 44, 36, 24, 16, 252,
    236, 220, 208, 192, 176, 164, 148, 132, 120, 104, 88, 76, 60, 44, 32, 240, 168, 96, 72, 52, 36, 36, 24, 200, 124, 12, 28, 40, 48, 36, 24, 16, 8, 4, 0, 0, 156, 132, 112, 92, 72, 52, 32, 80, 52, 32,
    80, 32, 40, 36, 36, 32, 156, 120, 88, 64, 88, 72, 60, 44, 36, 24, 16, 24, 12, 4, 0, 0, 156, 152, 148, 144, 140, 140, 124, 108, 92, 76, 64, 164, 104, 88, 132, 80, 188, 152, 124, 96, 76, 52, 36, 20,
    8, 204, 176, 152, 124, 100, 72, 48, 0, 0, 0, 0, 0, 0, 0, 0, 200, 148, 120, 96, 72, 44, 20, 0, 0, 0, 0, 0, 0, 0, 0, 164, 120, 100, 84, 68, 52, 40, 28, 20, 8, 4, 0, 0, 184, 152, 124, 100, 76, 56,
    44, 32, 24, 16, 8, 4, 0, 220, 188, 160, 132, 108, 92, 84, 72, 64, 56, 48, 36, 28, 20, 100, 20, 0, 72, 0, 132, 28, 56, 32, 96, 40, 12, 60, 108, 120, 136, 148, 96, 104, 0, 8, 16, 20, 24, 252, 208,
    136, 80, 60, 36, 28, 12, 0, 0);

  bufSize = $10000;

var
  changed_Background: Boolean; // dodane 07-04-2009 zeby zmieniac kolor image5 naprzemiennie

  Form_Main: TForm_Main;
  F2Folder: String; { folder gdzie zainstalowany jest fallout2 }
  ActualFolder: String;
  ActualFile: String;

  plik_master_dat, plik_critter_dat, plik_patch000_dat: String;
  game_language: String;
  polish_encoding: Boolean; // True = pliki .msg w CP1250 (polska wersja jezykowa w folderze \english\)
  sciezka_do_pro_item_msg: String;
  plik: file of Byte;

  w1, w2, w3, w4: Byte;
  wsp1, wsp2: Byte;
  { basic item attributes }
  item_id: Integer;
  item_id_Long: Integer;
  item_type: Integer;
  item_weight: Integer;
  item_price: Integer;

  ActualIndex: Integer;
  Ile_plikow_pro: Integer; { oblicza ile plikow pro znalazl }
  Ile_plikow_pro_armor: Integer;
  Ile_plikow_pro_weapon: Integer;
  Ile_plikow_pro_ammo: Integer;

  ReadOnlyAttr: String = '1';
  New_item_test: Boolean = False;

  ile_ammo: Integer;

  plik_frm: file of Byte;
  numer_koloru: Byte;
  rozmiar_pliku: longint;
  // first_data_offset:LongInt;
  SizeX, SizeY: Integer;
  first_frame_offset: longint;
  NazwaPlikuObrazka_FRM: String;

  FLAG_dec: Integer;
  FLAG_hex_string: String[8];
  Default: Integer;

  pro_misc_msg_INI: TMemIniFile;
  pro_item_msg_INI: TMemIniFile;
  proto_msg_INI: TMemIniFile;
  perk_msg_INI: TMemIniFile;
  stat_msg_INI: TMemIniFile; // added 6-05-2008

  program_INI: TMemIniFile;

  // added 22-10-2006
  use_master_dat: Boolean;
  Selected_Item: TListItem;
  // added 28-10-2006
  ViewFile_Button_klikniety: Boolean;
  // added 13-05-2008
  jezyk_gry: String;

  // added 09-06-2008
  Wypakowuj_plik_boolean: Boolean;

  // added 08-04-2009
  nazwa_pliku_inven_frm_dla_form1: String;
  nazwa_pliku_bmp: string;

  Rct: TRect; // wstawione na nowo 14-11-2009 dla zmiany wypelnienia backgorund obrazkow itemow

  FO1_active: Boolean;
  op: Integer;
  f, f1: file;
  DirCnt, i, j: Integer;
  dirs: array [1 .. 100] of string;
  FileCnt: Integer;
  buffer: pointer;

  LightRadius: Integer; // offset: 0x000C; rozmiar: 4 byte; zakres wartosci: 0..8 light hexes
  LightIntensity: Integer; // offset: 0x0010; rozmiar: 4 byte; zakres wartosci: 0..65536 (0x0000FFFF). According to Fallout 2 mapper, this value is interpreted as 0..100%.

  // TransNone, TransWall, TransGlass, TransSteam and TransEnergy flags are mutually exclusive. (te FLAGi wzajemnie sie wykluczaja)
  FLAGS: Integer; // offset: 0x0014; rozmiar: 4 byte;
  { wartosci i znaczenie:
    0x00000008 - Flat
    0x00000010 - NoBlock (doesn't block the tile)
    0x00000800 - MultiHex
    0x00001000 - No Highlight (doesn't highlight the border; used for containers)
    0x00004000 - TransRed
    0x00008000 - TransNone (opaque)
    0x00010000 - TransWall
    0x00020000 - TransGlass
    0x00040000 - TransSteam
    0x00080000 - TransEnergy
    0x20000000 - LightThru
    0x80000000 - ShootThru
  }

  FlagsExt: Integer; // offset: 0x0018, rozmiar: 3 byte

implementation

uses Unit_About, Unit_msg_edit, Unpack, show_new_inv_frm,
  Unit_select_dat_files;

{$R *.dfm}

// -----------------------------------------------------------------------------
// Language resolution helpers
// -----------------------------------------------------------------------------

function NormalizeLangToFolder(const S: string): string;
var
  v: string;
begin
  v := Trim(LowerCase(S));
  v := StringReplace(v, '/', '\', [rfReplaceAll]);

  // allow both: "english" and "\english\"
  while (Length(v) > 0) and (v[1] = '\') do
    Delete(v, 1, 1);
  while (Length(v) > 0) and (v[Length(v)] = '\') do
    Delete(v, Length(v), 1);

  if v = 'english' then
    Exit('\english\');
  if v = 'german' then
    Exit('\german\');
  if v = 'russian' then
    Exit('\russian\');

  Result := '';
end;

function ReadLanguageFromFallout2CFG(const GameFolder: string): string;
var
  Ini: TIniFile;
  CfgPath, v: string;
begin
  Result := '';
  CfgPath := IncludeTrailingPathDelimiter(GameFolder) + 'fallout2.cfg';
  if not FileExists(CfgPath) then
    Exit;

  Ini := TIniFile.Create(CfgPath);
  try
    v := Ini.ReadString('system', 'language', '');
    Result := NormalizeLangToFolder(v);
  finally
    Ini.Free;
  end;
end;

function ResolveGameLanguage(const IniValue, GameFolder, MasterDat, PatchDat: string; out Source: string): string;
const
  Langs: array [0 .. 2] of string = ('\english\', '\german\', '\russian\');
var
  iniV: string;
  i, foundCount: Integer;
  cfgLang, chosen, onlyLang: string;

  function IsKnownFolderLang(const L: string): Boolean;
  begin
    Result := (L = '\english\') or (L = '\german\') or (L = '\russian\');
  end;

  function FolderHasLang(const L: string): Boolean;
  begin
    Result := FileExists(IncludeTrailingPathDelimiter(GameFolder) + 'data\text' + L + 'game\proto.msg') or
              FileExists(IncludeTrailingPathDelimiter(GameFolder) + 'data\text' + L + 'game\stat.msg');
  end;

  function DatHasLang(const DatFile, L: string): Boolean;
  begin
    Result := False;
    if (DatFile = '') or (not FileExists(DatFile)) then
      Exit;

    if znajdz_plik(DatFile, 'text' + L + 'game\proto.msg') <> 0 then
      Exit(True);
    if znajdz_plik(DatFile, 'text' + L + 'game\stat.msg') <> 0 then
      Exit(True);
  end;

  function IsLangAvailable(const L: string): Boolean;
  begin
    Result := FolderHasLang(L) or DatHasLang(PatchDat, L) or DatHasLang(MasterDat, L);
  end;

  function FindFirstAvailableLang: string;
  var i:Byte;
  begin
    Result := '';
    for i := Low(Langs) to High(Langs) do
      if IsLangAvailable(Langs[i]) then
        Exit(Langs[i]);
  end;

begin
  Source := '';
  iniV := Trim(IniValue);

  // 1) Manual override from our INI
  if (iniV <> '') and (UpperCase(iniV) <> 'AUTO') then
  begin
    chosen := NormalizeLangToFolder(iniV);
    if (chosen = '') and IsKnownFolderLang(iniV) then
      chosen := iniV;

    if IsKnownFolderLang(chosen) then
    begin
      Result := chosen;
      Source := 'ini';
      if not IsLangAvailable(Result) then
      begin
        // invalid selection -> fall back
        Result := FindFirstAvailableLang;
        if Result = '' then
          Result := '\english\';
        Source := Source + '->fallback';
      end;
      Exit;
    end;
  end;

  // 2) AUTO: fallout2.cfg (active language)
  cfgLang := ReadLanguageFromFallout2CFG(GameFolder);
  if IsKnownFolderLang(cfgLang) then
  begin
    Result := cfgLang;
    Source := 'cfg';
    if not IsLangAvailable(Result) then
    begin
      Result := FindFirstAvailableLang;
      if Result = '' then
        Result := '\english\';
      Source := Source + '->fallback';
    end;
    Exit;
  end;

  // 3) AUTO: if only one unpacked language exists, use it
  foundCount := 0;
  onlyLang := '';
  for i := Low(Langs) to High(Langs) do
    if FolderHasLang(Langs[i]) then
    begin
      Inc(foundCount);
      onlyLang := Langs[i];
    end;

  if foundCount = 1 then
  begin
    Result := onlyLang;
    Source := 'unpacked';
    Exit;
  end;

  // 4) AUTO: default + availability fallback
  Result := '\english\';
  Source := 'default';
  if not IsLangAvailable(Result) then
  begin
    chosen := FindFirstAvailableLang;
    if chosen <> '' then
    begin
      Result := chosen;
      Source := Source + '->fallback';
    end;
  end;
end;

procedure TForm_Main.Convertbmptofrm1Click(Sender: TObject);
var
  fileSource { , fileDest } : string;
begin
  if OpenDialog2.Execute then
  begin
    fileSource := ExtractFileName(OpenDialog2.FileName);

    // ShellExecute(Handle, 'open', PChar('command.com'), PChar('/c copy file1.txt file2.txt'), nil, SW_SHOW);

    ShellExecute(Handle, 'open', PChar('bmp2frm.bat'), PChar(fileSource), nil, SW_SHOW);

    // WinExec('bmp2frm.bat', SW_SHOW);
    // shellExecute(alchemy %1 bmp2frm.tmp -w -o -f fallout.pal -d0 -8
    // bmp2frm_core %1
  end;
end;

procedure TForm_Main.Addnewinvenfrm1Click(Sender: TObject);
var
  fileSource, fileDest: string;
begin
  if OpenDialog1.Execute then
  begin
    if not FileExists(F2Folder + sciezka_do_plikow_art_inven_lst + ExtractFileName(OpenDialog1.FileName)) then
    begin
      fileSource := OpenDialog1.FileName;
      fileDest := F2Folder + sciezka_do_plikow_art_inven_lst + ExtractFileName(OpenDialog1.FileName);
      CopyFile(PChar(fileSource), PChar(fileDest), False);
      Addnewinvenfrm(ExtractFileName(OpenDialog1.FileName));
    end
    else
    begin
      if MessageDlg('Copying frm file to Fallout directory' + #10#13 + 'File ' + ExtractFileName(OpenDialog1.FileName) + ' exists in destination directory. Overwrite?', mtCustom, mbOKCancel, 0) = mrOK
      then
      begin
        fileSource := OpenDialog1.FileName;
        fileDest := F2Folder + sciezka_do_plikow_art_inven_lst + ExtractFileName(OpenDialog1.FileName);
        CopyFile(PChar(fileSource), PChar(fileDest), False);
        Addnewinvenfrm(ExtractFileName(OpenDialog1.FileName));
      end;
    end;
  end;
end;

procedure TForm_Main.Addnewinvenfrm(nazwa_pliku_inven_frm: String);
var
  plikT: Textfile;
  plikT_: Textfile;
  linia: string;
  czy_istnieje_linia: Boolean;
begin
  if FileExists(F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName) then
  begin
    UstawAtrybutPliku(F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName, $00000020); { ustawia atrybut archive dla pliku art/inven/inven.lst }
    AssignFile(plikT, F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName);
    Reset(plikT);
    AssignFile(plikT_, F2Folder + sciezka_do_plikow_art_inven_lst + 'items.$$$');
    Rewrite(plikT_);

    czy_istnieje_linia := False;

    While not Eof(plikT) do
    begin
      Readln(plikT, linia);
      Writeln(plikT_, linia);
      If linia = nazwa_pliku_inven_frm then
        czy_istnieje_linia := True;
    end;
    CloseFile(plikT);
    Flush(plikT_);
    CloseFile(plikT_);

    DeleteFile(F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName);
    RenameFile(F2Folder + sciezka_do_plikow_art_inven_lst + 'items.$$$', F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName);

    if czy_istnieje_linia = True then
    begin
      ShowMessage('Line "' + nazwa_pliku_inven_frm + '" just exists in "inven.lst" file. Could not be added again!' + #10#13 + 'Change the name of your new frm file.');
    end
    else
    begin
      AssignFile(plikT, F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName);
      Append(plikT);
      Writeln(plikT, nazwa_pliku_inven_frm);
      Flush(plikT);
      CloseFile(plikT);

      nazwa_pliku_inven_frm_dla_form1 := F2Folder + sciezka_do_plikow_art_inven_lst + nazwa_pliku_inven_frm;

      ListOfInventoryFrame;

      If not Assigned(Form1_frm_viewer) then
      begin
        Form1_frm_viewer := TForm1_frm_viewer.Create(nil); // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
        Form1_frm_viewer.ShowModal;
      end
      else
      begin
        Form1_frm_viewer.Close;
        Form1_frm_viewer.Destroy;
        Form1_frm_viewer := TForm1_frm_viewer.Create(nil); // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
        Form1_frm_viewer.ShowModal;
      end;

      czy_istnieje_linia := False; // tak na wszelki wypadek, gdyby jeszcze raz prbował to zeby miec pewnosc ze jest ok
    end;

    ShowSelected(Selected_Item);
  end;
end;

Procedure TForm_Main.New_Item(rozmiar_pliku: Byte; item_type: Byte);
var
  nazwa_pliku_pro: String[12];
  nazwa_tymcz: String[8];
  nazwa_pliku: String;
  bajt: Byte;
  iter: Byte;
  numer: Integer;

  plikT_: Textfile;
  plikT: Textfile;

begin
  // plik *.lst musi byc przepisany od nowa po to aby na koncu pliku po ostatniej pozycji wpisanej był znka konca wiersza i czyli jakby taki writeln, bo inaczej wpisanie nowego elemntu do pliku mogloby zorbic takie cos jak po Write
  if FileExists(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName) then
  begin
    UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku proto/../items.lst }

    AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
    Reset(plikT);
    AssignFile(plikT_, F2Folder + sciezka_do_plikow_pro_items + 'items.$$$');
    Rewrite(plikT_);

    While not Eof(plikT) do
    begin
      Readln(plikT, nazwa_pliku_pro);
      Writeln(plikT_, nazwa_pliku_pro);
    end;
    CloseFile(plikT);
    Flush(plikT_);
    CloseFile(plikT_);

    DeleteFile(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
    RenameFile(F2Folder + sciezka_do_plikow_pro_items + 'items.$$$', F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);

    nazwa_tymcz := nazwa_pliku_pro;
    numer := StrToInt(nazwa_tymcz);
    if (numer >= 1) and (numer < 10) then
      nazwa_pliku_pro := '0000000' + IntToStr(numer + 1) + '.pro';

    if (numer > 9) and (numer < 100) then
      nazwa_pliku_pro := '000000' + IntToStr(numer + 1) + '.pro';

    if (numer > 99) and (numer < 1000) then
      nazwa_pliku_pro := '00000' + IntToStr(numer + 1) + '.pro';

    if (numer > 999) and (numer < 10000) then
      nazwa_pliku_pro := '0000' + IntToStr(numer + 1) + '.pro';

    AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
    Append(plikT);
    Writeln(plikT, nazwa_pliku_pro);
    Flush(plikT);
    CloseFile(plikT);
  end;

  nazwa_pliku := F2Folder + sciezka_do_plikow_pro_items + nazwa_pliku_pro;
  If FileExists(nazwa_pliku) then
    UstawAtrybutPliku(nazwa_pliku, $00000020); { ustawia atrybut archive dla pliku pro, ktory bedzie nadpisany jesli nie ma go w /proto/../items.lst }
  bajt := 0;
  AssignFile(plik, nazwa_pliku);
  Rewrite(plik);
  For iter := 0 to rozmiar_pliku - 1 do
    Write(plik, bajt);
  CloseFile(plik);

  ZapiszWartosc(nazwa_pliku, $2, 2, IntToStr(numer + 1));
  ZapiszWartosc(nazwa_pliku, $4, 4, IntToStr(100 * (numer + 1)));

  if item_type = 4 { ammo } then // 01-06-2005 - sprawdzone i dobrze działa
  begin
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(4)); { ammo=4 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }
    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(7));
    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));
    ZapiszWartosc(nazwa_pliku, 64, 1, IntToStr(20)); { ilosc amunicji w magazynku - domyslnie 20 }
    ZapiszWartosc(nazwa_pliku, 76, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 80, 1, IntToStr(1));
  end;

  if item_type = 3 { weapon } then // 01-06-2005 - sprawdzone i dobrze działa
  begin
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(160)); // 1hand
    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(3)); { weapon=3 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }
    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 53, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 54, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 55, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));

    ZapiszWartosc(nazwa_pliku, 81, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 82, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 83, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 84, 1, IntToStr(255));

    ZapiszWartosc(nazwa_pliku, 101, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 102, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 103, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 104, 1, IntToStr(255));

    ZapiszWartosc(nazwa_pliku, 113, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 114, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 115, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 116, 1, IntToStr(255));

    ZapiszWartosc(nazwa_pliku, $79, 1, IntToStr(0));

  end;

  if item_type = 2 { drug } then
  begin // 01-06-2005 - sprawdzone i dobrze działa
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(176));
    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(2)); { drug=2 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }
    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 53, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 54, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 55, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));

    ZapiszWartosc(nazwa_pliku, 61, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 62, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 63, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 64, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 65, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 66, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 67, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 68, 1, IntToStr(255));
  end;

  if item_type = 0 { armor } then // 01-06-2005 - sprawdzone i dobrze działa
  begin
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(0)); { armor=0 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }
    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 53, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 54, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 55, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));

    ZapiszWartosc(nazwa_pliku, 117, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 118, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 119, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 120, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 121, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 122, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 123, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 124, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 125, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 126, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 127, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 128, 1, IntToStr(255));
  end;

  if item_type = 1 { container } then // 30-05-2005 - sprawdzone i dobrze działa
  begin
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(40));

    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(1)); { container=1 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }
    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 53, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 54, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 55, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));

    ZapiszWartosc(nazwa_pliku, 60, 1, IntToStr(250));
  end;

  if item_type = 6 { key } then // 30-05-2005 - sprawdzone i dobrze działa
  begin
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(176));
    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(6)); { key=6 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }
    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(7));
    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));

    ZapiszWartosc(nazwa_pliku, 57, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 58, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 59, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 60, 1, IntToStr(255));
  end;

  if item_type = 5 { misc } then // 30-05-2005 - sprawdzone i dobrze działa
  begin
    ZapiszWartosc(nazwa_pliku, 20, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 23, 1, IntToStr(8));
    ZapiszWartosc(nazwa_pliku, 26, 1, IntToStr(160));
    ZapiszWartosc(nazwa_pliku, 28, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 29, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 30, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 31, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 35, 1, IntToStr(5)); { misc=5 }
    ZapiszWartosc(nazwa_pliku, 39, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 43, 1, IntToStr(1));
    ZapiszWartosc(nazwa_pliku, 47, 1, IntToStr(1)); { waga - mapper nadaje tu wartosc 10 }

    ZapiszWartosc(nazwa_pliku, 52, 1, IntToStr(255)); // zmiana z 7 na 255, 28-01-2006
    ZapiszWartosc(nazwa_pliku, 53, 1, IntToStr(255)); // dodane 28-01-2006
    ZapiszWartosc(nazwa_pliku, 54, 1, IntToStr(255)); // dodane 28-01-2006
    ZapiszWartosc(nazwa_pliku, 55, 1, IntToStr(255)); // dodane 28-01-2006

    ZapiszWartosc(nazwa_pliku, 56, 1, IntToStr(48));

    ZapiszWartosc(nazwa_pliku, 57, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 58, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 59, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 60, 1, IntToStr(255));

    // dodane 28-01-2006
    ZapiszWartosc(nazwa_pliku, 64, 1, IntToStr(20));
    ZapiszWartosc(nazwa_pliku, 65, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 66, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 67, 1, IntToStr(255));
    ZapiszWartosc(nazwa_pliku, 68, 1, IntToStr(255));
  end;

end;

{ Funkcja przeszukuje dwie kolumny ListView (Caption i SubItems[0])
  Jeśli natrafi na podobną do Textu frazę to zaznacza wpis w ListView.

  Funkcja szuka dalej po kliknięciu przycisku od ostatniego miejsca, w którym
  znaleziono podobną do Textu frazę.

  Created by Opi (17.11.2006) }
function TForm_Main.FindTextLV(ListView: TListView; Text: string; SelectItem: Integer): Boolean;
var
  X, Y: Integer;
  tmp: string;
begin
  { Sprawdź czy Text ma więcej niż 2 znaki, inaczej przekaż Wynik jako pusty
    i zakończ dzaiałanie całej funkcji }
  if (Text = '') or (Length(Text) < 2) then
  begin
    Result := False;
    Exit;
  end;

  { Odznacz wszystkie wpisy w ListView, inaczej przekazany parametr nie spełni warunku }
  ListView.Selected := ListView.Items[-1];

  { Przekazany parametr jest teraz potrzebny do miejsca skąd rozpocznie się
    iteracja, czyli od szukania Textu w ListView od kolejnego wpisu, dzięki czemu
    znalezione zostaną także inne pasujące do siebie Texty z innych komórek }
  Y := SelectItem;
  Result := False; // ListView.FindCaption( 0, AnsiLowerCase(Text), False, True, False);

  for X := Y to ListView.Items.Count - 1 do
  begin
    { Pobranie do zmiennej nazwy szukanego ciągu }
    tmp := AnsiLowerCase(ListView.Items[X].Caption);

    { Przetworzenie stringa tak, aby sprawdzić, czy szukana fraza jest
      identyczna jak nazwa Itema w ListView, tzn.:
      Obcięcie Wpisu w ListView o długość szukanego Textu }
    Delete(tmp, Length(Text) + 1, Length(Text) + 200);

    { Jeśli Text jest zgodny z wpisem z ListView, to zaznacz ten wpis w ListView
      i zakończ działanie funkcji z wynikiem = nr komórki w której znaleziono frazę }
    if tmp = AnsiLowerCase(Text) then
    begin
      ListView.SetFocus;

      { Zaznacz i przewiń na znalezioną pozycje }
      ListView.Selected := ListView.Items[X];
      ListView.Scroll(0, (ListView.Items[X].Top) - 100);

      Result := True;
      Break;
    end
    else
    begin
      { Pobranie do zmiennej nazwy szukanego ciągu ponownie, bo tmp został pocięty }
      tmp := AnsiLowerCase(ListView.Items.Item[X].SubItems[0]);

      { Przetworzenie stringa tak, aby sprawdzić, czy szukana fraza jest
        identyczna jak nazwa PodItema w ListView, tzn.:
        Obcięcie Wpisu w ListView o długość szukanego Textu }
      Delete(tmp, Length(Text) + 1, Length(Text) + 200);

      { Jeśli Text jest zgodny z wpisem z PodItema w ListView, to zaznacz ten wpis
        w ListView i zakończ działanie funkcji z wynikiem = nr komórki w której znaleziono frazę }
      if tmp = AnsiLowerCase(Text) then
      begin
        ListView.SetFocus;

        { Zaznacz i przewiń na znalezioną pozycje }
        ListView.Selected := ListView.Items[X];
        ListView.Scroll(0, (ListView.Items[X].Top) - 100);

        Result := True;
        Break;
      end
      else
        { Jeśli nadal nie jest to identyczny Text co we wpisie w ListView to przeszukuj
          pojedynczo literka za literką Items w ListView }
        if Pos(AnsiLowerCase(Text), AnsiLowerCase(ListView.Items[X].Caption)) > 0 then
        begin
          ListView.SetFocus;

          { Zaznacz wybrana pozycje i przewin na wybrana pozycje }
          ListView.Selected := ListView.Items[X];
          ListView.Scroll(0, (ListView.Items[X].Top) - 100);

          Result := True;
          Break;
        end
        else
          { Jeśli nadal nie jest to identyczny Text co Items w ListView to przeszukuj
            pojedynczo literka za literką PodItems w ListView }
          if Pos(AnsiLowerCase(Text), AnsiLowerCase(ListView.Items.Item[X].SubItems[0])) > 0 then
          begin
            ListView.SetFocus;

            { Zaznacz wybrana pozycje i przewin na wybrana pozycje }
            ListView.Selected := ListView.Items[X];
            ListView.Scroll(0, (ListView.Items[X].Top) - 100);

            Result := True;
            Break;
          end

          { Text nie jest identyczny z żadnym wpisem więc przekazany wynik jest pusty }
          else
            Result := False;
    end;
  end;
end;

procedure TForm_Main.BitBtn1Click(Sender: TObject);
var
  i, Idx: Integer;
begin
  {
    Znajdź zaznaczony pierwszy wpis w ListaOpisy i przekaż do zmiennej, która służy
    za parametr dla funkcji FindTextLV. Parametr jest potrzebny, aby funkcja przeszukiwała
    po kolei każdy wpis i zaznaczała następny na liście, który się zgadza z tekstem.
    Inaczej funkcja zaznaczy tylko pierwszy napotkany zgadzający się z tekstem wpis,
    a pozostałe nie są brane pod uwagę w ogóle! - ten parametr usuwa ten problem.
  }
  Idx := 0;

  for i := 0 to ListViewFiles.Items.Count - 1 do
    if ListViewFiles.Items[i].Selected then
    begin
      Idx := ListViewFiles.Items[i].Index + 1;
      Break;
    end;
  {
    Jeśli index osiągnął liczbę wpisów w ListaOpisy to ustaw Idx na 0, aby funkcja
    FindTextLV sprawdzała pozycje z tekstem od początku listy ListaOpisy.
  }
  if Idx = ListViewFiles.Items.Count then
    Idx := 0;
  {
    Przeszukaj ListeWynikow pod kątem Textu w Edit1, mając parametr Index, od
    którego aktualnie Itema w TodoList zacząć szukanie.

    Jeśli wynik funkcji FindTextLV to Prawda to oznacza, że znaleziono frazę.
    Oznacz więc Edit na kolor zielony dając graficzną informację użytkownikowi.
    Inaczej oznacz Edit na czerwono .
  }
  if FindTextLV(ListViewFiles, Edit_Search.Text, Idx) then
    Edit_Search.Color := $00A6FFD2
  else
    Edit_Search.Color := $00A7A7FE;
  {
    Włączenie tego fokusa spowoduje, że nie zaznaczy pozycji w ListaOpisy
    EditWyszukaj.SetFocus;
  }

  BitBtn1.SetFocus;
end;

procedure TForm_Main.Edit_SearchClick(Sender: TObject);
begin
  Edit_Search.Color := $FFFFFF;
end;

procedure TForm_Main.Edit_SearchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    BitBtn1Click(Sender);
    BitBtn1.SetFocus;
  end;
end;

procedure LOGUJ(linia: String);
var
  plik_log: Textfile;
begin
  AssignFile(plik_log, 'log.txt');
  if not FileExists('log.txt') then
    Rewrite(plik_log)
  else
    Append(plik_log);
  Writeln(plik_log, linia);
  Flush(plik_log);
  CloseFile(plik_log);
end;

function TForm_Main.DetectPolishEncoding(const GameFolder: string): Boolean;
// Wykrywa czy pliki .msg w folderze \english\game\ sa zakodowane w CP1250 (polska wersja gry).
// Szuka bajtow charakterystycznych dla polskich liter w CP1250, kture w CP1252 (angielska/niemiecka)
// nie wystepuja jako znaki tekstowe:
//   0x8C=S, 0x8F=Z, 0x9C=s, 0x9F=z (w CP1252 to znaki typograficzne lub niezdefiniowane)
//   0xB3=l, 0xB9=a, 0xBF=z (w CP1252 to cyfry/znaki specjalne nieuzywane w grze)
//   0xE6=c, 0xEA=e, 0xF1=n (w CP1252 to ae, e-daszek, n-tylda - nie wystepuja w ang/niem)
const
  PolishBytes: set of Byte = [
    $8C, $8F,         // S, Z (wielkie, unikalne dla CP1250)
    $9C, $9F,         // s, z (male, unikalne dla CP1250)
    $B3, $B9, $BF,    // l, a, z
    $E6, $EA, $F1     // c, e, n
  ];
  // Pliki do sprawdzenia - wystarczy znalezc polskie znaki w jednym
  MsgFiles: array[0..2] of string = ('stat.msg', 'pro_item.msg', 'perk.msg');
var
  MsgFileName: string;
  FullPath: string;
  RawBytes: TBytes;
  i: Integer;
  b: Byte;
begin
  Result := False;

  for MsgFileName in MsgFiles do
  begin
    FullPath := IncludeTrailingPathDelimiter(GameFolder) +
                'data\text\english\game\' + MsgFileName;

    if not FileExists(FullPath) then
      Continue;

    try
      RawBytes := TFile.ReadAllBytes(FullPath);
      for i := 0 to High(RawBytes) do
      begin
        b := RawBytes[i];
        if b in PolishBytes then
        begin
          Result := True;
          Exit;
        end;
      end;
    except
      // ignorujemy błędy odczytu
    end;
  end;
end;

function TForm_Main.GetMsgEncoding: TEncoding;
// Zwraca kodowanie plikow .msg:
//   polish_encoding = True  -> CP1250 (Windows-1250, polska czcionka, folder \english\)
//   \russian\              -> CP1251 (Windows-1251, cyrylica)
//   pozostale               -> CP1252 (Windows-1252, Western European / ASCII)
begin
  if polish_encoding then
    Result := TEncoding.GetEncoding(1250)
  else if game_language = '\russian\' then
    Result := TEncoding.GetEncoding(1251)
  else
    Result := TEncoding.GetEncoding(1252);
end;

procedure TForm_Main.Msg2Ini(nazwa_msg, nazwa_ini: String);
// Czyta plik .msg i zapisuje .ini w UTF-8 z BOM (TMemIniFile odczyta niezaleznie od strony kodowej)
// Kodowanie wejsciowe zalezy od GetMsgEncoding:
//   CP1250 (polska wersja jezykowa), CP1251 (rosyjska), CP1252 (angielska/niemiecka)
var
  srcLines, dstLines: TStringList;
  linia, s: string; // linia = iterator (read-only), s = kopia robocza
  i: Integer;
begin
  if not FileExists(nazwa_msg) then
    Exit;

  srcLines := TStringList.Create;
  dstLines := TStringList.Create;
  try
    srcLines.LoadFromFile(nazwa_msg, GetMsgEncoding);
    dstLines.Add('[Descriptions]');

    for linia in srcLines do
    begin
      s := Trim(linia);
      if (Length(s) > 0) and (s[1] = '{') then
      begin
        Delete(s, 1, 1); // usun pierwszy {
        Delete(s, Length(s), 1); // usun ostatni }
        s := Trim(s);
        for i := 1 to Length(s) do
        begin
          if s[i] = '}' then
          begin
            Delete(s, i, 4); // usun }{}{ (4 znaki)
            Insert('=', s, i); // wstaw = zamiast nich
            Break;
          end;
        end;
        if Length(s) > 0 then
          dstLines.Add(s);
      end;
    end;

    // Zapis w UTF-8 z BOM - TMemIniFile w Delphi 12 auto-wykrywa BOM
    dstLines.SaveToFile(nazwa_ini, TEncoding.UTF8);
  finally
    srcLines.Free;
    dstLines.Free;
  end;
end;

procedure TForm_Main.Ini2Msg(nazwa_ini, nazwa_msg: String);
// Czyta .ini (UTF-8 z BOM) i zapisuje .msg w kodowaniu zwroconym przez GetMsgEncoding:
//   CP1250 (polska wersja jezykowa), CP1251 (rosyjska), CP1252 (angielska/niemiecka)
var
  srcLines, dstLines: TStringList;
  linia, s: string;
  i: Integer;
begin
  if not FileExists(nazwa_ini) then
    Exit;

  srcLines := TStringList.Create;
  dstLines := TStringList.Create;
  try
    srcLines.LoadFromFile(nazwa_ini, TEncoding.UTF8);

    for linia in srcLines do
    begin
      s := Trim(linia);
      // Pomij naglowek [Descriptions] i linie komentarzy //
      if (Length(s) = 0) or (s[1] = '[') then
        Continue;
      if (Length(s) >= 2) and (s[1] = '/') and (s[2] = '/') then
        Continue;

      // Przeksztalc: "100=Sila" -> "{100}{}{Sila}"
      s := '{' + s + '}';
      for i := 1 to Length(s) do
      begin
        if s[i] = '=' then
        begin
          s[i] := '}';
          Insert('{}{', s, i + 1);
          Break;
        end;
      end;

      if (Length(s) > 0) and (s <> ' ') then
        dstLines.Add(s);
    end;

    // Zapis w kodowaniu natywnym dla danej wersji jezykowej gry
    dstLines.SaveToFile(nazwa_msg, GetMsgEncoding);
  finally
    srcLines.Free;
    dstLines.Free;
  end;
end;

procedure TForm_Main.New_AmmoClick(Sender: TObject);
begin
  New_Item(81, 4); { item_type=4 dla ammo }
  New_item_test := True;
  UpdateList_Items(81);
end;

procedure TForm_Main.New_WeaponClick(Sender: TObject);
begin
  New_Item(122, 3); { item_type=3 dla weapon }
  New_item_test := True;
  UpdateList_Items(122);
end;

procedure TForm_Main.New_DrugClick(Sender: TObject);
begin
  New_Item(125, 2); { item_type=2 dla drug }
  New_item_test := True;
  UpdateList_Items(125);
end;

procedure TForm_Main.New_ArmorClick(Sender: TObject);
begin
  New_Item(129, 0); { item_type=0 dla armor }
  New_item_test := True;
  UpdateList_Items(129);
end;

procedure TForm_Main.Container3Click(Sender: TObject);
begin
  New_Item(65, 1); { item_type=1 dla container }
  New_item_test := True;
  UpdateList_Items(65);
end;

procedure TForm_Main.Key2Click(Sender: TObject);
begin
  New_Item(61, 6); { item_type=6 dla Key }
  New_item_test := True;
  UpdateList_Items(61);
end;

procedure TForm_Main.Misc3Click(Sender: TObject);
begin
  New_Item(69, 5); { item_type=5 dla Misc }
  New_item_test := True;
  UpdateList_Items(69);
end;

{ ============================================================
  Pomocnicza: wczytuje pierwszy kadr FRM i rysuje go na Img.

  Parametry:
  NazwaPliku  - pełna ścieżka do pliku .frm
  Img         - kontrolka TImage, na której rysujemy
  CenterInImg - True  = rysuj wycentrowany wewnątrz Img
  (Img ma stały rozmiar - crittersy)
  False = dopasuj rozmiar i pozycję Img do klatki
  (Img1/2 - inventory/ground frame)
  PivotX/Y    - środek obszaru, do którego centrujemy Img
  (używane tylko gdy CenterInImg = False)

  Zwraca True jeśli plik istnieje i rysowanie się udało.
  ============================================================ }
function TForm_Main.RysujFRM(const NazwaPliku: String; Img: TImage; CenterInImg: Boolean; PivotX: Integer = 0; PivotY: Integer = 0): Boolean;
const
  OFFSET_WIDTH = 62; // big-endian Word: szerokość klatki
  OFFSET_HEIGHT = 64; // big-endian Word: wysokość klatki
  FIRST_FRAME = 74; // offset pierwszych danych pikselowych
var
  fs: TFileStream;
  W, H, pixCount: Integer;
  buf: TBytes;
  bmp: TBitmap;
  row: PByteArray;
  i, j, Idx: Integer;
  c: Byte;
  hi, lo: Byte;
  Rct: TRect;
  drawX, drawY: Integer;
  badPixels: Integer;
begin
  Result := False;
  if not FileExists(NazwaPliku) then
    Exit;

  UstawAtrybutPliku(NazwaPliku, $00000020);

  // --- Jeden odczyt pliku: nagłówek + dane pikselowe ---
  fs := TFileStream.Create(NazwaPliku, fmOpenRead or fmShareDenyNone);
  try
    if fs.Size < FIRST_FRAME + 4 then
      Exit;

    // Wymiary klatki - big-endian Word (taki sam format jak CzytajWartosc)
    fs.Seek(OFFSET_WIDTH, soBeginning);
    fs.ReadBuffer(hi, 1);
    fs.ReadBuffer(lo, 1);
    W := hi shl 8 + lo;

    fs.ReadBuffer(hi, 1);
    fs.ReadBuffer(lo, 1);
    H := hi shl 8 + lo;

    if (W <= 0) or (H <= 0) then
      Exit;

    // Wczytaj wszystkie piksele jednym wywołaniem (zamiast Read bajt po bajcie w pętli)
    pixCount := W * H;
    if fs.Size < FIRST_FRAME + pixCount then
      Exit;

    SetLength(buf, pixCount);
    fs.Seek(FIRST_FRAME, soBeginning);
    fs.ReadBuffer(buf[0], pixCount);
  finally
    fs.Free;
  end;

  // --- Buduj bitmapę przez ScanLine (100x szybsze niż Canvas.Pixels) ---
  bmp := TBitmap.Create;
  try
    bmp.PixelFormat := pf24bit;
    bmp.Width := W;
    bmp.Height := H;

    // Paleta FO2 ma 230 wpisów (indeksy 0..229).
    // Uszkodzone lub niestandardowe pliki FRM mogą zawierać indeksy 230..255.
    // Zamiast Range check error - zbieramy liczbę złych pikseli i informujemy użytkownika.
    Idx := 0;
    badPixels := 0;
    for j := 0 to H - 1 do
    begin
      row := bmp.ScanLine[j];
      for i := 0 to W - 1 do
      begin
        c := buf[Idx];
        Inc(Idx);
        if c > High(kolor1) then
        begin
          // Indeks poza paletą - rysuj kolorem tła (index 0), zlicz błędne piksele
          Inc(badPixels);
          c := 0;
        end;
        // pf24bit: kolejność bajtów w pamięci to BGR
        row[i * 3] := kolor3[c]; // Blue
        row[i * 3 + 1] := kolor2[c]; // Green
        row[i * 3 + 2] := kolor1[c]; // Red
      end;
    end;

    if badPixels > 0 then
      MessageDlg(Format('Warning: file "%s" contains %d pixel(s) with color index out of palette range (0..%d).' + sLineBreak + 'The file may be corrupted or use a non-standard palette.' + sLineBreak
        + sLineBreak + 'These pixels have been replaced with the background color.' + sLineBreak + 'To fix this, re-export the FRM file using a proper Fallout 2 palette.',
        [ExtractFileName(NazwaPliku), badPixels, High(kolor1)]), mtWarning, [mbOK], 0);

    if CenterInImg then
    begin
      // Image ma stały rozmiar - wypełnij tło, rysuj wycentrowany wewnątrz
      Img.Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
      Rct := Rect(0, 0, Img.Width, Img.Height);
      Img.Canvas.FillRect(Rct);
      drawX := (Img.Width - W) div 2;
      drawY := (Img.Height - H) div 2;
      Img.Canvas.Draw(drawX, drawY, bmp);
    end
    else
    begin
      // WAŻNA KOLEJNOŚĆ: najpierw rozmiar i pozycja (zmiana Width/Height niszczy Canvas),
      // dopiero potem FillRect i Draw na nowym canvasie
      Img.Width := W;
      Img.Height := H;
      Img.Left := PivotX - W div 2;
      Img.Top := PivotY - H div 2;
      Img.Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
      Rct := Rect(0, 0, W, H);
      Img.Canvas.FillRect(Rct);
      Img.Canvas.Draw(0, 0, bmp);
    end;

    Img.Update;
  finally
    bmp.Free;
  end;

  Result := True;
end;

{ ============================================================
  Pomocnicza: rysuje komunikat "FRM file not found" na Img
  ============================================================ }
procedure TForm_Main.ShowFrmNotFound(Img: TImage);
var
  Rct: TRect;
begin
  Img.Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
  Rct := Rect(0, 0, Img.Width, Img.Height);
  Img.Canvas.FillRect(Rct);
  Img.Canvas.TextOut(66, 62, 'FRM file not found');
  Img.Update;
end;

{ ============================================================
  Wyświetla obraz FRM w odpowiedniej kontrolce Image.

  numer_okienka:
  1 - Image1 (inventory frame - art\inven\)
  2 - Image2 (ground frame   - art\items\)
  3 - Image3 (critter 1      - art\critters\)
  4 - Image4 (critter 2      - art\critters\)
  ============================================================ }
procedure TForm_Main.Show_Frm(NazwaPlikuObrazka_FRM: String; numer_okienka: Byte);
const
  // Środki obszarów podglądów (pivot do centrowania Image1/Image2)
  PIVOT1_X = 338 + 215 div 2; // = 445
  PIVOT1_Y = 110 + 147 div 2; // = 183
  PIVOT2_X = 560 + 215 div 2; // = 667
  PIVOT2_Y = 110 + 147 div 2; // = 183
var
  NazwaPliku: String; // lokalna kopia ścieżki (trimowana)
  nazwaFrmCritter: string[6]; // 6-znakowa nazwa crittersa
begin
  case numer_okienka of

    // ------------------------------------------------------------------
    // Okno 1: Inventory Frame (art\inven\)
    // ------------------------------------------------------------------
    1:
      begin
        Image1.Picture := nil;
        NazwaPliku := TrimRight(F2Folder + sciezka_do_plikow_art_inven_lst + ComboBoxInventoryFrame.Items[ComboBoxInventoryFrame.ItemIndex]);

        NazwaPlikuObrazka_FRM := NazwaPliku; // zachowaj dla Wypakowuj_plik

        if not RysujFRM(NazwaPliku, Image1, False, PIVOT1_X, PIVOT1_Y) then
        begin
          // Plik nie istnieje lokalnie - próbuj wypakować z DAT
          Wypakowuj_plik(F2Folder + '\data\', 'art\inven\', ComboBoxInventoryFrame.Items[ComboBoxInventoryFrame.ItemIndex]);

          if Wypakowuj_plik_boolean = False then
            ShowFrmNotFound(Image1)
          else
          begin
            RysujFRM(NazwaPliku, Image1, False, PIVOT1_X, PIVOT1_Y);
            if use_master_dat then
              DeleteFile(NazwaPliku);
          end;
        end;
      end;

    // ------------------------------------------------------------------
    // Okno 2: Ground Frame (art\items\)
    // ------------------------------------------------------------------
    2:
      begin
        Image2.Picture := nil;
        NazwaPliku := TrimRight(F2Folder + sciezka_do_plikow_art_items_lst + ComboBoxGroundFrame.Items[ComboBoxGroundFrame.ItemIndex]);

        NazwaPlikuObrazka_FRM := NazwaPliku;

        if not RysujFRM(NazwaPliku, Image2, False, PIVOT2_X, PIVOT2_Y) then
        begin
          Wypakowuj_plik(F2Folder + '\data\', 'art\items\', ComboBoxGroundFrame.Items[ComboBoxGroundFrame.ItemIndex]);

          if Wypakowuj_plik_boolean = False then
            ShowFrmNotFound(Image2)
          else
          begin
            RysujFRM(NazwaPliku, Image2, False, PIVOT2_X, PIVOT2_Y);
            if use_master_dat then
              DeleteFile(NazwaPliku);
          end;
        end;
      end;

    // ------------------------------------------------------------------
    // Okno 3: Critter 1 (art\critters\) - rysowany wycentrowany w Image3
    // ------------------------------------------------------------------
    3:
      begin
        nazwaFrmCritter := ComboBox1.Items[ComboBox1.ItemIndex];
        NazwaPliku := TrimRight(F2Folder + '\data\art\critters\' + nazwaFrmCritter + 'aa.frm');

        NazwaPlikuObrazka_FRM := NazwaPliku;

        if not RysujFRM(NazwaPliku, Image3, True) then
        begin
          Wypakowuj_plik_critter(F2Folder + '\data\', 'art\critters\', nazwaFrmCritter + 'aa.frm');
          RysujFRM(NazwaPliku, Image3, True);
          if use_master_dat then
            DeleteFile(NazwaPliku);
        end;
      end;

    // ------------------------------------------------------------------
    // Okno 4: Critter 2 (art\critters\) - rysowany wycentrowany w Image4
    // ------------------------------------------------------------------
    4:
      begin
        nazwaFrmCritter := ComboBox2.Items[ComboBox2.ItemIndex];
        NazwaPliku := TrimRight(F2Folder + '\data\art\critters\' + nazwaFrmCritter + 'aa.frm');

        NazwaPlikuObrazka_FRM := NazwaPliku;

        if not RysujFRM(NazwaPliku, Image4, True) then
        begin
          Wypakowuj_plik_critter(F2Folder + '\data\', 'art\critters\', nazwaFrmCritter + 'aa.frm');
          RysujFRM(NazwaPliku, Image4, True);
          if use_master_dat then
            DeleteFile(NazwaPliku);
        end;
      end;

  end; // case
end;

// Wypakowuj_plik_critter(F2Folder + '\data\','art\critters\',nazwa_pliku_frm_crittersa+'aa.frm');
Procedure TForm_Main.Wypakowuj_plik_critter(MainPath, path, nazwa_pliku: String);
begin
  { repeat
    if nazwa_pliku[length(nazwa_pliku)]=' ' then Delete(nazwa_pliku,length(nazwa_pliku),1);
    until nazwa_pliku[length(nazwa_pliku)]<>' '; }
  {
    if FO1_active=False then
    begin
    if not FileExists(mainPath+Path+nazwa_pliku) then
    begin
    if znajdz_plik(plik_critter_dat,path+nazwa_pliku)<>0 then wypakuj_plik(plik_critter_dat,path+nazwa_pliku,IntToStr(plik_z_dat.unpackedsize),IntToStr(plik_z_dat.packedsize),IntToStr(plik_z_dat.position),plik_z_dat.compresed,MainPath+Path)
    else
    begin
    ShowMessage('Can not unpack file "'+path+nazwa_pliku+ '" from FO2 critter.dat');
    halt;
    end;
    end;
    end;
    if FO1_active=True then
    begin
    if not FileExists(mainPath+Path+nazwa_pliku) then
    begin
    WypakujFO1(plik_critter_dat, path+nazwa_pliku);
    end;
    end;
  }
  case FO1_active of
    False:
      begin
        if not FileExists(MainPath + path + nazwa_pliku) then
        begin
          if znajdz_plik(plik_critter_dat, path + nazwa_pliku) <> 0 then
            wypakuj_plik(plik_critter_dat, path + nazwa_pliku, IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed, MainPath + path)
          else
          begin
            ShowMessage('Can not unpack file "' + path + nazwa_pliku + '" from FO2 critter.dat');
            DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
            halt;
          end;
        end;
      end;
    True:
      begin
        if not FileExists(MainPath + path + nazwa_pliku) then
        begin
          WypakujFO1(plik_critter_dat, path + nazwa_pliku);
        end;
      end;
  end;

end;

procedure TForm_Main.ListOfInventoryFrame;
begin
  if FileExists(F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName) then
  begin
    // UstawAtrybutPliku(F2Folder+sciezka_do_plikow_art_inven_lst+Inven_LstFileName,$00000020);{ustawia atrybut archive dla pliku art/../inven.lst}
    ComboBoxInventoryFrame.Items.LoadFromFile(F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName)
  end
  // else ShowMessage('WARNING! No file: '+{F2Folder+}sciezka_do_plikow_art_inven_lst+Inven_LstFileName);
  else
    ShowMessage('WARNING! List file of inventory items pictures not found ' + { F2Folder+ } sciezka_do_plikow_art_inven_lst + Inven_LstFileName);
end;

procedure TForm_Main.ListOfArmorFrame;
// procedura skopiowana z ListOfInventoryFrame
begin
  if FileExists(F2Folder + sciezka_do_plikow_art_critters_lst + Critters_LstFileName) then
  begin
    // ShowMessage('plik critters.lst istnieje!');
    // UstawAtrybutPliku(F2Folder+sciezka_do_plikow_art_inven_lst+Inven_LstFileName,$00000020);{ustawia atrybut archive dla pliku art/../inven.lst}
    ComboBox1.Items.LoadFromFile(F2Folder + sciezka_do_plikow_art_critters_lst + Critters_LstFileName);
    ComboBox2.Items.LoadFromFile(F2Folder + sciezka_do_plikow_art_critters_lst + Critters_LstFileName);
  end
  // else ShowMessage('WARNING! No file: '+{F2Folder+}sciezka_do_plikow_art_inven_lst+Inven_LstFileName);
  else
    ShowMessage('WARNING! List file of critters armors not found ' + { F2Folder+ } sciezka_do_plikow_art_critters_lst + Critters_LstFileName);
end;
{
  //ładuje liste skrytpów
  Lista := TStringList.Create;
  try
  iter:=0;
  Lista.Add(IntToStr(iter)+' '+'Script not assigned');
  //  UstawAtrybutPliku(F2Folder+'\data\scripts\scripts.lst',$00000020);{ustawia atrybut archive dla pliku }
{ AssignFile(plikT,F2Folder+'\data\scripts\scripts.lst');
  Reset(plikT);
  while not eof(plikT) do
  begin
  inc(iter);
  Readln(plikT,nazwa_skryptu);
  Lista.Add(IntToStr(iter)+' '+nazwa_skryptu);
  end;
  CloseFile(plikT);
  ComboBox_Scripts.Items.Clear;
  ComboBox_Scripts.Items.AddStrings(Lista);
  finally
  Lista.Free;
  end;
}

procedure TForm_Main.ListOfGroundFrame;
begin
  if FileExists(F2Folder + sciezka_do_plikow_art_items_lst + Item_LstFileName) then
  begin
    // UstawAtrybutPliku(F2Folder+sciezka_do_plikow_art_items_lst+Item_LstFileName,$00000020);{ustawia atrybut archive dla pliku art/../items.lst}
    ComboBoxGroundFrame.Items.LoadFromFile(F2Folder + sciezka_do_plikow_art_items_lst + Item_LstFileName)
  end
  // else ShowMessage('WARNING! No file: '+{F2Folder+}sciezka_do_plikow_art_items_lst+Item_LstFileName);
  else
    ShowMessage('WARNING! List file of ground items pictures not found ' + { F2Folder+ } sciezka_do_plikow_art_items_lst + Item_LstFileName);
end;

Procedure TForm_Main.Zapisz(ActualFile: string);
var
  plikT: Textfile;
  znak: Char;
  s: String;
begin
  AssignFile(plikT, F2Folder + sciezka_do_pro_item_msg + pro_item_ini);
  Append(plikT);
  Writeln(plikT, '');
  Flush(plikT);
  CloseFile(plikT);

  AssignFile(plikT, TemporaryEditorFile);
  Rewrite(plikT);
  Writeln(plikT, Editor.Lines.Text);
  Flush(plikT);
  CloseFile(plikT);

  AssignFile(plikT, TemporaryEditorFile);
  Reset(plikT);
  while not Eof(plikT) do
  begin
    Read(plikT, znak);
    if znak <> #13 then
      s := s + znak
    else
      Readln(plikT);
  end;
  // s:=s+'';
  CloseFile(plikT);

  pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
  try
    pro_item_msg_INI.WriteString('Descriptions', IntToStr(item_id_Long), Edit_item_name.Text);
    pro_item_msg_INI.WriteString('Descriptions', IntToStr(item_id_Long + 1), s);
    pro_item_msg_INI.UpdateFile; // TMemIniFile wymaga jawnego zapisu
    // WriteIni(F2Folder+sciezka_do_pro_item_msg+pro_item_ini,'Descriptions',IntToStr(Item_Id_Long),Edit_item_name.Text);
    // WriteIni(F2Folder+sciezka_do_pro_item_msg+pro_item_ini,'Descriptions',IntToStr(Item_Id_Long+1),s);
  finally
    pro_item_msg_INI.Free;
  end;

  UstawAtrybutPliku(ActualFile, $00000020); { ustawia atrybut archive dla pliku pro }
  Zapisz_BasicAttributes(ActualFile);
  if item_type = 0 then
    Zapisz_Armor(ActualFile); { armor attributes }
  if item_type = 1 then
    Zapisz_Container(ActualFile); { container attributes }
  if item_type = 2 then
    Zapisz_Drug(ActualFile); { drug attributes }
  if item_type = 3 then
    Zapisz_Weapon(ActualFile); { weapon attributes }
  if item_type = 4 then
  begin
    Zapisz_Ammo(ActualFile);
    Lista_ammo;
  end; { ammo attributes }
  if item_type = 5 then
    Zapisz_Misc(ActualFile); { misc attributes }
  if item_type = 6 then
    Zapisz_Key(ActualFile); { Key attributes }
  if ReadOnlyAttr = '1' then
    UstawAtrybutPliku(ActualFile, $00000001); { ustawia atrybut readonly dla pliku pro }
  if ReadOnlyAttr = '0' then
    UstawAtrybutPliku(ActualFile, $00000020); { ustawia atrybut archive dla pliku pro }
end;

Procedure TForm_Main.ZapiszWartosc(NazwaPliku: String; pozycja: Integer; Ile_bajtow: Byte; EditText: String);
var
  plik: File of Byte;
  w1, w2, w3, w4: Byte;
  w0: Integer; { wartosc zmiennej w okienku EDIT.text }
begin
  w0 := StrToInt(EditText);
  UstawAtrybutPliku(NazwaPliku, $00000020); // archive
  AssignFile(plik, NazwaPliku);
  Reset(plik);
  Seek(plik, pozycja);
  case Ile_bajtow of
    1:
      begin
        w1 := Byte(w0 and $FF);
        Write(plik, w1);
      end;
    2:
      begin
        w1 := Byte((w0 shr 8) and $FF);
        w2 := Byte(w0 and $FF);
        Write(plik, w1, w2);
      end;
    3:
      begin
        w1 := Byte((w0 shr 16) and $FF);
        w2 := Byte((w0 shr 8) and $FF);
        w3 := Byte(w0 and $FF);
        Write(plik, w1, w2, w3);
      end;
    4:
      begin
        w1 := Byte((w0 shr 24) and $FF);
        w2 := Byte((w0 shr 16) and $FF);
        w3 := Byte((w0 shr 8) and $FF);
        w4 := Byte(w0 and $FF);
        Write(plik, w1, w2, w3, w4);
      end;
  end;
  CloseFile(plik);
  UstawAtrybutPliku(NazwaPliku, $00000001); // readonly
end;

Procedure TForm_Main.Zapisz_BasicAttributes(ActualFile: String);
begin

  // Edit_ItemID.Text:=IntToStr(CzytajWartosc(ActualFile,$0,4));

  ZapiszWartosc(ActualFile, 0, 4, Edit_ItemID.Text); // dodany 12-05-2008

  // dodany 03-06-2008
  ZapiszWartosc(ActualFile, $28, 4, Edit_ItemSize.Text); // Size

  ZapiszWartosc(ActualFile, 44, 4, EditWeight.Text);
  ZapiszWartosc(ActualFile, 48, 4, EditPrice.Text);

  ZapiszWartosc(ActualFile, 39, 1, IntToStr(ComboBox_Material_Type.ItemIndex));

  if FileExists(F2Folder + sciezka_do_plikow_art_items_lst + Item_LstFileName) then
    ZapiszWartosc(ActualFile, $8, 4, IntToStr(ComboBoxGroundFrame.ItemIndex))
  else
    ShowMessage('WARNING! No file: ' + F2Folder + sciezka_do_plikow_art_items_lst + Item_LstFileName);

  if FileExists(F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName) then
    ZapiszWartosc(ActualFile, $36, 2, IntToStr(ComboBoxInventoryFrame.ItemIndex))
  else
    ShowMessage('WARNING! No file: ' + F2Folder + sciezka_do_plikow_art_inven_lst + Inven_LstFileName);

  ZapiszWartosc(ActualFile, $34, 1, IntToStr(7)); { dziwna liczba o wartosci 7 bo bez niej nie bedzie widac obrazka w inventory w czasie grania }
  ZapiszWartosc(ActualFile, $35, 1, IntToStr(0)); { dziwna liczba o wartosci 0 bo bez niej nie bedzie widac obrazka w inventory w czasie grania }

  if ComboBox_Scripts.ItemIndex > 0 then
  begin
    ZapiszWartosc(ActualFile, $1C, 1, IntToStr(3));
    ZapiszWartosc(ActualFile, $1D, 1, IntToStr(0));
    ZapiszWartosc(ActualFile, $1E, 2, IntToStr(ComboBox_Scripts.ItemIndex - 1));
  end
  else
  begin
    ZapiszWartosc(ActualFile, $1C, 2, IntToStr($FFFF));
    ZapiszWartosc(ActualFile, $1E, 2, IntToStr($FFFF));
  end;

end;

Procedure TForm_Main.Zapisz_Ammo(ActualFile: String);
begin
  ZapiszWartosc(ActualFile, 65, 4, EditACmod.Text);
  ZapiszWartosc(ActualFile, 69, 4, EditDRmod.Text);
  ZapiszWartosc(ActualFile, 73, 4, EditDmgmodA.Text);
  ZapiszWartosc(ActualFile, 77, 4, EditDmgmodB.Text);
  ZapiszWartosc(ActualFile, $39, 4, IntToStr(ComboBoxCaliberType.ItemIndex));
  ZapiszWartosc(ActualFile, 61, 4, EditAmmoInMag.Text);
end;

Procedure TForm_Main.Zapisz_Armor(ActualFile: String);
begin
  ZapiszWartosc(ActualFile, $39, 4, EditArmorClass.Text);

  ZapiszWartosc(ActualFile, $3D, 4, EditDRnormal.Text);
  ZapiszWartosc(ActualFile, $59, 4, EditDTnormal.Text);

  ZapiszWartosc(ActualFile, $41, 4, EditDRlaser.Text);
  ZapiszWartosc(ActualFile, $5D, 4, EditDTlaser.Text);

  ZapiszWartosc(ActualFile, $45, 4, EditDRfire.Text);
  ZapiszWartosc(ActualFile, $61, 4, EditDTfire.Text);

  ZapiszWartosc(ActualFile, $49, 4, EditDRplasma.Text);
  ZapiszWartosc(ActualFile, $65, 4, EditDTplasma.Text);

  ZapiszWartosc(ActualFile, $4D, 4, EditDRelectrical.Text);
  ZapiszWartosc(ActualFile, $69, 4, EditDTelectrical.Text);

  ZapiszWartosc(ActualFile, $51, 4, EditDREMP.Text);
  ZapiszWartosc(ActualFile, $6D, 4, EditDTEMP.Text);

  ZapiszWartosc(ActualFile, $55, 4, EditDRexplosion.Text);
  ZapiszWartosc(ActualFile, $71, 4, EditDTexplosion.Text);

  { Perk }
  if FO1_active = False then
  begin
    if ComboBox_Armor_Perk.ItemIndex = 119 then
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr($FFFF));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr($FFFF));
    end
    else
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr(0));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr(ComboBox_Armor_Perk.ItemIndex));
    end;
  end
  else
  begin
    if ComboBox_Armor_Perk.ItemIndex = 64 then
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr($FFFF));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr($FFFF));
    end
    else
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr(0));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr(ComboBox_Armor_Perk.ItemIndex));
    end;
  end;
  { end Perk }

  { wyglad crittera w pancerzu }
  // zapisywanie do pliku wygladu postaci w pancerzu
  ZapiszWartosc(ActualFile, $79, 1, '1');
  ZapiszWartosc(ActualFile, $7A, 3, IntToStr(ComboBox1.ItemIndex));
  ZapiszWartosc(ActualFile, $7D, 1, '1');
  ZapiszWartosc(ActualFile, $7E, 3, IntToStr(ComboBox2.ItemIndex));
  { koniec - wyglad crittera w pancerzu }

end;

Procedure TForm_Main.Zapisz_Drug(ActualFile: String);
begin
  if FO1_active = False then
  begin
    if ComboBox_WD_effect.ItemIndex = 119 then
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr($FFFF));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr($FFFF));
    end
    else
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr(0));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr(ComboBox_WD_effect.ItemIndex));
    end;
  end
  else
  begin
    if ComboBox_WD_effect.ItemIndex = 64 then
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr($FFFF));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr($FFFF));
    end
    else
    begin
      ZapiszWartosc(ActualFile, $75, 2, IntToStr(0));
      ZapiszWartosc(ActualFile, $77, 2, IntToStr(ComboBox_WD_effect.ItemIndex));
    end;
  end;

  ZapiszWartosc(ActualFile, $39, 4, IntToStr(ComboBox_Stat1.ItemIndex - 2));
  ZapiszWartosc(ActualFile, $3D, 4, IntToStr(ComboBox_Stat2.ItemIndex - 1));
  ZapiszWartosc(ActualFile, $41, 4, IntToStr(ComboBox_Stat3.ItemIndex - 1));

  ZapiszWartosc(ActualFile, $45, 4, Edit_st1_imm.Text);
  ZapiszWartosc(ActualFile, $49, 4, Edit_st2_imm.Text);
  ZapiszWartosc(ActualFile, $4D, 4, Edit_st3_imm.Text);

  ZapiszWartosc(ActualFile, $55, 4, Edit_st1_mid.Text);
  ZapiszWartosc(ActualFile, $59, 4, Edit_st2_mid.Text);
  ZapiszWartosc(ActualFile, $5D, 4, Edit_st3_mid.Text);

  ZapiszWartosc(ActualFile, $65, 4, Edit_st1_long.Text);
  ZapiszWartosc(ActualFile, $69, 4, Edit_st2_long.Text);
  ZapiszWartosc(ActualFile, $6D, 4, Edit_st3_long.Text);

  ZapiszWartosc(ActualFile, $51, 4, Edit_mid_begin.Text);
  ZapiszWartosc(ActualFile, $61, 4, Edit_long_begin.Text);

  ZapiszWartosc(ActualFile, $79, 4, Edit_addict_begin.Text);
  ZapiszWartosc(ActualFile, $71, 4, Edit_addict_rate.Text);
end;

Procedure TForm_Main.Zapisz_Container(ActualFile: String);
var
  FLAG_hex_string_tym: String[8];
  Cont_FLAG_hex_string_tym: String[8];
  Cont_FLAG_dec: Integer; // container flags
  Cont_FLAG_hex_string: String[8];
begin
  ZapiszWartosc(ActualFile, $39, 4, Edit_max_size.Text);

  if CheckBoxUse_Cont.Checked = False then
    FLAG_hex_string_tym[6] := '0';
  if CheckBoxUse_Cont.Checked = True then
    FLAG_hex_string_tym[6] := '8';

  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '0';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '1';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '2';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '3';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '4';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '5';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '6';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = False) then
    FLAG_hex_string_tym[5] := '7';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := '8';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := '9';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := 'A';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = False) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := 'B';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := 'C';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = False) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := 'D';
  if (CheckBoxUseOn_Cont.Checked = False) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := 'E';
  if (CheckBoxUseOn_Cont.Checked = True) and (CheckBoxLook_Cont.Checked = True) and (CheckBoxTalk_Cont.Checked = True) and (CheckBoxPickup_Cont.Checked = True) then
    FLAG_hex_string_tym[5] := 'F';

  FLAG_hex_string_tym := FLAG_hex_string[1] + FLAG_hex_string[2] + FLAG_hex_string[3] + FLAG_hex_string[4] + FLAG_hex_string_tym[5] + FLAG_hex_string_tym[6] + FLAG_hex_string[7] + FLAG_hex_string[8];
  FLAG_dec := StrToIntDef('$' + FLAG_hex_string_tym, default);
  ZapiszWartosc(ActualFile, $18, 4, IntToStr(FLAG_dec));

  Cont_FLAG_hex_string_tym := '00000000';
  if (CheckBoxCantPickup_Cont.Checked = False) and (CheckBoxMagicHands_Cont.Checked = False) then
    Cont_FLAG_hex_string_tym[8] := '0';
  if (CheckBoxCantPickup_Cont.Checked = True) and (CheckBoxMagicHands_Cont.Checked = False) then
    Cont_FLAG_hex_string_tym[8] := '1';
  if (CheckBoxCantPickup_Cont.Checked = False) and (CheckBoxMagicHands_Cont.Checked = True) then
    Cont_FLAG_hex_string_tym[8] := '8';
  if (CheckBoxCantPickup_Cont.Checked = True) and (CheckBoxMagicHands_Cont.Checked = True) then
    Cont_FLAG_hex_string_tym[8] := '9';

  // Cont_Flag_hex_string_tym:=Cont_Flag_hex_string[1]+Cont_Flag_hex_string[2]+Cont_Flag_hex_string[3]+Cont_Flag_hex_string[4]+Cont_Flag_hex_string[5]+Cont_Flag_hex_string[6]+Cont_Flag_hex_string[7]+Cont_Flag_hex_string_tym[8];
  Cont_FLAG_dec := StrToIntDef('$' + Cont_FLAG_hex_string_tym, default);

  ZapiszWartosc(ActualFile, $3D, 4, IntToStr(Cont_FLAG_dec));

  // ShowMessage('Zapisuje: ' + Cont_Flag_hex_string_tym);
end;

Procedure TForm_Main.Zapisz_Misc(ActualFile: String);
var
  FLAG_hex_string_tym: String[8];
begin
  if CheckBoxUse_Misc.Checked = False then
    FLAG_hex_string_tym[6] := '0';
  if CheckBoxUse_Misc.Checked = True then
    FLAG_hex_string_tym[6] := '8';

  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '0';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '1';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '2';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '3';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '4';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '5';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '6';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = False) then
    FLAG_hex_string_tym[5] := '7';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := '8';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := '9';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := 'A';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = False) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := 'B';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := 'C';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = False) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := 'D';
  if (CheckBoxUseOn_Misc.Checked = False) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := 'E';
  if (CheckBoxUseOn_Misc.Checked = True) and (CheckBoxLook_Misc.Checked = True) and (CheckBoxTalk_Misc.Checked = True) and (CheckBoxPickup_Misc.Checked = True) then
    FLAG_hex_string_tym[5] := 'F';

  FLAG_hex_string_tym := FLAG_hex_string[1] + FLAG_hex_string[2] + FLAG_hex_string[3] + FLAG_hex_string[4] + FLAG_hex_string_tym[5] + FLAG_hex_string_tym[6] + FLAG_hex_string[7] + FLAG_hex_string[8];
  FLAG_dec := StrToIntDef('$' + FLAG_hex_string_tym, default);
  ZapiszWartosc(ActualFile, $18, 4, IntToStr(FLAG_dec));

  ZapiszWartosc(ActualFile, $41, 4, EditCharges_Misc.Text);
  ZapiszWartosc(ActualFile, $39, 4, EditPowerPID_Misc.Text);
  ZapiszWartosc(ActualFile, $3D, 4, EditPowerType_misc.Text);

end;

Procedure TForm_Main.Zapisz_Key(ActualFile: String);
var
  FLAG_hex_string_tym: String[8];
begin
  if CheckBoxUse_Key.Checked = False then
    FLAG_hex_string_tym[6] := '0';
  if CheckBoxUse_Key.Checked = True then
    FLAG_hex_string_tym[6] := '8';

  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '0';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '1';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '2';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '3';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '4';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '5';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '6';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = False) then
    FLAG_hex_string_tym[5] := '7';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := '8';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := '9';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := 'A';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = False) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := 'B';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := 'C';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = False) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := 'D';
  if (CheckBoxUseOn_Key.Checked = False) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := 'E';
  if (CheckBoxUseOn_Key.Checked = True) and (CheckBoxLook_Key.Checked = True) and (CheckBoxTalk_Key.Checked = True) and (CheckBoxPickup_Key.Checked = True) then
    FLAG_hex_string_tym[5] := 'F';

  FLAG_hex_string_tym := FLAG_hex_string[1] + FLAG_hex_string[2] + FLAG_hex_string[3] + FLAG_hex_string[4] + FLAG_hex_string_tym[5] + FLAG_hex_string_tym[6] + FLAG_hex_string[7] + FLAG_hex_string[8];
  FLAG_dec := StrToIntDef('$' + FLAG_hex_string_tym, default);
  ZapiszWartosc(ActualFile, $18, 4, IntToStr(FLAG_dec));
end;

Function TForm_Main.CzytajWartosc(NazwaPliku: String; pozycja: Integer; Ile_bajtow: Byte): Integer;
var
  plik: File of Byte;
  w1, w2, w3, w4: Byte;
begin
  UstawAtrybutPliku(NazwaPliku, $00000020); // archive
  AssignFile(plik, NazwaPliku);
  Reset(plik);
  Seek(plik, pozycja);
  Case Ile_bajtow of
    1:
      begin
        Read(plik, w1);
        CzytajWartosc := w1;
      end;
    2:
      begin
        Read(plik, w1, w2);
        CzytajWartosc := w2 + w1 * 256;
      end;
    3:
      begin
        Read(plik, w1, w2, w3);
        CzytajWartosc := w3 + w2 * 256 + w1 * 65536;
      end;
    4:
      begin
        Read(plik, w1, w2, w3, w4);
        CzytajWartosc := w4 + w3 * 256 + w2 * 65536 + w1 * 16777216;
      end;
  end;
  CloseFile(plik);
  // UstawAtrybutPliku(NazwaPliku,$00000001); //readonly
  if ReadOnlyAttr = '1' then
    UstawAtrybutPliku(NazwaPliku, $00000001); { ustawia atrybut readonly dla pliku pro }
  if ReadOnlyAttr = '0' then
    UstawAtrybutPliku(NazwaPliku, $00000020); { ustawia atrybut archive dla pliku pro }
end;

Procedure TForm_Main.Czytaj_BasicAttributes(ActualFile: String);
var
  zmienna: Integer;

begin
  Edit_ItemID.Visible := True;
  Edit_ItemSize.Visible := True;

  EditWeight.Visible := True;
  EditPrice.Visible := True;
  StaticTextWeight.Visible := True;
  StaticTextPrice.Visible := True;
  // BitBtnSave.Visible:=True;

  Edit_item_name.Enabled := True;
  Editor.Enabled := True;

  Edit_ItemSize.Text := IntToStr(CzytajWartosc(ActualFile, $28, 4)); // added 03-06-2008

  EditWeight.Text := IntToStr(CzytajWartosc(ActualFile, 44, 4));
  EditPrice.Text := IntToStr(CzytajWartosc(ActualFile, 48, 4));
  ComboBox_Material_Type.ItemIndex := CzytajWartosc(ActualFile, $24, 4);

  item_id := CzytajWartosc(ActualFile, $0, 1);
  item_id_Long := CzytajWartosc(ActualFile, 4, 4);

  pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
  try
    Edit_item_name.Text := pro_item_msg_INI.ReadString('Descriptions', IntToStr(item_id_Long), '');
    Editor.Lines.Text := pro_item_msg_INI.ReadString('Descriptions', IntToStr(item_id_Long + 1), '');
  finally
    pro_item_msg_INI.Free;
  end;

  Edit_ItemID.Text := IntToStr(CzytajWartosc(ActualFile, $0, 4));

  zmienna := CzytajWartosc(ActualFile, $36, 2);
  if zmienna = $FFFF then
    ComboBoxInventoryFrame.ItemIndex := 0
  else
    ComboBoxInventoryFrame.ItemIndex := zmienna; // CzytajWartosc(ActualFile,$36,2);
  Show_Frm(NazwaPlikuObrazka_FRM, 1);

  ComboBoxGroundFrame.ItemIndex := CzytajWartosc(ActualFile, $8, 4);
  Show_Frm(NazwaPlikuObrazka_FRM, 2);

  zmienna := CzytajWartosc(ActualFile, $1E, 2);
  if zmienna = $FFFF then
    ComboBox_Scripts.ItemIndex := 0
  else
    ComboBox_Scripts.ItemIndex := CzytajWartosc(ActualFile, $1E, 2) + 1;

  item_type := CzytajWartosc(ActualFile, $23, 1);
  PageControl1.TabIndex := item_type;

  if item_type = 0 then
  begin
    TabSheetArmor.TabVisible := True;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;
  end;

  if item_type = 1 then
  begin
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := True;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;
  end;

  if item_type = 2 then
  begin
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := True;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;
  end;

  if item_type = 3 then
  begin
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := True;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;
  end;

  if item_type = 4 then
  begin
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := True;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;
  end;

  if item_type = 5 then
  begin
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := True;
    TabSheetKey.TabVisible := False;
  end;

  if item_type = 6 then
  begin
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := True;
  end;
end;

procedure TForm_Main.BitBtnSaveClick(Sender: TObject);
begin
  Cursor := crHourGlass;
  Zapisz(ActualFile);
  if item_type = 4 then
    Lista_ammo; // item_type=4 --> ammo
  Cursor := crDefault;
  BitBtnSave.Enabled := False;
  BitBtnSave.Visible := False;

  BitBtnCancel.Enabled := False;
  BitBtnCancel.Visible := False;

  Save1.Enabled := False;

  ListViewFiles.Enabled := True;

  New1.Enabled := True;
  Ustawienia1.Enabled := True;
  Ustawienia2.Enabled := True;
  Help1.Enabled := True;

  Image1.Update;
  Image2.Update;

  ListViewFiles.SetFocus;
end;

Procedure TForm_Main.Czytaj_Ammo(ActualFile: String);
begin
  ComboBoxCaliberType.ItemIndex := CzytajWartosc(ActualFile, $39, 4); // $39   57d
  EditAmmoInMag.Text := IntToStr(CzytajWartosc(ActualFile, $3D, 4)); // $3D   61d
  EditACmod.Text := IntToStr(CzytajWartosc(ActualFile, $41, 4)); // $41   65d
  EditDRmod.Text := IntToStr(CzytajWartosc(ActualFile, $45, 4)); // $45   69d
  EditDmgmodA.Text := IntToStr(CzytajWartosc(ActualFile, $49, 4)); // $49   73d
  EditDmgmodB.Text := IntToStr(CzytajWartosc(ActualFile, $4D, 4)); // $4D   77d
  {
    ZapiszWartosc(nazwa_pliku,20,1,intToStr(160));
    ZapiszWartosc(nazwa_pliku,23,1,intToStr(8));
    ZapiszWartosc(nazwa_pliku,26,1,intToStr(160));
    ZapiszWartosc(nazwa_pliku,28,1,intToStr(255));
    ZapiszWartosc(nazwa_pliku,29,1,intToStr(255));
    ZapiszWartosc(nazwa_pliku,30,1,intToStr(255));
    ZapiszWartosc(nazwa_pliku,31,1,intToStr(255));
    ZapiszWartosc(nazwa_pliku,35,1,intToStr(4)); {ammo=4 }
  { ZapiszWartosc(nazwa_pliku,39,1,intToStr(1));
    ZapiszWartosc(nazwa_pliku,43,1,intToStr(1));
    ZapiszWartosc(nazwa_pliku,47,1,intToStr(1));{waga - mapper nadaje tu wartosc 10 }
  { ZapiszWartosc(nazwa_pliku,52,1,intToStr(7));
    ZapiszWartosc(nazwa_pliku,56,1,intToStr(48));
    ZapiszWartosc(nazwa_pliku,64,1,intToStr(20));{ilosc amunicji w magazynku - domyslnie 20 }
  { ZapiszWartosc(nazwa_pliku,76,1,intToStr(1));
    ZapiszWartosc(nazwa_pliku,80,1,intToStr(1));
  }
end;

Procedure TForm_Main.Czytaj_Armor(ActualFile: String);
var
  isPerkFO2: Boolean; // 22.11.2019: AI armor priority
begin
  isPerkFO2 := False; // 22.11.2019: AI armor priority

  EditArmorClass.Text := IntToStr(CzytajWartosc(ActualFile, $39, 4));
  EditDRnormal.Text := IntToStr(CzytajWartosc(ActualFile, $3D, 4));
  EditDRlaser.Text := IntToStr(CzytajWartosc(ActualFile, $41, 4));
  EditDRfire.Text := IntToStr(CzytajWartosc(ActualFile, $45, 4));
  EditDRplasma.Text := IntToStr(CzytajWartosc(ActualFile, $49, 4));
  EditDRelectrical.Text := IntToStr(CzytajWartosc(ActualFile, $4D, 4));
  EditDREMP.Text := IntToStr(CzytajWartosc(ActualFile, $51, 4));
  EditDRexplosion.Text := IntToStr(CzytajWartosc(ActualFile, $55, 4));

  EditDTnormal.Text := IntToStr(CzytajWartosc(ActualFile, $59, 4));
  EditDTlaser.Text := IntToStr(CzytajWartosc(ActualFile, $5D, 4));
  EditDTfire.Text := IntToStr(CzytajWartosc(ActualFile, $61, 4));
  EditDTplasma.Text := IntToStr(CzytajWartosc(ActualFile, $65, 4));
  EditDTelectrical.Text := IntToStr(CzytajWartosc(ActualFile, $69, 4));
  EditDTEMP.Text := IntToStr(CzytajWartosc(ActualFile, $6D, 4));
  EditDTexplosion.Text := IntToStr(CzytajWartosc(ActualFile, $71, 4));

  { Perk }
  if FO1_active = False then
  begin
    if (CzytajWartosc(ActualFile, $75, 2) = $FFFF) and (CzytajWartosc(ActualFile, $77, 2) = $FFFF) then
      ComboBox_Armor_Perk.ItemIndex := 119
    else
    begin
      ComboBox_Armor_Perk.ItemIndex := CzytajWartosc(ActualFile, $77, 2);
      isPerkFO2 := True;
    end;
  end;
  if FO1_active = True then
  begin
    isPerkFO2 := False; // 22.11.2019: dla FO1 nie ma byc obliczen AI weapon priority
    if (CzytajWartosc(ActualFile, $75, 2) = $FFFF) and (CzytajWartosc(ActualFile, $77, 2) = $FFFF) then
      ComboBox_Armor_Perk.ItemIndex := 64
    else
      ComboBox_Armor_Perk.ItemIndex := CzytajWartosc(ActualFile, $77, 2);
  end;
  { end Perk }

  //
  // Label_AI_armor_priority: 22.11.2019
  // AI armor priority = all DT values + all DR values + AC
  if isPerkFO2 then
    Label_AI_armor_priority.Caption := IntToStr(1 * (StrToInt(EditArmorClass.Text) + StrToInt(EditDRnormal.Text) + StrToInt(EditDRlaser.Text) + StrToInt(EditDRfire.Text) + StrToInt(EditDRplasma.Text)
      + StrToInt(EditDRelectrical.Text) + StrToInt(EditDREMP.Text) + StrToInt(EditDRexplosion.Text) +

      StrToInt(EditDTnormal.Text) + StrToInt(EditDTlaser.Text) + StrToInt(EditDTfire.Text) + StrToInt(EditDTplasma.Text) + StrToInt(EditDTelectrical.Text) + StrToInt(EditDTEMP.Text) +
      StrToInt(EditDTexplosion.Text)))
  else
    Label_AI_armor_priority.Caption := IntToStr(StrToInt(EditArmorClass.Text) + StrToInt(EditDRnormal.Text) + StrToInt(EditDRlaser.Text) + StrToInt(EditDRfire.Text) + StrToInt(EditDRplasma.Text) +
      StrToInt(EditDRelectrical.Text) + StrToInt(EditDREMP.Text) + StrToInt(EditDRexplosion.Text) +

      StrToInt(EditDTnormal.Text) + StrToInt(EditDTlaser.Text) + StrToInt(EditDTfire.Text) + StrToInt(EditDTplasma.Text) + StrToInt(EditDTelectrical.Text) + StrToInt(EditDTEMP.Text) +
      StrToInt(EditDTexplosion.Text));

  // odczytywanie z pliku wygladu postaci w pancerzu
  ComboBox1.ItemIndex := CzytajWartosc(ActualFile, $7C, 1);
  ComboBox2.ItemIndex := CzytajWartosc(ActualFile, $80, 1);

  Show_Frm(NazwaPlikuObrazka_FRM, 3);
  Show_Frm(NazwaPlikuObrazka_FRM, 4);
end;

Procedure TForm_Main.Czytaj_Weapon(ActualFile: String);
var
  zmienna1: Integer;
  iter: Byte;
  ammo_id: Integer;
  isPerk: Boolean; // 22.11.2019: AI weapon priority
begin
  isPerk := False; // 22.11.2019: AI weapon priority

  FLAG_dec := CzytajWartosc(ActualFile, $18, 4);
  FLAG_hex_string := IntToHex(FLAG_dec, 8);

  ComboBoxATmode2.ItemIndex := StrToInt(FLAG_hex_string[7]);
  ComboBoxATmode1.ItemIndex := StrToInt(FLAG_hex_string[8]);

  case FLAG_hex_string[6] of
    '0':
      begin
        CheckBox_1Hand.Checked := True;
        CheckBox_2Hand.Checked := False;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := False;
      end;
    '1':
      begin
        CheckBox_1Hand.Checked := True;
        CheckBox_2Hand.Checked := False;
        CheckBox_BigGun.Checked := True;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := False;
      end;
    '2':
      begin
        CheckBox_1Hand.Checked := False;
        CheckBox_2Hand.Checked := True;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := False;
      end;
    '3':
      begin
        CheckBox_1Hand.Checked := False;
        CheckBox_2Hand.Checked := True;
        CheckBox_BigGun.Checked := True;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := False;
      end;
    '4':
      begin
        CheckBox_1Hand.Checked := True;
        CheckBox_2Hand.Checked := False;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := True;
        CheckBox_Use.Checked := False;
      end;

    // '5': begin
    // CheckBox_1Hand.Checked:=True;
    // CheckBox_2Hand.Checked:=False;
    // CheckBox_BigGun.Checked:=True;
    // CheckBox_Energy.Checked:=True;
    // CheckBox_Use.Checked:=False;
    // end;

    '6':
      begin
        CheckBox_1Hand.Checked := False;
        CheckBox_2Hand.Checked := True;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := True;
        CheckBox_Use.Checked := False;
      end;

    '8':
      begin
        CheckBox_1Hand.Checked := True;
        CheckBox_2Hand.Checked := False;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := True;
      end;
    '9':
      begin
        CheckBox_1Hand.Checked := True;
        CheckBox_2Hand.Checked := False;
        CheckBox_BigGun.Checked := True;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := True;
      end;
    'A':
      begin
        CheckBox_1Hand.Checked := False;
        CheckBox_2Hand.Checked := True;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := True;
      end;
    'B':
      begin
        CheckBox_1Hand.Checked := False;
        CheckBox_2Hand.Checked := True;
        CheckBox_BigGun.Checked := True;
        CheckBox_Energy.Checked := False;
        CheckBox_Use.Checked := True;
      end;

    'C':
      begin
        CheckBox_1Hand.Checked := True;
        CheckBox_2Hand.Checked := False;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := True;
        CheckBox_Use.Checked := True;
      end;

    'E':
      begin
        CheckBox_1Hand.Checked := False;
        CheckBox_2Hand.Checked := True;
        CheckBox_BigGun.Checked := False;
        CheckBox_Energy.Checked := True;
        CheckBox_Use.Checked := True;
      end;
  end;

  ComboBoxHoldFrame.ItemIndex := CzytajWartosc(ActualFile, $39, 4);

  EditMinDmg.Text := IntToStr(CzytajWartosc(ActualFile, $3D, 4));
  EditMaxDmg.Text := IntToStr(CzytajWartosc(ActualFile, $41, 4));
  ComboBoxDmgType.ItemIndex := CzytajWartosc(ActualFile, $45, 4);
  EditRangeMode1.Text := IntToStr(CzytajWartosc(ActualFile, $49, 4));
  EditRangeMode2.Text := IntToStr(CzytajWartosc(ActualFile, $4D, 4));

  if (CzytajWartosc(ActualFile, $51, 2) = $FFFF) and (CzytajWartosc(ActualFile, $53, 2) = $FFFF) then
    ComboBoxFiringFrame.ItemIndex := 0
  else
    ComboBoxFiringFrame.ItemIndex := CzytajWartosc(ActualFile, $53, 2);

  EditMinStrenght.Text := IntToStr(CzytajWartosc(ActualFile, $55, 4));

  EditAPmode1.Text := IntToStr(CzytajWartosc(ActualFile, $59, 4));
  EditAPmode2.Text := IntToStr(CzytajWartosc(ActualFile, $5D, 4));

  // EditCriticalFail.Text:=IntToStr(CzytajWartosc(ActualFile,$61,4));

  ComboBox_CriticalFail.ItemIndex := CzytajWartosc(ActualFile, $61, 4);

  { Perk }
  if FO1_active = False then
  begin
    if (CzytajWartosc(ActualFile, $65, 2) = $FFFF) and (CzytajWartosc(ActualFile, $67, 2) = $FFFF) then
      ComboBox_Perk.ItemIndex := 119
    else
    begin
      ComboBox_Perk.ItemIndex := CzytajWartosc(ActualFile, $67, 2);
      isPerk := True; // 22.11.2019: jesli jest perk to mnoznik dla AI weapon priority *5
    end;
  end;
  if FO1_active = True then
  begin
    isPerk := False; // 22.11.2019: dla FO1 nie ma byc obliczen AI weapon priority
    if (CzytajWartosc(ActualFile, $65, 2) = $FFFF) and (CzytajWartosc(ActualFile, $67, 2) = $FFFF) then
      ComboBox_Perk.ItemIndex := 64
    else
      ComboBox_Perk.ItemIndex := CzytajWartosc(ActualFile, $67, 2);
  end;
  { end Perk }

  EditBurstRound.Text := IntToStr(CzytajWartosc(ActualFile, $69, 4));
  ComboBoxAmmoType.ItemIndex := CzytajWartosc(ActualFile, $6D, 4);

  zmienna1 := CzytajWartosc(ActualFile, $71, 4);

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    ile_ammo := program_INI.ReadInteger('Main', 'ile_ammo', 25);
    // ile_ammo:=StrToInt(Readini(f2wedit_ini,'Main','ile_ammo'));
  finally
    program_INI.Free;
  end;

  for iter := 0 to ile_ammo do
  begin
    program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
    program_INI.AutoSave := True;
    try
      ammo_id := program_INI.ReadInteger('Ammo' + IntToStr(iter), 'ammo_id', 0);
    finally
      program_INI.Free;
    end;

    if ammo_id = zmienna1 then
    begin
      ComboBoxDefaultAmmo.ItemIndex := iter;
      Break;
    end;
  end;

  EditAmmoCapacity.Text := IntToStr(CzytajWartosc(ActualFile, $75, 4));

  ComboBox_FireSoundID.ItemIndex := CzytajWartosc(ActualFile, $79, 1) - 32;
  if CzytajWartosc(ActualFile, $79, 1) = 0 then
    ComboBox_FireSoundID.ItemIndex := 0;

  // Label_AI_weapon_priority: 22.11.2019
  // AI weapon priority = (max dmg - min dmg) / 2, if the weapon has any perk, priority *= 5
  if isPerk then
    Label_AI_weapon_priority.Caption := IntToStr(5 * ((StrToInt(EditMaxDmg.Text) - StrToInt(EditMinDmg.Text)) div 2))
  else
    Label_AI_weapon_priority.Caption := IntToStr((StrToInt(EditMaxDmg.Text) - StrToInt(EditMinDmg.Text)) div 2);

end;

Procedure TForm_Main.Czytaj_Drug(ActualFile: String);
begin
  if FO1_active = False then
  begin
    if (CzytajWartosc(ActualFile, $75, 2) = $FFFF) and (CzytajWartosc(ActualFile, $77, 2) = $FFFF) then
      ComboBox_WD_effect.ItemIndex := 119
    else
      ComboBox_WD_effect.ItemIndex := CzytajWartosc(ActualFile, $77, 2);
  end;
  if FO1_active = True then
  begin
    if (CzytajWartosc(ActualFile, $75, 2) = $FFFF) and (CzytajWartosc(ActualFile, $77, 2) = $FFFF) then
      ComboBox_WD_effect.ItemIndex := 64
    else
      ComboBox_WD_effect.ItemIndex := CzytajWartosc(ActualFile, $77, 2);
  end;

  if CzytajWartosc(ActualFile, $39, 4) >= 38 then
    ComboBox_Stat1.ItemIndex := 0
  else
    ComboBox_Stat1.ItemIndex := CzytajWartosc(ActualFile, $39, 4) + 2;

  if CzytajWartosc(ActualFile, $3D, 4) >= 38 then
    ComboBox_Stat2.ItemIndex := 0
  else
    ComboBox_Stat2.ItemIndex := CzytajWartosc(ActualFile, $3D, 4) + 1;

  if CzytajWartosc(ActualFile, $41, 4) >= 38 then
    ComboBox_Stat3.ItemIndex := 0
  else
    ComboBox_Stat3.ItemIndex := CzytajWartosc(ActualFile, $41, 4) + 1;

  Edit_st1_imm.Text := IntToStr(CzytajWartosc(ActualFile, $45, 4));
  Edit_st2_imm.Text := IntToStr(CzytajWartosc(ActualFile, $49, 4));
  Edit_st3_imm.Text := IntToStr(CzytajWartosc(ActualFile, $4D, 4));

  Edit_st1_mid.Text := IntToStr(CzytajWartosc(ActualFile, $55, 4));
  Edit_st2_mid.Text := IntToStr(CzytajWartosc(ActualFile, $59, 4));
  Edit_st3_mid.Text := IntToStr(CzytajWartosc(ActualFile, $5D, 4));

  Edit_st1_long.Text := IntToStr(CzytajWartosc(ActualFile, $65, 4));
  Edit_st2_long.Text := IntToStr(CzytajWartosc(ActualFile, $69, 4));
  Edit_st3_long.Text := IntToStr(CzytajWartosc(ActualFile, $6D, 4));

  Edit_mid_begin.Text := IntToStr(CzytajWartosc(ActualFile, $51, 4));
  Edit_long_begin.Text := IntToStr(CzytajWartosc(ActualFile, $61, 4));

  Edit_addict_begin.Text := IntToStr(CzytajWartosc(ActualFile, $79, 4));
  Edit_addict_rate.Text := IntToStr(CzytajWartosc(ActualFile, $74, 1));
end;

Procedure TForm_Main.Czytaj_Container(ActualFile: String);
var
  Cont_FLAG_dec: Integer; // container flags
  Cont_FLAG_hex_string: String[8];
begin
  Edit_max_size.Text := IntToStr(CzytajWartosc(ActualFile, $39, 4));

  FLAG_dec := CzytajWartosc(ActualFile, $18, 4);
  FLAG_hex_string := IntToHex(FLAG_dec, 8);

  case FLAG_hex_string[5] of
    '0':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '1':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '2':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '3':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '4':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '5':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '6':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '7':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := False;
      end;
    '8':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := True;
      end;
    '9':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := True;
      end;
    'A':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := True;
      end;
    'B':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := False;
        CheckBoxPickup_Cont.Checked := True;
      end;
    'C':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := True;
      end;
    'D':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := False;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := True;
      end;
    'E':
      begin
        CheckBoxUseOn_Cont.Checked := False;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := True;
      end;
    'F':
      begin
        CheckBoxUseOn_Cont.Checked := True;
        CheckBoxLook_Cont.Checked := True;
        CheckBoxTalk_Cont.Checked := True;
        CheckBoxPickup_Cont.Checked := True;
      end;
  end;

  case FLAG_hex_string[6] of
    '0':
      begin
        CheckBoxUse_Cont.Checked := False;
      end;
    '8':
      begin
        CheckBoxUse_Cont.Checked := True;
      end;
  end;

  Cont_FLAG_dec := CzytajWartosc(ActualFile, $3D, 4);
  Cont_FLAG_hex_string := IntToHex(Cont_FLAG_dec, 8);
  // ShowMessage('Czytam: ' + Cont_FLAG_hex_string[8]);
  case Cont_FLAG_hex_string[8] of
    '0':
      begin
        CheckBoxCantPickup_Cont.Checked := False;
        CheckBoxMagicHands_Cont.Checked := False;
      end;
    '1':
      begin
        CheckBoxCantPickup_Cont.Checked := True;
        CheckBoxMagicHands_Cont.Checked := False;
      end;
    '8':
      begin
        CheckBoxCantPickup_Cont.Checked := False;
        CheckBoxMagicHands_Cont.Checked := True;
      end;
    '9':
      begin
        CheckBoxCantPickup_Cont.Checked := True;
        CheckBoxMagicHands_Cont.Checked := True;
      end;
  end;
end;

Procedure TForm_Main.Czytaj_Misc(ActualFile: String);
begin
  EditPowerPID_Misc.Text := IntToStr(CzytajWartosc(ActualFile, $39, 4));
  EditPowerType_misc.Text := IntToStr(CzytajWartosc(ActualFile, $3D, 4));

  EditCharges_Misc.Text := IntToStr(CzytajWartosc(ActualFile, $41, 4));

  // ComboBox_PowerType.ItemIndex:=CzytajWartosc(ActualFile,$3D,4);
  // ComboBox_PowerPID.ItemIndex:=CzytajWartosc(ActualFile,$39,4)-28;  //???

  FLAG_dec := CzytajWartosc(ActualFile, $18, 4);
  FLAG_hex_string := IntToHex(FLAG_dec, 8);

  case FLAG_hex_string[5] of
    '0':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '1':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '2':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '3':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '4':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '5':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '6':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '7':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := False;
      end;
    '8':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := True;
      end;
    '9':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := True;
      end;
    'A':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := True;
      end;
    'B':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := False;
        CheckBoxPickup_Misc.Checked := True;
      end;
    'C':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := True;
      end;
    'D':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := False;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := True;
      end;
    'E':
      begin
        CheckBoxUseOn_Misc.Checked := False;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := True;
      end;
    'F':
      begin
        CheckBoxUseOn_Misc.Checked := True;
        CheckBoxLook_Misc.Checked := True;
        CheckBoxTalk_Misc.Checked := True;
        CheckBoxPickup_Misc.Checked := True;
      end;
  end;

  case FLAG_hex_string[6] of
    '0':
      begin
        CheckBoxUse_Misc.Checked := False;
      end;
    '8':
      begin
        CheckBoxUse_Misc.Checked := True;
      end;
  end;
end;

Procedure TForm_Main.Czytaj_Key(ActualFile: String);
begin
  FLAG_dec := CzytajWartosc(ActualFile, $18, 4);
  FLAG_hex_string := IntToHex(FLAG_dec, 8);

  case FLAG_hex_string[5] of
    '0':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := False;
      end;
    '1':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := False;
      end;
    '2':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := False;
      end;
    '3':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := False;
      end;
    '4':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := False;
      end;
    '5':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := False;
      end;
    '6':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := False;
      end;
    '7':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := False;
      end;
    '8':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := True;
      end;
    '9':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := True;
      end;
    'A':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := True;
      end;
    'B':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := False;
        CheckBoxPickup_Key.Checked := True;
      end;
    'C':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := True;
      end;
    'D':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := False;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := True;
      end;
    'E':
      begin
        CheckBoxUseOn_Key.Checked := False;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := True;
      end;
    'F':
      begin
        CheckBoxUseOn_Key.Checked := True;
        CheckBoxLook_Key.Checked := True;
        CheckBoxTalk_Key.Checked := True;
        CheckBoxPickup_Key.Checked := True;
      end;
  end;

  case FLAG_hex_string[6] of
    '0':
      begin
        CheckBoxUse_Key.Checked := False;
      end;
    '8':
      begin
        CheckBoxUse_Key.Checked := True;
      end;
  end;
end;

{ Procedure TForm_Main.Wypakowuj_plik_FRM(MainPath,path,nazwa_pliku:String);         // zastosowanie ma tylko dla FRM podczas wyboru wygladu posatci w pancerzu, zeby sie program nie wywalał jak w Combo jest jakas nazwa a podczas jej wyboru okazuje sie ze pliku nie ma np jak Mega Modzie 2.33
  begin
  repeat
  if nazwa_pliku[length(nazwa_pliku)]=' ' then Delete(nazwa_pliku,length(nazwa_pliku),1);
  until nazwa_pliku[length(nazwa_pliku)]<>' ';


  if not FileExists(mainPath+Path+nazwa_pliku) then
  begin
  if znajdz_plik(plik_patch000_dat,path+nazwa_pliku)<>0 then wypakuj_plik(plik_patch000_dat,path+nazwa_pliku,IntToStr(plik_z_dat.unpackedsize),IntToStr(plik_z_dat.packedsize),IntToStr(plik_z_dat.position),plik_z_dat.compresed,MainPath+Path)
  else if znajdz_plik(F2Folder+'\master.dat',path+nazwa_pliku)<>0 then wypakuj_plik(F2Folder+'\master.dat',path+nazwa_pliku,IntToStr(plik_z_dat.unpackedsize),IntToStr(plik_z_dat.packedsize),IntToStr(plik_z_dat.position),plik_z_dat.compresed,MainPath+Path) else
  begin
  ShowMessage('File not exists and Can not unpack file "'+path+nazwa_pliku+ '" from master.dat. You can continue your work.');
  //        halt;          // tu własnie wyłączona komenda zeby sie program nie wywalal na wypadek braku pliki i braku mozliwosci jego wypakowania
  end;
  end;
  end;
}

Procedure TForm_Main.Wypakowuj_plik(MainPath, path, nazwa_pliku: String);
begin
  Wypakowuj_plik_boolean := True;

  repeat
    if nazwa_pliku[Length(nazwa_pliku)] = ' ' then
      Delete(nazwa_pliku, Length(nazwa_pliku), 1);
  until nazwa_pliku[Length(nazwa_pliku)] <> ' ';

  if FO1_active = False then
  begin
    if not FileExists(MainPath + path + nazwa_pliku) then
    begin
      if znajdz_plik(plik_patch000_dat, path + nazwa_pliku) <> 0 then
        wypakuj_plik(plik_patch000_dat, path + nazwa_pliku, IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed, MainPath + path)
      else if znajdz_plik(plik_master_dat, path + nazwa_pliku) <> 0 then
        wypakuj_plik(plik_master_dat, path + nazwa_pliku, IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed, MainPath + path)
      else
      begin
        ShowMessage('Can not unpack file "' + path + nazwa_pliku + '" from FO2 master.dat');
        Wypakowuj_plik_boolean := False;
      end;
    end;
  end;
  if FO1_active = True then
  begin
    if not FileExists(MainPath + path + nazwa_pliku) then
    begin
      WypakujFO1(plik_master_dat, path + nazwa_pliku);
    end;
  end;
end;

procedure TForm_Main.ShowSelected(Item: TListItem);
// var tekst:String;

begin
  if Assigned(Item) then
  begin
    if Item.Caption <> ActualFile then
    begin
      ActualFile := F2Folder + sciezka_do_plikow_pro_items + Item.Caption;

      if not FileExists(ActualFile) then
      begin
        // ShowMessage('Item.Caption: '+Item.Caption);
        Wypakowuj_plik(F2Folder + '\data\', 'proto\items\', Item.Caption);

        if Wypakowuj_plik_boolean = True then
        begin
          BitBtn_EDIT.Visible := True;

          All_components_Visible;
          Image1.Repaint;
          Image2.Repaint;

          ActualIndex := ListViewFiles.ItemIndex;
          UstawAtrybutPliku(ActualFile, $00000020); { ustawia atrybut archive dla pliku pro }
          Czytaj_BasicAttributes(ActualFile);

          if item_type = 0 then
            Czytaj_Armor(ActualFile); { armor attributes }
          if item_type = 1 then
            Czytaj_Container(ActualFile); { container attributes }
          if item_type = 2 then
            Czytaj_Drug(ActualFile); { drug attributes }
          if item_type = 3 then
            Czytaj_Weapon(ActualFile); { weapon attributes }
          if item_type = 4 then
            Czytaj_Ammo(ActualFile); { ammo attributes }
          if item_type = 5 then
            Czytaj_Misc(ActualFile); { misc attributes }
          if item_type = 6 then
            Czytaj_Key(ActualFile); { Key attributes }

          // if use_master_dat=false then
          if use_master_dat = True then
          begin
            UstawAtrybutPliku(ActualFile, $00000020); { ustawia atrybut archive dla pliku pro }
            DeleteFile(ActualFile); // bo plik był wypakowany tylko do oglądania a nie edycji (a nie istaniał)
            // jeszcze instrukcje do kasowania niepotrzebnych obrazków!!!!
          end;
          { else
            if ReadOnlyAttr='1' then
            begin
            UstawAtrybutPliku(ActualFile,$00000001); {ustawia atrybut readonly dla pliku pro }

          { StatusBar1.Panels[0].Text:=Application.Title+' v.'+wersja;
            StatusBar1.Panels[1].Text:='Files *.pro have ReadOnly attribute';
            StatusBar1.Update;
            end;
          }

          // wyłączenie kontrolek żeby nie mozna było edytowac pliku podczas View - plik fizycznie wówczas nie istnieje i wystąpiłby błąd
          BitBtnSave.Visible := False; // wyłączenie kontrolki "Save" bo włączy się gdy będzie próba edycji a tak jest niepotrzebna i ładniej to wygląda
          BitBtnCancel.Visible := False;
          PageControl1.Enabled := False;
          Edit_item_name.Enabled := False;
          Editor.Enabled := False;
          Edit_ItemID.Enabled := False;
          Edit_ItemSize.Enabled := False;

          EditWeight.Enabled := False;
          EditPrice.Enabled := False;
          ComboBox_Material_Type.Enabled := False;
          ComboBox_Scripts.Enabled := False;
          ComboBoxInventoryFrame.Enabled := False;
          ComboBoxGroundFrame.Enabled := False;

          with PageControl1 do
          begin
            // zakładka Weapon - start
            ComboBox_CriticalFail.Enabled := False;
            ComboBox_FireSoundID.Enabled := False;
            EditMinStrenght.Enabled := False;
            ComboBox_Perk.Enabled := False;
            ComboBoxHoldFrame.Enabled := False;
            // CheckBox_Use.Enabled:=false;  // nie używany w programie !!!
            CheckBox_BigGun.Enabled := False;
            CheckBox_2Hand.Enabled := False;
            CheckBox_1Hand.Enabled := False;
            CheckBox_Energy.Enabled := False;
            ComboBoxDmgType.Enabled := False;
            ComboBoxFiringFrame.Enabled := False;
            ComboBoxATmode1.Enabled := False;
            ComboBoxATmode2.Enabled := False;
            EditAPmode1.Enabled := False;
            EditAPmode2.Enabled := False;
            EditMaxDmg.Enabled := False;
            EditMinDmg.Enabled := False;
            EditRangeMode1.Enabled := False;
            EditRangeMode2.Enabled := False;
            ComboBoxAmmoType.Enabled := False;
            ComboBoxDefaultAmmo.Enabled := False;
            EditAmmoCapacity.Enabled := False;
            EditBurstRound.Enabled := False;
            // zakładka Weapon - end

            // zakładka pancerzy - start
            ComboBox_Armor_Perk.Enabled := False;
            ComboBox1.Enabled := False;
            ComboBox2.Enabled := False;
            EditArmorClass.Enabled := False;
            EditDRelectrical.Enabled := False;
            EditDREMP.Enabled := False;
            EditDRexplosion.Enabled := False;
            EditDRfire.Enabled := False;
            EditDRlaser.Enabled := False;
            EditDRnormal.Enabled := False;
            EditDRplasma.Enabled := False;
            EditDTelectrical.Enabled := False;
            EditDTEMP.Enabled := False;
            EditDTexplosion.Enabled := False;
            EditDTfire.Enabled := False;
            EditDTlaser.Enabled := False;
            EditDTnormal.Enabled := False;
            EditDTplasma.Enabled := False;
            // zakładka pancerzy - end

            // zakładka amunicji - start
            ComboBoxCaliberType.Enabled := False;
            EditACmod.Enabled := False;
            EditAmmoInMag.Enabled := False;
            EditDmgmodA.Enabled := False;
            EditDmgmodB.Enabled := False;
            EditDRmod.Enabled := False;
            // zakładka amunicji - end

            // zakładka container - start
            CheckBoxCantPickup_Cont.Enabled := False;
            CheckBoxLook_Cont.Enabled := False;
            CheckBoxMagicHands_Cont.Enabled := False;
            CheckBoxPickup_Cont.Enabled := False;
            CheckBoxTalk_Cont.Enabled := False;
            CheckBoxUse_Cont.Enabled := False;
            CheckBoxUseOn_Cont.Enabled := False;
            Edit_max_size.Enabled := False;
            // zakładka container - end

            // zakładka Drugs - start
            ComboBox_Stat1.Enabled := False;
            ComboBox_Stat2.Enabled := False;
            ComboBox_Stat3.Enabled := False;
            ComboBox_WD_effect.Enabled := False;
            Edit_addict_begin.Enabled := False;
            Edit_addict_rate.Enabled := False;
            Edit_long_begin.Enabled := False;
            Edit_mid_begin.Enabled := False;
            Edit_st1_imm.Enabled := False;
            Edit_st1_long.Enabled := False;
            Edit_st1_mid.Enabled := False;
            Edit_st2_imm.Enabled := False;
            Edit_st2_long.Enabled := False;
            Edit_st2_mid.Enabled := False;
            Edit_st3_imm.Enabled := False;
            Edit_st3_long.Enabled := False;
            Edit_st3_mid.Enabled := False;
            // zakładka Drugs - end

            // zakładka Misc - start
            CheckBoxLook_Misc.Enabled := False;
            CheckBoxPickup_Misc.Enabled := False;
            CheckBoxTalk_Misc.Enabled := False;
            CheckBoxUse_Misc.Enabled := False;
            CheckBoxUseOn_Misc.Enabled := False;
            EditCharges_Misc.Enabled := False;
            EditPowerPID_Misc.Enabled := False;
            EditPowerType_misc.Enabled := False;
            // zakładka Misc - end

            // zakładka Key - start
            CheckBoxLook_Key.Enabled := False;
            CheckBoxPickup_Key.Enabled := False;
            CheckBoxTalk_Key.Enabled := False;
            CheckBoxUse_Key.Enabled := False;
            CheckBoxUseOn_Key.Enabled := False;
            // zakładka Key - end

          end;
        end
        else // gdy Wypakowuj_plik_boolean = False
        begin
          All_components_Not_Visible;
          TabSheetArmor.TabVisible := False;
          TabSheetContainer.TabVisible := False;
          TabSheetDrug.TabVisible := False;
          TabSheetWeapon.TabVisible := False;
          TabSheetAmmo.TabVisible := False;
          TabSheetMisc.TabVisible := False;
          TabSheetKey.TabVisible := False;

          EditWeight.Visible := False;
          EditPrice.Visible := False;
          StaticTextWeight.Visible := False;
          StaticTextPrice.Visible := False;

          BitBtnSave.Visible := False;
          BitBtnCancel.Visible := False;

          Edit_item_name.Text := '                                  PROTO FILE NOT FOUND';
          Editor.Lines.Text := ('Nothing found');
          Editor.Enabled := False;
          Edit_item_name.Enabled := False;

          Edit_ItemID.Visible := False;
          Edit_ItemSize.Visible := False;

        end;
      end;

      if FileExists(ActualFile) then
      begin
        // ShowMessage('plik istnieje');
        All_components_Visible;
        Image1.Repaint;
        Image2.Repaint;

        ActualIndex := ListViewFiles.ItemIndex;
        UstawAtrybutPliku(ActualFile, $00000020); { ustawia atrybut archive dla pliku pro }
        Czytaj_BasicAttributes(ActualFile);

        if item_type = 0 then
          Czytaj_Armor(ActualFile); { armor attributes }
        if item_type = 1 then
          Czytaj_Container(ActualFile); { container attributes }
        if item_type = 2 then
          Czytaj_Drug(ActualFile); { drug attributes }
        if item_type = 3 then
          Czytaj_Weapon(ActualFile); { weapon attributes }
        if item_type = 4 then
          Czytaj_Ammo(ActualFile); { ammo attributes }
        if item_type = 5 then
          Czytaj_Misc(ActualFile); { misc attributes }
        if item_type = 6 then
          Czytaj_Key(ActualFile); { Key attributes }

        if ReadOnlyAttr = '1' then
        begin
          UstawAtrybutPliku(ActualFile, $00000001); { ustawia atrybut readonly dla pliku pro }

          StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
          StatusBar1.Panels[1].Text := 'Files *.pro have ReadOnly attribute';
          StatusBar1.Update;
        end
        else
        begin
          UstawAtrybutPliku(ActualFile, $00000020); { ustawia atrybut archive dla pliku pro }

          StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
          StatusBar1.Panels[1].Text := 'Files *.pro have Archive attribute';
          StatusBar1.Update;
        end;

        begin
          // włączenie kontrolek żeby mozna było edytowac plik podczas Edit
          BitBtnSave.Visible := False; // wyłączenie kontrolki "Save" bo włączy się gdy będzie próba edycji a tak jest niepotrzebna i ładniej to wygląda
          BitBtnCancel.Visible := False;
          PageControl1.Enabled := True;
          Edit_item_name.Enabled := True;
          Editor.Enabled := True;
          Edit_ItemID.Enabled := True;
          Edit_ItemSize.Enabled := True;

          EditWeight.Enabled := True;
          EditPrice.Enabled := True;
          ComboBox_Material_Type.Enabled := True;
          ComboBox_Scripts.Enabled := True;
          ComboBoxInventoryFrame.Enabled := True;
          ComboBoxGroundFrame.Enabled := True;
          BitBtn_EDIT.Visible := False;

          with PageControl1 do
          begin
            // zakładka Weapon - start
            ComboBox_CriticalFail.Enabled := True;
            ComboBox_FireSoundID.Enabled := True;
            EditMinStrenght.Enabled := True;
            ComboBox_Perk.Enabled := True;
            ComboBoxHoldFrame.Enabled := True;
            // CheckBox_Use.Enabled:=true;  // nie używany w programie !!!
            CheckBox_BigGun.Enabled := True;
            CheckBox_2Hand.Enabled := True;
            CheckBox_1Hand.Enabled := True;
            CheckBox_Energy.Enabled := True;
            ComboBoxDmgType.Enabled := True;
            ComboBoxFiringFrame.Enabled := True;
            ComboBoxATmode1.Enabled := True;
            ComboBoxATmode2.Enabled := True;
            EditAPmode1.Enabled := True;
            EditAPmode2.Enabled := True;
            EditMaxDmg.Enabled := True;
            EditMinDmg.Enabled := True;
            EditRangeMode1.Enabled := True;
            EditRangeMode2.Enabled := True;
            ComboBoxAmmoType.Enabled := True;
            ComboBoxDefaultAmmo.Enabled := True;
            EditAmmoCapacity.Enabled := True;
            EditBurstRound.Enabled := True;
            // zakładka Weapon - end

            // zakładka pancerzy - start
            ComboBox_Armor_Perk.Enabled := True;
            ComboBox1.Enabled := True;
            ComboBox2.Enabled := True;
            EditArmorClass.Enabled := True;
            EditDRelectrical.Enabled := True;
            EditDREMP.Enabled := True;
            EditDRexplosion.Enabled := True;
            EditDRfire.Enabled := True;
            EditDRlaser.Enabled := True;
            EditDRnormal.Enabled := True;
            EditDRplasma.Enabled := True;
            EditDTelectrical.Enabled := True;
            EditDTEMP.Enabled := True;
            EditDTexplosion.Enabled := True;
            EditDTfire.Enabled := True;
            EditDTlaser.Enabled := True;
            EditDTnormal.Enabled := True;
            EditDTplasma.Enabled := True;
            // zakładka pancerzy - end

            // zakładka amunicji - start
            ComboBoxCaliberType.Enabled := True;
            EditACmod.Enabled := True;
            EditAmmoInMag.Enabled := True;
            EditDmgmodA.Enabled := True;
            EditDmgmodB.Enabled := True;
            EditDRmod.Enabled := True;
            // zakładka amunicji - end

            // zakładka container - start
            CheckBoxCantPickup_Cont.Enabled := True;
            CheckBoxLook_Cont.Enabled := True;
            CheckBoxMagicHands_Cont.Enabled := True;
            CheckBoxPickup_Cont.Enabled := True;
            CheckBoxTalk_Cont.Enabled := True;
            CheckBoxUse_Cont.Enabled := True;
            CheckBoxUseOn_Cont.Enabled := True;
            Edit_max_size.Enabled := True;
            // zakładka container - end

            // zakładka Drugs - start
            ComboBox_Stat1.Enabled := True;
            ComboBox_Stat2.Enabled := True;
            ComboBox_Stat3.Enabled := True;
            ComboBox_WD_effect.Enabled := True;
            Edit_addict_begin.Enabled := True;
            Edit_addict_rate.Enabled := True;
            Edit_long_begin.Enabled := True;
            Edit_mid_begin.Enabled := True;
            Edit_st1_imm.Enabled := True;
            Edit_st1_long.Enabled := True;
            Edit_st1_mid.Enabled := True;
            Edit_st2_imm.Enabled := True;
            Edit_st2_long.Enabled := True;
            Edit_st2_mid.Enabled := True;
            Edit_st3_imm.Enabled := True;
            Edit_st3_long.Enabled := True;
            Edit_st3_mid.Enabled := True;
            // zakładka Drugs - end

            // zakładka Misc - start
            CheckBoxLook_Misc.Enabled := True;
            CheckBoxPickup_Misc.Enabled := True;
            CheckBoxTalk_Misc.Enabled := True;
            CheckBoxUse_Misc.Enabled := True;
            CheckBoxUseOn_Misc.Enabled := True;
            EditCharges_Misc.Enabled := True;
            EditPowerPID_Misc.Enabled := True;
            EditPowerType_misc.Enabled := True;
            // zakładka Misc - end

            // zakładka Key - start
            CheckBoxLook_Key.Enabled := True;
            CheckBoxPickup_Key.Enabled := True;
            CheckBoxTalk_Key.Enabled := True;
            CheckBoxUse_Key.Enabled := True;
            CheckBoxUseOn_Key.Enabled := True;
            // zakładka Key - end

          end;

          // koniec

        end;
      end;
    end;
  end
  else
  begin
    ActualFile := '';
  end;
end;

procedure TForm_Main.BitBtn_EDITClick(Sender: TObject);
begin
  // use_master_dat:=true;
  use_master_dat := False;
  ShowSelected(Selected_Item);
  // use_master_dat:=false;
  use_master_dat := True;

  BitBtn_EDIT.Visible := False;
  PageControl1.Visible := True;

  Label26.Visible := True;
  Label31.Visible := True;
  Label9.Visible := True;
  Label_material.Visible := True;
  Label32.Visible := True;

  StaticTextWeight.Visible := True;
  StaticTextPrice.Visible := True;
  StaticText1.Visible := True;
  StaticText2.Visible := True;

  ComboBoxInventoryFrame.Visible := True;
  ComboBoxGroundFrame.Visible := True;
  ComboBox_Material_Type.Visible := True;
  ComboBox_Scripts.Visible := True;

  Edit_ItemID.Visible := True;
  Edit_ItemSize.Visible := True;

  EditWeight.Visible := True;
  EditPrice.Visible := True;

  Editor.Visible := True;
  Image1.Visible := True;
  Image2.Visible := True;

  Image1.Repaint;
  Image2.Repaint;

  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.ListViewFilesSelectItem(Sender: TObject; Item: TListItem; Selected: Boolean);
begin
  if Selected then
  begin
    ShowSelected(Item);
    Selected_Item := Item;

    { // włączenie kontrolek na wypadek poprzedniego wyłączenia za pomoca przycisku View
      Pagecontrol1.Enabled:=true;
      Edit_Item_name.Enabled:=true;
      Editor.Enabled:=true;
      Edit_ItemID.Enabled:=true;
      EditWeight.Enabled:=true;
      EditPrice.Enabled:=true;
      ComboBox_Material_Type.Enabled:=true;
      ComboBox_Scripts.Enabled:=true;
      ComboBoxInventoryFrame.Enabled:=true;
      ComboBoxGroundFrame.Enabled:=true;

      // koniec
    }
    // BitBtn_View_fileClick(Sender);

    Form_Main.Update;
  end
  else
    ShowSelected(nil);
end;

procedure TForm_Main.ComboBoxChange(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.Exit1Click(Sender: TObject);
begin
  Close;
  Application.Terminate;
end;

function GetWindowsLanguage: string;
var
  WinLanguage: array [0 .. 50] of Char;
begin
  VerLanguageName(GetSystemDefaultLangID, WinLanguage, 50);
  Result := StrPas(WinLanguage);
end;

function TForm_Main.GetExeVersion(sFileName: string): string;
var
  VerInfoSize: DWORD;
  VerInfo: pointer;
  VerValueSize: DWORD;
  VerValue: PVSFixedFileInfo;
  Dummy: DWORD;
begin
  VerInfoSize := GetFileVersionInfoSize(PChar(sFileName), Dummy);
  GetMem(VerInfo, VerInfoSize);
  GetFileVersionInfo(PChar(sFileName), 0, VerInfoSize, VerInfo);
  VerQueryValue(VerInfo, '\', pointer(VerValue), VerValueSize);
  with VerValue^ do
  begin
    Result := IntToStr(dwFileVersionMS shr 16);
    Result := Result + '.' + IntToStr(dwFileVersionMS and $FFFF);
    Result := Result + '.' + IntToStr(dwFileVersionLS shr 16);
    Result := Result + '.' + IntToStr(dwFileVersionLS and $FFFF);
  end;
  FreeMem(VerInfo, VerInfoSize);
end;

procedure TForm_Main.FormCreate(Sender: TObject);
// var hM : HDC; // wyłączone uruchomienie jednej instancji programu dla Sduibek 13-06-2013
begin
  { // wyłączone uruchomienie jednej instancji programu dla Sduibek 13-06-2013
    hM:=CreateFileMapping(THANDLE($FFFFFFFF),nil,PAGE_READONLY,0,32,'ApplicationTestMap');
    if GetLastError=ERROR_ALREADY_EXISTS then
    begin
    ShowMessage('Can not execute, because another session of program is running!');
    end;
  }

  begin
    // wyslij emaila o uruchomieniu f2wedita
    if FileExists('f2wedit_updater._') then
    begin
      if FileExists('f2wedit_updater.exe') then
        DeleteFile('f2wedit_updater.exe');
      RenameFile('f2wedit_updater._', 'f2wedit_updater.exe');
    end;

    // ShowMessage(GetWindowsLanguage); //pokazuje język systemowy Windowsa

    All_components_Not_Visible;

    FO1_active := False;
    use_master_dat := True;

    wersja := GetExeVersion('f2wedit.exe');
    Form_Main.Caption := Application.Title + ' v.' + wersja + '';

    Form_Main.Show;
    Form_Main.Update;
    Sleep(100);

    StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
    StatusBar1.Panels[1].Text := 'Loading F2wedit ...';
    StatusBar1.Update;

    if Sprawdzanie_plikow = True then
    begin
      // ShowMessage('sprawdz plik ini po Sprawdzanie_plikow');

      Form_Main.Caption := Application.Title + ' v.' + wersja + '     ' + F2Folder;

      CheckF2weditIni;
      // ShowMessage('sprawdz plik ini po CheckF2weditIni');

      UpdateList;
      // ShowMessage('sprawdz plik ini po UpdateList');

      Lista_ammo; { Wyszukuje pliki *.pro ammo i robi wpisy do *.ini }
      // ShowMessage('sprawdz plik ini po Lista_ammo');

      changed_Background := True;

      with Image5 do
      begin
        Picture := nil;
        Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
        Rct.Top := 0;
        Rct.Left := 0;
        Rct.Right := Width;
        Rct.Bottom := Height;
        Canvas.FillRect(Rct);
        Canvas.Rectangle(0, 0, 215, 147);
      end;

      with Image6 do
      begin
        Picture := nil;
        Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
        Rct.Top := 0;
        Rct.Left := 0;
        Rct.Right := Width;
        Rct.Bottom := Height;
        Canvas.FillRect(Rct);
        Canvas.Rectangle(0, 0, 215, 147);
      end;

      All_components_Visible;

      // ShowMessage('Do skrótu dodano ' + IntToStr(ParamCount) + ' parametrów');
      // ShowMessage('Parametr numer 0, czyli nazwa pliku to: ' + ParamStr(0));
      // ShowMessage('Parametr numer 1 to: ' + ParamStr(1));
      if ParamStr(1) = '-useon' then
        CheckBox_Use.Visible := True;
    end;
  end;
end;

function TForm_Main.Sprawdzanie_plikow: Boolean;
var
  plik_f2weditini: Boolean;
  iniLang: string;
  langSource: string;
begin
  Sprawdzanie_plikow := False;

  plik_f2weditini := True;
  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Checking files...';
  StatusBar1.Update;

  if not FileExists(ExtractFilePath(Application.ExeName) + f2wedit_ini) then
  begin
    If not Assigned(Form_Select_Dat_Files) then
    begin
      Form_Select_Dat_Files := TForm_Select_Dat_Files.Create(nil); // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
      Form_Select_Dat_Files.ShowModal;
    end
    else
    begin
      Form_Select_Dat_Files.Close;
      Form_Select_Dat_Files.Destroy;
      Form_Select_Dat_Files := TForm_Select_Dat_Files.Create(nil); // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
      Form_Select_Dat_Files.ShowModal;
    end;




    // F2Folder := InputBox('Jak masz na imię', 'Podaj imię', '');

    {
      if SelectDirectory('Select Fallout2 directory:','',F2Folder) then
      begin
      program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
      program_INI.AutoSave := True;
      try
      program_INI.WriteString('Main', 'Fallout2_Directory', F2Folder);
      program_INI.WriteString('Main', 'master_dat', plik_master_dat);
      program_INI.WriteString('Main', 'critter_dat', plik_critter_dat);

      ReadOnlyAttr:='1';
      program_INI.WriteString('Main','ReadOnlyAttr',ReadOnlyAttr);
      finally
      program_INI.Free;
      end;
      end
      else
      begin
      Sprawdzanie_plikow:=False;
      ShowMessage('Action canceled');
      Application.Terminate;
      end;
    }

  end;
  // ShowMessage(' zamkniecie okna ustawien plikow');

  // ShowMessage(F2Folder);
  // ShowMessage(plik_master_dat);
  // ShowMessage(plik_critter_dat);

  if FileExists(ExtractFilePath(Application.ExeName) + f2wedit_ini) then
  begin
    plik_f2weditini := True;
    program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
    program_INI.AutoSave := True;
    try
      F2Folder := program_INI.ReadString('Main', 'Fallout2_Directory', '');
      plik_master_dat := program_INI.ReadString('Main', 'master_dat', '');
      plik_critter_dat := program_INI.ReadString('Main', 'critter_dat', '');
      plik_patch000_dat := program_INI.ReadString('Main', 'patch000_dat', '');

      // Uniezaleznienie od plikow EXE gry: jezeli nie ma zapisanego katalogu gry,
      // przyjmij folder z master.dat / critter.dat.
      if (F2Folder = '') and (plik_master_dat <> '') then
        F2Folder := ExcludeTrailingPathDelimiter(ExtractFilePath(plik_master_dat));
      if (F2Folder = '') and (plik_critter_dat <> '') then
        F2Folder := ExcludeTrailingPathDelimiter(ExtractFilePath(plik_critter_dat));


      // Language:
      // - manual: "\english\" / "\german\" / "\russian\"
      // - AUTO:  "AUTO" (prefer fallout2.cfg)
      // - first run: empty -> resolve and persist detected folder
      iniLang := program_INI.ReadString('Main', 'game_language', '');
      game_language := ResolveGameLanguage(iniLang, F2Folder, plik_master_dat, plik_patch000_dat, langSource);
      sciezka_do_pro_item_msg := '\data\text' + game_language + 'game\';
      polish_encoding := program_INI.ReadBool('Main', 'polish_encoding', False);

      // Persist detected language on first run (only when key was empty)
      if Trim(iniLang) = '' then
      begin
        program_INI.WriteString('Main', 'game_language', game_language);
        program_INI.WriteString('Main', 'game_language_source', langSource);
      end
      else if UpperCase(Trim(iniLang)) = 'AUTO' then
      begin
        // keep AUTO, but remember what was resolved (diagnostics)
        program_INI.WriteString('Main', 'game_language_resolved', game_language);
        program_INI.WriteString('Main', 'game_language_source', langSource);
      end;

      ReadOnlyAttr := program_INI.ReadString('Main', 'ReadOnlyAttr', '1');
      if ReadOnlyAttr = '0' then
      begin
        readonly1.Checked := False;
        archive1.Checked := True;
      end
      else
      begin
        readonly1.Checked := True;
        archive1.Checked := False;
      end;

    finally
      program_INI.Free;
    end;

    if (not DirectoryExists(F2Folder)) or (not FileExists(plik_critter_dat)) or (not FileExists(plik_master_dat)) then
    begin
      DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
      Sprawdzanie_plikow := False;
      // halt;
    end
    else
    begin
      if FileExists(F2Folder + '\fallout2.exe') then
      begin
        FO1_active := False;
        CheckBox_Energy.Visible := True;
      end
      else if FileExists(F2Folder + '\falloutw.exe') then
      begin
        FO1_active := True;
        CheckBox_Energy.Visible := False;
        // ShowMessage('FO1');
      end;
    end;
  end;

  if (ReadOnlyAttr <> '1') and (ReadOnlyAttr <> '0') then
  begin
    program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
    program_INI.AutoSave := True;
    try
      program_INI.WriteString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
    finally
      program_INI.Free;
    end;
  end;

  // 14-12-2010 wylaczone zeby uniezaleznic program od pliku
  if (not DirectoryExists(F2Folder)) or (not FileExists(plik_critter_dat)) or (not FileExists(plik_master_dat)) then
  begin
    ShowMessage('Required game files not found (master.dat and/or critter.dat) or game directory is invalid. Program terminated.');
    DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
    //halt;
    exit;
  end
  else
    Sprawdzanie_plikow := True;

  if (plik_f2weditini = True) then
  begin
    if not DirectoryExists(F2Folder + '\data\art\inven\') then
      ForceDirectories(F2Folder + '\data\art\inven\');
    if not DirectoryExists(F2Folder + '\data\art\items\') then
      ForceDirectories(F2Folder + '\data\art\items\');
    if not DirectoryExists(F2Folder + '\data\proto\items\') then
      ForceDirectories(F2Folder + '\data\proto\items\');
    if not DirectoryExists(F2Folder + '\data\text' + game_language + 'game\') then
      ForceDirectories(F2Folder + '\data\text' + game_language + 'game\');
    if not DirectoryExists(F2Folder + '\data\scripts\') then
      ForceDirectories(F2Folder + '\data\scripts\');

    if not DirectoryExists(F2Folder + '\data\art\critters\') then
      ForceDirectories(F2Folder + '\data\art\critters\');

    if not FileExists(F2Folder + '\data\art\critters\critters.lst') then
    begin
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'critters.lst';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_critter_dat, 'art\critters\critters.lst') <> 0 then
          wypakuj_plik(plik_critter_dat, 'art\critters\critters.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\art\critters\')
        else
        begin
          ShowMessage('Can not unpack file "critters.lst" from FO2 critter.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        // ShowMessage(plik_critter_dat);
        WypakujFO1(plik_critter_dat, 'art\critters\critters.lst');
      end;
    end;

    // if not FileExists(plik_master_dat) then
    // Loguj('F2Folder: ' + F2Folder);

    // added 6-05-2008
    if not FileExists(F2Folder + '\data\text' + game_language + 'game\stat.msg') then
    begin
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'stat.msg';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'text' + game_language + 'game\stat.msg') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'text' + game_language + 'game\stat.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else if znajdz_plik(plik_master_dat, 'text' + game_language + 'game\stat.msg') <> 0 then
          wypakuj_plik(plik_master_dat, 'text' + game_language + 'game\stat.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else
        begin
          ShowMessage('Can not unpack file "stat.msg" from FO2 master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'text' + game_language + 'game\stat.msg');
      end;
    end;

    if not FileExists(F2Folder + '\data\text' + game_language + 'game\perk.msg') then
    begin
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'perk.msg';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'text' + game_language + 'game\perk.msg') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'text' + game_language + 'game\perk.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else if znajdz_plik(plik_master_dat, 'text' + game_language + 'game\perk.msg') <> 0 then
          wypakuj_plik(plik_master_dat, 'text' + game_language + 'game\perk.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else
        begin
          ShowMessage('Can not unpack file "perk.msg" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'text' + game_language + 'game\perk.msg');
      end;
    end;

    if not FileExists(F2Folder + '\data\text' + game_language + 'game\pro_item.msg') then
    begin
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'pro_item.msg';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'text' + game_language + 'game\pro_item.msg') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'text' + game_language + 'game\pro_item.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else if znajdz_plik(plik_master_dat, 'text' + game_language + 'game\pro_item.msg') <> 0 then
          wypakuj_plik(plik_master_dat, 'text' + game_language + 'game\pro_item.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else
        begin
          ShowMessage('Can not unpack file "pro_item.msg" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'text' + game_language + 'game\pro_item.msg');
      end;
    end;

    if not FileExists(F2Folder + '\data\text' + game_language + 'game\pro_misc.msg') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'pro_misc.msg';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'pro_misc.msg';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'text' + game_language + 'game\pro_misc.msg') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'text' + game_language + 'game\pro_misc.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else if znajdz_plik(plik_master_dat, 'text' + game_language + 'game\pro_misc.msg') <> 0 then
          wypakuj_plik(plik_master_dat, 'text' + game_language + 'game\pro_misc.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else
        begin
          ShowMessage('Can not unpack file "pro_misc.msg" from FO2 master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'text' + game_language + 'game\pro_misc.msg');
      end;
    end;

    if not FileExists(F2Folder + '\data\text' + game_language + 'game\proto.msg') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'proto.msg';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'proto.msg';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'text' + game_language + 'game\proto.msg') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'text' + game_language + 'game\proto.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else if znajdz_plik(plik_master_dat, 'text' + game_language + 'game\proto.msg') <> 0 then
          wypakuj_plik(plik_master_dat, 'text' + game_language + 'game\proto.msg', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'game\')
        else
        begin
          ShowMessage('Can not unpack file "proto.msg" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'text' + game_language + 'game\proto.msg');
      end;
    end;

    if not FileExists(F2Folder + '\data\scripts\scripts.lst') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'scripts.lst';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'scripts.lst';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'scripts\scripts.lst') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'scripts\scripts.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\scripts\')
        else if znajdz_plik(plik_master_dat, 'scripts\scripts.lst') <> 0 then
          wypakuj_plik(plik_master_dat, 'scripts\scripts.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\scripts\')
        else
        begin
          ShowMessage('Can not unpack file "scripts.lst" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'scripts\scripts.lst');
      end;
    end;

    if not FileExists(F2Folder + '\data\art\inven\inven.lst') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'inven.lst';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'inven.lst';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'art\inven\inven.lst') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'art\inven\inven.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\art\inven\')
        else if znajdz_plik(plik_master_dat, 'art\inven\inven.lst') <> 0 then
          wypakuj_plik(plik_master_dat, 'art\inven\inven.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\art\inven\')
        else
        begin
          ShowMessage('Can not unpack file "inven.lst" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'art\inven\inven.lst');
      end;
    end;
    // Wypakowuj_pliki(F2Folder + '\data\','art\inven\','inven.lst');

    if not FileExists(F2Folder + '\data\art\items\items.lst') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'items.lst';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'items.lst';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'art\items\items.lst') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'art\items\items.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\art\items\')
        else if znajdz_plik(plik_master_dat, 'art\items\items.lst') <> 0 then
          wypakuj_plik(plik_master_dat, 'art\items\items.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\art\items\')
        else
        begin
          ShowMessage('Can not unpack file "art\items.lst" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'art\items\items.lst');
      end;
    end;
    // Wypakowuj_pliki(F2Folder + '\data\','art\items\','items.lst');

    if not FileExists(F2Folder + '\data\proto\items\items.lst') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'items.lst';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Unpacking ' + 'items.lst';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'proto\items\items.lst') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'proto\items\items.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\proto\items\')
        else if znajdz_plik(plik_master_dat, 'proto\items\items.lst') <> 0 then
          wypakuj_plik(plik_master_dat, 'proto\items\items.lst', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed,
            F2Folder + '\data\proto\items\')
        else
        begin
          ShowMessage('Can not unpack file "proto\items.lst" from master.dat');
          DeleteFile(ExtractFilePath(Application.ExeName) + f2wedit_ini);
          halt;
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'proto\items\items.lst');
      end;
    end;
    // Wypakowuj_pliki(F2Folder + '\data\','proto\items\','items.lst');

    // added 13-05-2008, plik wypakowywany dla sprawdzenia języka gry
    if not DirectoryExists(F2Folder + '\data\text' + game_language + 'cuts\') then
      ForceDirectories(F2Folder + '\data\text' + game_language + 'cuts\');
    if not FileExists(F2Folder + '\data\text' + game_language + 'cuts\ovrintro.txt') then
    begin
      // Form_Splash.Label1.Caption:='Unpacking '+ 'ovrintro.txt';
      // Form_Splash.Label1.Caption:='Checking language...';
      // Form_Splash.Update;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := 'Checking language...';
      StatusBar1.Update;

      if FO1_active = False then
      begin
        if znajdz_plik(plik_patch000_dat, 'text' + game_language + 'cuts\ovrintro.txt') <> 0 then
          wypakuj_plik(plik_patch000_dat, 'text' + game_language + 'cuts\ovrintro.txt', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'cuts\')
        else if znajdz_plik(plik_master_dat, 'text' + game_language + 'cuts\ovrintro.txt') <> 0 then
          wypakuj_plik(plik_master_dat, 'text' + game_language + 'cuts\ovrintro.txt', IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position),
            plik_z_dat.compresed, F2Folder + '\data\text' + game_language + 'cuts\')
        else
        begin
          // ShowMessage('Can not unpack file "text' + game_language + 'cuts\ovrintro.txt" from master.dat');
          // halt;  // nie zatrzymuj działania programu
        end;
      end;
      if FO1_active = True then
      begin
        WypakujFO1(plik_master_dat, 'text' + game_language + 'cuts\ovrintro.txt');
      end;
    end;

    // Sprawdzanie_plikow:=True;
  end
  else
  begin
    Sprawdzanie_plikow := False;
    ShowMessage('The configuration file "f2wedit.ini" not found. Program terminated.');
    halt;
  end;

end;

Procedure TForm_Main.CheckF2weditIni;
var
  iter: Integer;
  i, max_i: Byte;
  Lista: TStringList;
  nazwa_skryptu: string[64];
  strLinia: String;
  plikT: Textfile;

begin
  // sprawdzanie plików
  // Sprawdzanie_plikow;

  jezyk_gry := 'inny';
  if FileExists(F2Folder + '\data\text' + game_language + 'cuts\ovrintro.txt') then
  begin
    AssignFile(plikT, F2Folder + '\data\text' + game_language + 'cuts\ovrintro.txt');
    Reset(plikT);
    strLinia := '';
    if not Eof(plikT) then
    begin
      Readln(plikT, strLinia);
      Readln(plikT, strLinia);
      if strLinia = 'Dobrze.' then
      begin
        jezyk_gry := 'pl';
      end
      else
        jezyk_gry := 'inny';
    end;
    CloseFile(plikT);
    Erase(plikT);
  end;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Configure F2wedit...';
  StatusBar1.Update;

  Lista := TStringList.Create;
  try
    if jezyk_gry = 'pl' then
    begin
      Lista.Add('Nic'); // komenda Add dodaje na końcu
      Lista.Add('Uderzenie');
      Lista.Add('Kopnięcie');
      Lista.Add('Wymach');
      Lista.Add('Pchnięcie');
      Lista.Add('Rzut');
      Lista.Add('Strzał');
      Lista.Add('Seria');
      Lista.Add('Ciągły płomień');
    end
    else
    begin
      Lista.Add('None'); // komenda Add dodaje na końcu
      Lista.Add('Punch');
      Lista.Add('Kick leg');
      Lista.Add('Swing');
      Lista.Add('Thrust');
      Lista.Add('Throw');
      Lista.Add('Single');
      Lista.Add('Burst');
      Lista.Add('Flame');
    end;

    ComboBoxATmode1.Items.Clear;
    ComboBoxATmode1.Items.AddStrings(Lista);
    ComboBoxATmode2.Items.Clear;
    ComboBoxATmode2.Items.AddStrings(Lista);
  finally
    Lista.Free;
  end;

  Lista := TStringList.Create;
  try
    if jezyk_gry = 'pl' then
    begin
      Lista.Add('Puste dłonie'); // komenda Add dodaje na końcu
      Lista.Add('Nóż');
      Lista.Add('Pałka');
      Lista.Add('Młot bojowy');
      Lista.Add('Włócznia');
      Lista.Add('Pistolet');
      Lista.Add('Pistolet maszynowy');
      Lista.Add('Karabin');
      Lista.Add('Broń ciężka');
      Lista.Add('Minigun');
      Lista.Add('Wyrzutnia rakietowa');

      // KORZYSTA Z SFALL-A TIMESLIPA
      Lista.Add('11 - animation "S"');
      Lista.Add('12 - animation "O"');
      Lista.Add('13 - animation "P"');
      Lista.Add('14 - animation "Q"');
      Lista.Add('15 - animation "T"');

    end
    else
    begin
      Lista.Add('None'); // komenda Add dodaje na końcu
      Lista.Add('Knife');
      Lista.Add('Club');
      Lista.Add('Sledgehammer');
      Lista.Add('Spear');
      Lista.Add('Small gun');
      Lista.Add('Sub_machinegun');
      Lista.Add('Rifle');
      Lista.Add('Big gun');
      Lista.Add('Minigun');
      Lista.Add('Rocket launcher');

      // KORZYSTA Z SFALL-A TIMESLIPA
      Lista.Add('11 - animation "S"');
      Lista.Add('12 - animation "O"');
      Lista.Add('13 - animation "P"');
      Lista.Add('14 - animation "Q"');
      Lista.Add('15 - animation "T"');

    end;
    ComboBoxHoldFrame.Items.Clear;
    ComboBoxHoldFrame.Items.AddStrings(Lista);
  finally
    Lista.Free;
  end;

  // ładuje liste skrytpów
  Lista := TStringList.Create;
  try
    iter := 0;
    Lista.Add(IntToStr(iter) + ' ' + 'Script not assigned');
    AssignFile(plikT, F2Folder + '\data\scripts\scripts.lst');
    Reset(plikT);
    try
      while not Eof(plikT) do
      begin
        // Application.ProcessMessages;
        Inc(iter);
        Readln(plikT, nazwa_skryptu);
        Lista.Add(IntToStr(iter) + ' ' + nazwa_skryptu);
      end;
    finally
      CloseFile(plikT);
    end;
    ComboBox_Scripts.Items.Clear;
    ComboBox_Scripts.Items.AddStrings(Lista);
  finally
    Lista.Free;
  end;

  // added 6-05-2008
  UstawAtrybutPliku(F2Folder + sciezka_do_pro_item_msg + stat_msg, $00000020); { ustawia atrybut archive dla pliku stat_item.msg }
  Msg2Ini(F2Folder + sciezka_do_pro_item_msg + stat_msg, F2Folder + sciezka_do_pro_item_msg + stat_ini);
  stat_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + stat_ini, TEncoding.UTF8);
  try
    Lista := TStringList.Create;
    try
      for i := 1 to 38 do
        Lista.Add(stat_msg_INI.ReadString('Descriptions', IntToStr(99 + i), ''));

      // if Lista[1] = 'Percepcja' then
      if jezyk_gry = 'pl' then
        Lista.Insert(0, 'Brak efektu') // komenda Insert dodaje w zadanym miejscu, przy czym 0 to poczatek
      else
        Lista.Insert(0, 'None'); // komenda Insert dodaje w zadanym miejscu, przy czym 0 to poczatek

      ComboBox_Stat2.Items.Clear;
      ComboBox_Stat2.Items.AddStrings(Lista);

      ComboBox_Stat3.Items.Clear;
      ComboBox_Stat3.Items.AddStrings(Lista);

      // dla drugów ComboBox_Stat1 wymaga dodatkowego pola o nazwie " Minimum value of Stat2"
      // if Lista[0] = 'Brak efektu' then
      if jezyk_gry = 'pl' then
        Lista.Insert(0, 'Minimalna wartość Stat2') // komenda Inster dodaje w zadanym miejscu, przy czym 0 to poczatek
      else
        Lista.Insert(0, 'Minimum value of Stat2'); // komenda Inster dodaje w zadanym miejscu, przy czym 0 to poczatek

      ComboBox_Stat1.Items.Clear;
      ComboBox_Stat1.Items.AddStrings(Lista);

    finally
      Lista.Free;
    end;
  finally
    stat_msg_INI.Free;
  end;

  UstawAtrybutPliku(F2Folder + sciezka_do_pro_item_msg + perk_msg, $00000020); { ustawia atrybut archive dla pliku pro_item.msg }
  Msg2Ini(F2Folder + sciezka_do_pro_item_msg + perk_msg, F2Folder + sciezka_do_pro_item_msg + perk_ini);
  perk_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + perk_ini, TEncoding.UTF8);
  try
    Lista := TStringList.Create;
    try
      if FO1_active = False then
        for i := 1 to 119 do
          Lista.Add(perk_msg_INI.ReadString('Descriptions', IntToStr(100 + i), ''));
      if FO1_active = True then
        for i := 1 to 64 do
          Lista.Add(perk_msg_INI.ReadString('Descriptions', IntToStr(100 + i), ''));

      // if Lista[0] = 'Orientacja' then
      if jezyk_gry = 'pl' then
        Lista.Add('Bez perka') // komenda Add dodaje na końcu
      else
        Lista.Add('None'); // komenda Add dodaje na końcu

      ComboBox_Perk.Items.Clear;
      ComboBox_Perk.Items.AddStrings(Lista);

      ComboBox_Armor_Perk.Items.Clear;
      ComboBox_Armor_Perk.Items.AddStrings(Lista);
    finally
      Lista.Free;
    end;
  finally
    perk_msg_INI.Free;
  end;

  UstawAtrybutPliku(F2Folder + sciezka_do_pro_item_msg + perk_msg, $00000020); { ustawia atrybut archive dla pliku pro_item.msg }
  if not FileExists(F2Folder + sciezka_do_pro_item_msg + perk_ini) then
    Msg2Ini(F2Folder + sciezka_do_pro_item_msg + perk_msg, F2Folder + sciezka_do_pro_item_msg + perk_ini);
  perk_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + perk_ini, TEncoding.UTF8);
  try
    Lista := TStringList.Create;
    try
      if FO1_active = False then
        for i := 1 to 119 do
          Lista.Add(perk_msg_INI.ReadString('Descriptions', IntToStr(100 + i), ''));

      if FO1_active = True then
        for i := 1 to 64 do
          Lista.Add(perk_msg_INI.ReadString('Descriptions', IntToStr(100 + i), ''));

      // if Lista[0] = 'Orientacja' then
      if jezyk_gry = 'pl' then
        Lista.Add('Brak efektu') // komenda Add dodaje na końcu
      else
        Lista.Add('None'); // komenda Add dodaje na końcu

      ComboBox_WD_effect.Items.Clear;
      ComboBox_WD_effect.Items.AddStrings(Lista);
    finally
      Lista.Free;
    end;
  finally
    perk_msg_INI.Free;
  end;

  UstawAtrybutPliku(F2Folder + sciezka_do_pro_item_msg + pro_misc_msg, $00000020); { ustawia atrybut archive dla pliku pro_item.msg }
  Msg2Ini(F2Folder + sciezka_do_pro_item_msg + pro_misc_msg, F2Folder + sciezka_do_pro_item_msg + pro_misc_ini);
  pro_misc_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_misc_ini, TEncoding.UTF8);
  try
    Lista := TStringList.Create;
    try
      if FO1_active = False then
        for i := 1 to 50 do
          Lista.Add(pro_misc_msg_INI.ReadString('Descriptions', IntToStr(100 * i), ''));
      if FO1_active = True then
        for i := 1 to 46 do
          Lista.Add(pro_misc_msg_INI.ReadString('Descriptions', IntToStr(100 * i), ''));

      // if Lista[0] = 'rakieta' then
      if jezyk_gry = 'pl' then
        // Lista.Add('niewidoczny') // komenda Add dodaje na końcu
        Lista.Insert(0, 'niewidoczny') // komenda Inster dodaje w zadanym miejscu, przy czym 0 to poczatek
      else
        // Lista.Add('None'); // komenda Add dodaje na końcu
        Lista.Insert(0, 'None'); // komenda Inster dodaje w zadanym miejscu, przy czym 0 to poczatek

      ComboBoxFiringFrame.Items.Clear;
      ComboBoxFiringFrame.Items.AddStrings(Lista);
    finally
      Lista.Free;
    end;
  finally
    pro_misc_msg_INI.Free;
  end;

  UstawAtrybutPliku(F2Folder + sciezka_do_pro_item_msg + proto_msg, $00000020); { ustawia atrybut archive dla pliku pro_item.msg }
  Msg2Ini(F2Folder + sciezka_do_pro_item_msg + proto_msg, F2Folder + sciezka_do_pro_item_msg + proto_ini);
  proto_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + proto_ini, TEncoding.UTF8);
  try
    Lista := TStringList.Create;
    try
      for i := 0 to 6 do
        Lista.Add(proto_msg_INI.ReadString('Descriptions', IntToStr(250 + i), ''));
      ComboBoxDmgType.Items.Clear;
      ComboBoxDmgType.Items.AddStrings(Lista);
    finally
      Lista.Free;
    end;
    Lista := TStringList.Create;
    try
      for i := 0 to 7 do
        Lista.Add(proto_msg_INI.ReadString('Descriptions', IntToStr(100 + i), ''));
      ComboBox_Material_Type.Items.Clear;
      ComboBox_Material_Type.Items.AddStrings(Lista);
    finally
      Lista.Free;
    end;
  finally
    proto_msg_INI.Free;
  end;

  proto_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + proto_ini, TEncoding.UTF8);
  try
    max_i := 0;
    while Length(proto_msg_INI.ReadString('Descriptions', IntToStr(300 + max_i), '')) <> 0 do
      Inc(max_i);
    Lista := TStringList.Create;
    try
      for i := 0 to max_i - 1 do
      begin
        // Application.ProcessMessages;
        Lista.Add(proto_msg_INI.ReadString('Descriptions', IntToStr(300 + i), ''));
      end;
      ComboBoxAmmoType.Items.Clear;
      ComboBoxAmmoType.Items.AddStrings(Lista);
      ComboBoxCaliberType.Items.Clear;
      ComboBoxCaliberType.Items.AddStrings(Lista);
    finally
      Lista.Free;
    end;
  finally
    proto_msg_INI.Free;
  end;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Finishing configuration...';
  StatusBar1.Update;

  UstawAtrybutPliku(F2Folder + sciezka_do_pro_item_msg + pro_item_msg, $00000020); { ustawia atrybut archive dla pliku pro_item.msg }
  Msg2Ini(F2Folder + sciezka_do_pro_item_msg + pro_item_msg, F2Folder + sciezka_do_pro_item_msg + pro_item_ini);
  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    { dopisuje do ini domyslne typy amumicji zeby program dobrze dzialal bez plikow pro }
    { ustawia wartosc ile_ammo=25 bo tyle jest typów amunicji oryginalnie }
    if FO1_active = False then
      program_INI.WriteInteger('Main', 'ile_ammo', 25);
    if FO1_active = True then
      program_INI.WriteInteger('Main', 'ile_ammo', 16);
  finally
    program_INI.Free;
  end;

  pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
  try
    begin
      program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
      program_INI.AutoSave := True;
      try
        if FO1_active = False then
        begin
          program_INI.WriteString('Ammo0', 'ammo_id', '14');
          program_INI.WriteString('Ammo0', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(14 * 100), ''));
          program_INI.WriteString('Ammo1', 'ammo_id', '29');
          program_INI.WriteString('Ammo1', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(29 * 100), ''));
          program_INI.WriteString('Ammo2', 'ammo_id', '30');
          program_INI.WriteString('Ammo2', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(30 * 100), ''));
          program_INI.WriteString('Ammo3', 'ammo_id', '31');
          program_INI.WriteString('Ammo3', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(31 * 100), ''));
          program_INI.WriteString('Ammo4', 'ammo_id', '32');
          program_INI.WriteString('Ammo4', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(32 * 100), ''));
          program_INI.WriteString('Ammo5', 'ammo_id', '33');
          program_INI.WriteString('Ammo5', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(33 * 100), ''));
          program_INI.WriteString('Ammo6', 'ammo_id', '34');
          program_INI.WriteString('Ammo6', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(34 * 100), ''));
          program_INI.WriteString('Ammo7', 'ammo_id', '35');
          program_INI.WriteString('Ammo7', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(35 * 100), ''));
          program_INI.WriteString('Ammo8', 'ammo_id', '36');
          program_INI.WriteString('Ammo8', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(36 * 100), ''));
          program_INI.WriteString('Ammo9', 'ammo_id', '37');
          program_INI.WriteString('Ammo9', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(37 * 100), ''));
          program_INI.WriteString('Ammo10', 'ammo_id', '38');
          program_INI.WriteString('Ammo10', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(38 * 100), ''));
          program_INI.WriteString('Ammo11', 'ammo_id', '39');
          program_INI.WriteString('Ammo11', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(39 * 100), ''));
          program_INI.WriteString('Ammo12', 'ammo_id', '95');
          program_INI.WriteString('Ammo12', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(95 * 100), ''));
          program_INI.WriteString('Ammo13', 'ammo_id', '111');
          program_INI.WriteString('Ammo13', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(111 * 100), ''));
          program_INI.WriteString('Ammo14', 'ammo_id', '121');
          program_INI.WriteString('Ammo14', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(121 * 100), ''));
          program_INI.WriteString('Ammo15', 'ammo_id', '163');
          program_INI.WriteString('Ammo15', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(163 * 100), ''));
          program_INI.WriteString('Ammo16', 'ammo_id', '274');
          program_INI.WriteString('Ammo16', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(274 * 100), ''));
          program_INI.WriteString('Ammo17', 'ammo_id', '357');
          program_INI.WriteString('Ammo17', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(357 * 100), ''));
          program_INI.WriteString('Ammo18', 'ammo_id', '358');
          program_INI.WriteString('Ammo18', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(358 * 100), ''));
          program_INI.WriteString('Ammo19', 'ammo_id', '359');
          program_INI.WriteString('Ammo19', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(359 * 100), ''));
          program_INI.WriteString('Ammo20', 'ammo_id', '360');
          program_INI.WriteString('Ammo20', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(360 * 100), ''));
          program_INI.WriteString('Ammo21', 'ammo_id', '361');
          program_INI.WriteString('Ammo21', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(361 * 100), ''));
          program_INI.WriteString('Ammo22', 'ammo_id', '362');
          program_INI.WriteString('Ammo22', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(362 * 100), ''));
          program_INI.WriteString('Ammo23', 'ammo_id', '363');
          program_INI.WriteString('Ammo23', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(363 * 100), ''));
          program_INI.WriteString('Ammo24', 'ammo_id', '382');
          program_INI.WriteString('Ammo24', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(382 * 100), ''));
        end;
        if FO1_active = True then
        begin
          program_INI.WriteString('Ammo0', 'ammo_id', '14');
          program_INI.WriteString('Ammo0', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(14 * 100), ''));
          program_INI.WriteString('Ammo1', 'ammo_id', '29');
          program_INI.WriteString('Ammo1', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(29 * 100), ''));
          program_INI.WriteString('Ammo2', 'ammo_id', '30');
          program_INI.WriteString('Ammo2', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(30 * 100), ''));
          program_INI.WriteString('Ammo3', 'ammo_id', '31');
          program_INI.WriteString('Ammo3', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(31 * 100), ''));
          program_INI.WriteString('Ammo4', 'ammo_id', '32');
          program_INI.WriteString('Ammo4', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(32 * 100), ''));
          program_INI.WriteString('Ammo5', 'ammo_id', '33');
          program_INI.WriteString('Ammo5', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(33 * 100), ''));
          program_INI.WriteString('Ammo6', 'ammo_id', '34');
          program_INI.WriteString('Ammo6', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(34 * 100), ''));
          program_INI.WriteString('Ammo7', 'ammo_id', '35');
          program_INI.WriteString('Ammo7', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(35 * 100), ''));
          program_INI.WriteString('Ammo8', 'ammo_id', '36');
          program_INI.WriteString('Ammo8', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(36 * 100), ''));
          program_INI.WriteString('Ammo9', 'ammo_id', '37');
          program_INI.WriteString('Ammo9', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(37 * 100), ''));
          program_INI.WriteString('Ammo10', 'ammo_id', '38');
          program_INI.WriteString('Ammo10', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(38 * 100), ''));
          program_INI.WriteString('Ammo11', 'ammo_id', '39');
          program_INI.WriteString('Ammo11', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(39 * 100), ''));
          program_INI.WriteString('Ammo12', 'ammo_id', '95');
          program_INI.WriteString('Ammo12', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(95 * 100), ''));
          program_INI.WriteString('Ammo13', 'ammo_id', '111');
          program_INI.WriteString('Ammo13', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(111 * 100), ''));
          program_INI.WriteString('Ammo14', 'ammo_id', '121');
          program_INI.WriteString('Ammo14', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(121 * 100), ''));
          program_INI.WriteString('Ammo15', 'ammo_id', '163');
          program_INI.WriteString('Ammo15', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(163 * 100), ''));
        end;
      finally
        program_INI.Free;
      end;
    end
  finally
    pro_item_msg_INI.Free;
  end;

  UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }

  ListOfGroundFrame;
  ListOfInventoryFrame;
  ListOfArmorFrame;

  { AssignFile(plikT,'ascii.lst');
    Rewrite(plikT);
    for i:= 0 to 255 do
    Writeln(plikT,i,' ',Char(i));
    CloseFile(plikT); }

  // ListOfCaliberTypes;

  // Form_Splash.Memo_splash.Lines[1]:='Checking files ...';

  ActualFolder := F2Folder + sciezka_do_plikow_pro_items { +ExtractFileDir(Application.ExeName) };

  Update_ile_plikow_pro;

  // Form_Splash.Memo_splash.Lines[2]:='Founded '+IntToStr(ile_plikow_pro)+' ALL proto files';

  item_type := 0; { 0..6 to są dane dla plików items\*.pro, a '7' przyjąlem dla crittersów - tak naprawdę to nie ma żadnej 7 w plikach .pro }

  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
  Save1.Enabled := False;
  BitBtnCancel.Enabled := False;
  ActualIndex := 0;
end;

procedure TForm_Main.FormClose(Sender: TObject; var Action: TCloseAction);
var
  iter: Integer;
  grupa: string;
  Sections: TStringList;
begin
  Screen.Cursor := crHourGlass;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Closing F2wedit...';
  StatusBar1.Update;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    ile_ammo := program_INI.ReadInteger('Main', 'ile_ammo', 25);
    // ile_ammo:=StrToInt(Readini(f2wedit_ini,'Main','ile_ammo'));
  finally
    program_INI.Free;
  end;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  Sections := TStringList.Create;
  try
    program_INI.ReadSections(Sections);

    { pozostawia w pliku f2wedit.ini amunicję domyslną - oryginalną w Falloucie2 }
    { kasuje tylko nowe dodane typy amunicji }
    for iter := ile_ammo downto 25 do
    begin
      grupa := 'Ammo' + IntToStr(iter);
      program_INI.EraseSection(grupa);
    end;
  finally
    program_INI.Free;
  end;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    { ustawia wartosc ile_ammo=25 bo tyle jest typów amunicji oryginalnie }
    program_INI.WriteInteger('Main', 'ile_ammo', 25);
    { dla rakiety burzacej }
    program_INI.WriteInteger('Ammo0', 'ammo_id', 14);

    { dopisuje tę wartosc, zeby mozna bylo wybierac ze bron nie ma amunicji }
    program_INI.WriteInteger('Ammo25', 'ammo_id', -1);
    if jezyk_gry = 'pl' then
      program_INI.WriteString('Ammo25', 'nazwa', 'pusty magazynek')
    else
      program_INI.WriteString('Ammo25', 'nazwa', 'None')
  finally
    program_INI.Free;
  end;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Saving configurations...';
  StatusBar1.Update;

  if FileExists(F2Folder + sciezka_do_pro_item_msg + pro_item_ini) then
  begin
    try
      Ini2Msg(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, F2Folder + sciezka_do_pro_item_msg + pro_item_msg);
    finally
      DeleteFile(F2Folder + sciezka_do_pro_item_msg + pro_item_ini);
    end;
  end;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Deleting temporary files...';
  StatusBar1.Update;

  if FileExists(TemporaryEditorFile) then
    DeleteFile(TemporaryEditorFile);
  if FileExists(F2Folder + sciezka_do_pro_item_msg + proto_ini) then
    DeleteFile(F2Folder + sciezka_do_pro_item_msg + proto_ini);
  if FileExists(F2Folder + sciezka_do_pro_item_msg + perk_ini) then
    DeleteFile(F2Folder + sciezka_do_pro_item_msg + perk_ini);
  if FileExists(F2Folder + sciezka_do_pro_item_msg + stat_ini) then
    DeleteFile(F2Folder + sciezka_do_pro_item_msg + stat_ini); // added 6-05-2008
  if FileExists(F2Folder + sciezka_do_pro_item_msg + pro_misc_ini) then
    DeleteFile(F2Folder + sciezka_do_pro_item_msg + pro_misc_ini);


  // added 22-10-2006 ustawienie atrybutu plikom pro podczas zamykania programu

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    ReadOnlyAttr := program_INI.ReadString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
  finally
    program_INI.Free;
  end;

  if ReadOnlyAttr = '0' then
    UstawAtrybut('0')
  else if ReadOnlyAttr = '1' then
    UstawAtrybut('1')
  else
    UstawAtrybut('1');

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Thank you!';
  StatusBar1.Update;

end;

Procedure TForm_Main.UstawAtrybut(s: string);
var
  SearchRec: TSearchRec;
  NazwaPliku: String;
begin
  Screen.Cursor := crHourGlass;
  if FindFirst(ActualFolder + '*.pro', (faArchive + faReadOnly), SearchRec) = 0 then
  begin
    NazwaPliku := SearchRec.Name;
    if s = '0' then
      UstawAtrybutPliku(NazwaPliku, $00000020); { ustawia atrybut archive }
    if s = '1' then
      UstawAtrybutPliku(NazwaPliku, $00000001); { ustawia atrybut read-only }

    while FindNext(SearchRec) = 0 do
      if s = '0' then
        UstawAtrybutPliku(NazwaPliku, $00000020); { ustawia atrybut archive }
    if s = '1' then
      UstawAtrybutPliku(NazwaPliku, $00000001); { ustawia atrybut read-only }
  end;
  FindClose(SearchRec);
  Screen.Cursor := crDefault;
end;

procedure TForm_Main.Lista_ammo;
var
  SearchRec: TSearchRec;
  Nazwa_Ammo: String;
  NazwaPliku: String[8];
  ammo_id: Integer;
  StringList: TStrings;
  iter: Integer;

begin
  // to poniżej po to aby się w ComboboXdefault ammo nazwy oryginalnych amunicji po zmianie mogły sie załadowa w Combo BoxDefault Ammo

  pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
  try
    begin
      program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
      program_INI.AutoSave := True;
      try
        if FO1_active = False then
        begin
          program_INI.WriteString('Ammo0', 'ammo_id', '14');
          program_INI.WriteString('Ammo0', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(14 * 100), ''));
          program_INI.WriteString('Ammo1', 'ammo_id', '29');
          program_INI.WriteString('Ammo1', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(29 * 100), ''));
          program_INI.WriteString('Ammo2', 'ammo_id', '30');
          program_INI.WriteString('Ammo2', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(30 * 100), ''));
          program_INI.WriteString('Ammo3', 'ammo_id', '31');
          program_INI.WriteString('Ammo3', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(31 * 100), ''));
          program_INI.WriteString('Ammo4', 'ammo_id', '32');
          program_INI.WriteString('Ammo4', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(32 * 100), ''));
          program_INI.WriteString('Ammo5', 'ammo_id', '33');
          program_INI.WriteString('Ammo5', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(33 * 100), ''));
          program_INI.WriteString('Ammo6', 'ammo_id', '34');
          program_INI.WriteString('Ammo6', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(34 * 100), ''));
          program_INI.WriteString('Ammo7', 'ammo_id', '35');
          program_INI.WriteString('Ammo7', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(35 * 100), ''));
          program_INI.WriteString('Ammo8', 'ammo_id', '36');
          program_INI.WriteString('Ammo8', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(36 * 100), ''));
          program_INI.WriteString('Ammo9', 'ammo_id', '37');
          program_INI.WriteString('Ammo9', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(37 * 100), ''));
          program_INI.WriteString('Ammo10', 'ammo_id', '38');
          program_INI.WriteString('Ammo10', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(38 * 100), ''));
          program_INI.WriteString('Ammo11', 'ammo_id', '39');
          program_INI.WriteString('Ammo11', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(39 * 100), ''));
          program_INI.WriteString('Ammo12', 'ammo_id', '95');
          program_INI.WriteString('Ammo12', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(95 * 100), ''));
          program_INI.WriteString('Ammo13', 'ammo_id', '111');
          program_INI.WriteString('Ammo13', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(111 * 100), ''));
          program_INI.WriteString('Ammo14', 'ammo_id', '121');
          program_INI.WriteString('Ammo14', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(121 * 100), ''));
          program_INI.WriteString('Ammo15', 'ammo_id', '163');
          program_INI.WriteString('Ammo15', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(163 * 100), ''));
          program_INI.WriteString('Ammo16', 'ammo_id', '274');
          program_INI.WriteString('Ammo16', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(274 * 100), ''));
          program_INI.WriteString('Ammo17', 'ammo_id', '357');
          program_INI.WriteString('Ammo17', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(357 * 100), ''));
          program_INI.WriteString('Ammo18', 'ammo_id', '358');
          program_INI.WriteString('Ammo18', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(358 * 100), ''));
          program_INI.WriteString('Ammo19', 'ammo_id', '359');
          program_INI.WriteString('Ammo19', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(359 * 100), ''));
          program_INI.WriteString('Ammo20', 'ammo_id', '360');
          program_INI.WriteString('Ammo20', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(360 * 100), ''));
          program_INI.WriteString('Ammo21', 'ammo_id', '361');
          program_INI.WriteString('Ammo21', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(361 * 100), ''));
          program_INI.WriteString('Ammo22', 'ammo_id', '362');
          program_INI.WriteString('Ammo22', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(362 * 100), ''));
          program_INI.WriteString('Ammo23', 'ammo_id', '363');
          program_INI.WriteString('Ammo23', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(363 * 100), ''));
          program_INI.WriteString('Ammo24', 'ammo_id', '382');
          program_INI.WriteString('Ammo24', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(382 * 100), ''));
        end;
        if FO1_active = True then
        begin
          program_INI.WriteString('Ammo0', 'ammo_id', '14');
          program_INI.WriteString('Ammo0', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(14 * 100), ''));
          program_INI.WriteString('Ammo1', 'ammo_id', '29');
          program_INI.WriteString('Ammo1', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(29 * 100), ''));
          program_INI.WriteString('Ammo2', 'ammo_id', '30');
          program_INI.WriteString('Ammo2', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(30 * 100), ''));
          program_INI.WriteString('Ammo3', 'ammo_id', '31');
          program_INI.WriteString('Ammo3', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(31 * 100), ''));
          program_INI.WriteString('Ammo4', 'ammo_id', '32');
          program_INI.WriteString('Ammo4', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(32 * 100), ''));
          program_INI.WriteString('Ammo5', 'ammo_id', '33');
          program_INI.WriteString('Ammo5', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(33 * 100), ''));
          program_INI.WriteString('Ammo6', 'ammo_id', '34');
          program_INI.WriteString('Ammo6', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(34 * 100), ''));
          program_INI.WriteString('Ammo7', 'ammo_id', '35');
          program_INI.WriteString('Ammo7', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(35 * 100), ''));
          program_INI.WriteString('Ammo8', 'ammo_id', '36');
          program_INI.WriteString('Ammo8', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(36 * 100), ''));
          program_INI.WriteString('Ammo9', 'ammo_id', '37');
          program_INI.WriteString('Ammo9', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(37 * 100), ''));
          program_INI.WriteString('Ammo10', 'ammo_id', '38');
          program_INI.WriteString('Ammo10', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(38 * 100), ''));
          program_INI.WriteString('Ammo11', 'ammo_id', '39');
          program_INI.WriteString('Ammo11', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(39 * 100), ''));
          program_INI.WriteString('Ammo12', 'ammo_id', '95');
          program_INI.WriteString('Ammo12', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(95 * 100), ''));
          program_INI.WriteString('Ammo13', 'ammo_id', '111');
          program_INI.WriteString('Ammo13', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(111 * 100), ''));
          program_INI.WriteString('Ammo14', 'ammo_id', '121');
          program_INI.WriteString('Ammo14', 'nazwa', pro_item_msg_INI.ReadString('Descriptions', IntToStr(121 * 100), ''));
          program_INI.WriteString('Ammo15', 'ammo_id', '163');
        end;
      finally
        program_INI.Free;
      end;
    end
  finally
    pro_item_msg_INI.Free;
  end;
  // tutaj koniec dodatkowych instrukcji

  // ile_ammo:=StrToInt(Readini(f2wedit_ini,'Main','ile_ammo'));
  if FO1_active = False then
    ile_ammo := 25;
  if FO1_active = True then
    ile_ammo := 16;

  Screen.Cursor := crHourGlass;
  // czyta jaki ma byc atrybut plików pro
  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    ReadOnlyAttr := program_INI.ReadString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
  finally
    program_INI.Free;
  end;

  if FindFirst(ActualFolder + '*.pro', (faArchive + faReadOnly), SearchRec) = 0 then
  begin
    if SearchRec.Size = 81 then
    begin
      NazwaPliku := SearchRec.Name;

      if ReadOnlyAttr = '0' then
        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPliku + '.pro', $00000020); { ustawia atrybut archive dla pliku pro }
      ammo_id := Round(CzytajWartosc(F2Folder + sciezka_do_plikow_pro_items + NazwaPliku + '.pro', 4, 4) / 100);
      if ReadOnlyAttr = '1' then
        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPliku + '.pro', $00000001); { ustawia atrybut readonly dla pliku pro }

      if ((ammo_id > 382) and (FO1_active = False)) or ((ammo_id > 163) and (FO1_active = True)) then
      begin
        Inc(ile_ammo);
        pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
        try
          Nazwa_Ammo := pro_item_msg_INI.ReadString('Descriptions', IntToStr(100 * StrToInt(NazwaPliku)), '');
        finally
          pro_item_msg_INI.Free;
        end;

        program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
        program_INI.AutoSave := True;
        try
          program_INI.WriteString('Ammo' + IntToStr(ile_ammo - 1), 'nazwa', Nazwa_Ammo);
          program_INI.WriteString('Ammo' + IntToStr(ile_ammo - 1), 'ammo_id', IntToStr(ammo_id));
        finally
          program_INI.Free;
        end;

      end;
    end;

    while FindNext(SearchRec) = 0 do
    begin
      if SearchRec.Size = 81 then
      begin
        NazwaPliku := SearchRec.Name;

        if ReadOnlyAttr = '0' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPliku + '.pro', $00000020); { ustawia atrybut archive dla pliku pro }
        ammo_id := Round(CzytajWartosc(F2Folder + sciezka_do_plikow_pro_items + NazwaPliku + '.pro', 4, 4) / 100);
        if ReadOnlyAttr = '1' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPliku + '.pro', $00000001); { ustawia atrybut readonly dla pliku pro }

        if ((ammo_id > 382) and (FO1_active = False)) or ((ammo_id > 163) and (FO1_active = True)) then
        begin
          Inc(ile_ammo);
          pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
          try
            Nazwa_Ammo := pro_item_msg_INI.ReadString('Descriptions', IntToStr(100 * StrToInt(NazwaPliku)), '');
          finally
            pro_item_msg_INI.Free;
          end;

          program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
          program_INI.AutoSave := True;
          try
            program_INI.WriteString('Ammo' + IntToStr(ile_ammo - 1), 'nazwa', Nazwa_Ammo);
            program_INI.WriteString('Ammo' + IntToStr(ile_ammo - 1), 'ammo_id', IntToStr(ammo_id));
          finally
            program_INI.Free;
          end;
        end;
      end;
    end;
  end;
  FindClose(SearchRec);
  Screen.Cursor := crDefault;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    if jezyk_gry = 'pl' then
      program_INI.WriteString('Ammo' + IntToStr(ile_ammo), 'nazwa', 'pusty magazynek')
    else
      program_INI.WriteString('Ammo' + IntToStr(ile_ammo), 'nazwa', 'None');

    program_INI.WriteString('Ammo' + IntToStr(ile_ammo), 'ammo_id', IntToStr(-1));
    program_INI.WriteInteger('Main', 'ile_ammo', ile_ammo);

    StringList := TStringList.Create;
    ile_ammo := program_INI.ReadInteger('Main', 'ile_ammo', 25);
    for iter := 0 to ile_ammo do
    begin
      Nazwa_Ammo := program_INI.ReadString('Ammo' + IntToStr(iter), 'nazwa', '');
      StringList.Add(Nazwa_Ammo); { dodaje do listy nowe ammo }
    end;

  finally
    program_INI.Free;
  end;

  { tutaj cos można porobic żeby lista Default ammo była zczytywana nie tylko z ini ale z pro }
  with ComboBoxDefaultAmmo do
  begin
    Items.Assign(StringList);
    ItemIndex := 0;
  end;

end;

{ zlicza na podstawie pliku proto/../items.lst }
procedure TForm_Main.Update_ile_plikow_pro; { zlicza liczbę plików *.pro na bazie listy plików w items.lst }
var
  plikT: Textfile;
  NazwaPlikuPro: String[12];
begin
  Screen.Cursor := crHourGlass;
  if FileExists(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName) then
  begin
    AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
    Reset(plikT);
    While not Eof(plikT) do
    begin
      // Application.ProcessMessages;
      Readln(plikT, NazwaPlikuPro);
      Inc(Ile_plikow_pro);
    end;
    CloseFile(plikT);
  end;
  Screen.Cursor := crDefault;
end;

procedure TForm_Main.UpdateList;
var
  Item: TListItem;
  DualName: String;
  plikT: Textfile;
  NazwaPlikuPro: String[12];
  incremental: Integer; { zmienna do incrementacji wartosci podczas odczytu nazwy z pliku items.lst i odczytu z pliku proto_msg }
  incremental_string: string[8];
  // plik:file of Byte;

begin
  Lista_ammo;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    ReadOnlyAttr := program_INI.ReadString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
  finally
    program_INI.Free;
  end;

  // if not Assigned(Form_Splash) then
  // begin
  // Form_Splash:=TForm_Splash.Create(Application);
  // Form_Splash.Show;
  // Form_Splash.Update;
  // Form_Splash.Caption:=Application.Title+' v.'+wersja;
  // end;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';
  StatusBar1.Update;
  ProgressBar1.Max := Ile_plikow_pro;
  // Form_Splash.Progressbar_splash.Max:=ile_plikow_pro;

  Screen.Cursor := crHourGlass;
  ListViewFiles.Items.BeginUpdate;
  ListViewFiles.Items.Clear;

  incremental := 0;

  if FileExists(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName) then
  begin
    AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
    Reset(plikT);
    While not Eof(plikT) do
    begin
      // Application.ProcessMessages;
      Readln(plikT, NazwaPlikuPro);
      if FileExists(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) then
      begin
        if ReadOnlyAttr = '1' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000001); { ustawia atrybut readonly dla pliku pro }
        if ReadOnlyAttr = '0' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000020); { ustawia atrybut archive dla pliku pro }

        Item := ListViewFiles.Items.Add;
        Item.Caption := NazwaPlikuPro;
        Inc(incremental);
        if incremental > 14 then
        begin
          incremental_string := NazwaPlikuPro;
          incremental := StrToInt(incremental_string);
        end;

      end
      else
      begin
        Item := ListViewFiles.Items.Add;
        Item.Caption := NazwaPlikuPro; { 'file not exists'; }
        Inc(incremental);
        if incremental > 14 then
        begin
          incremental_string := NazwaPlikuPro;
          incremental := StrToInt(incremental_string);
        end;

      end;

      pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
      try
        DualName := pro_item_msg_INI.ReadString('Descriptions', IntToStr(100 * incremental), '');
        Item.SubItems.Add(DualName);
      finally
        pro_item_msg_INI.Free;
      end;

      if FileExists(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) then
      begin
        if FileGetAttr(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) = 1 then
          Item.SubItems.Add('-R-');
        if FileGetAttr(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) = 32 then
          Item.SubItems.Add('-A-');
      end
      else
      begin
        Item.SubItems.Add('');
      end;

      Item.ImageIndex := 1;

      // Form_Splash.Progressbar_splash.StepBy(1);
      // StatusBar1.Panels[0].Text:=Application.Title+' v.'+wersja;
      // StatusBar1.Panels[1].Text:='';
      ProgressBar1.StepBy(1);

    end;
    CloseFile(plikT);
    ProgressBar1.position := 0;
  end;

  ListViewFiles.Items.EndUpdate;
  Screen.Cursor := crDefault;

  // Form_Splash.Hide;
  // Form_Splash.Close;
  // Form_Splash:=nil;

  ActualIndex := 0; { ustawia na pierwszym elemencie w liscie }
  if Assigned(ListViewFiles.Items[ActualIndex]) then
  begin
    ListViewFiles.Items[ActualIndex].Focused := True;
    ListViewFiles.Items[ActualIndex].Selected := True;
    All_components_Visible;
    if not FileExists(F2Folder + sciezka_do_plikow_pro_items + '00000001.pro') then
    begin
      // ShowMessage('pierwszy plik, ktory MA nie istniec: '+F2Folder+sciezka_do_plikow_pro_items+NazwaPlikuPro);
      BitBtn_EDIT.Visible := True; // zeby był przycisk widoczny gdyby nie było tego pliku podczas uruchominia programu lub UpdateList
    end;
  end
  else
  begin
    All_components_Not_Visible;
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;

    EditWeight.Visible := False;
    EditPrice.Visible := False;
    StaticTextWeight.Visible := False;
    StaticTextPrice.Visible := False;

    BitBtnSave.Visible := False;
    BitBtnCancel.Visible := False;

    Edit_item_name.Text := '                                  NO FILE FOUND';
    Editor.Lines.Text := ('Nothing found');
    Editor.Enabled := False;
    Edit_item_name.Enabled := False;

    Edit_ItemID.Visible := False;
    Edit_ItemSize.Visible := False;

  end;

  // Lista_ammo;{Wyszukuje pliki *.pro ammo i robi wpisy do *.ini}{przeniesione do Form_Main.create}
end;

procedure TForm_Main.UpdateList_Items(rozmiar_pliku: Byte);
var
  Item: TListItem;
  SearchRec: TSearchRec;
  DualName: String;
  NazwaPliku: String[8];
  NazwaPlikuPro: String;
  // Tymcz:Integer;
  licznik: Integer;

  plikT: Textfile;
  pro_name: String[8];
  // incremental:Integer; {zmienna do incrementacji wartosci podczas odczytu nazwy z pliku items.lst i odczytu z pliku proto_msg}

begin
  // Lista_ammo;    {24-10-2006 -> do przetestowania czy może to byc wyłączone!!!!}
  licznik := 0;

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    ReadOnlyAttr := program_INI.ReadString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
    // showmessage('Atrybut = '+ReadOnlyAttr);
  finally
    program_INI.Free;
  end;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';

  ProgressBar1.Max := Ile_plikow_pro;

  Screen.Cursor := crHourGlass;
  ListViewFiles.Items.BeginUpdate;
  ListViewFiles.Items.Clear;

  if FindFirst(ActualFolder + '*.pro', (faArchive + faReadOnly), SearchRec) = 0 then
  begin
    NazwaPlikuPro := SearchRec.Name;

    ProgressBar1.StepBy(1);

    if SearchRec.Size = rozmiar_pliku then
    begin
      Inc(licznik);
      NazwaPliku := SearchRec.Name;
      NazwaPlikuPro := SearchRec.Name;

      if ReadOnlyAttr = '1' then
        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000001); { ustawia atrybut readonly dla pliku pro }
      if ReadOnlyAttr = '0' then
        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000020); { ustawia atrybut archive dla pliku pro }

      UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }
      AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
      Reset(plikT);
      While not Eof(plikT) do
      begin
        Readln(plikT, pro_name);
        if pro_name = NazwaPliku then
        begin
          Item := ListViewFiles.Items.Add;
          Item.Caption := SearchRec.Name;
          NazwaPlikuPro := F2Folder + sciezka_do_plikow_pro_items + pro_name + '.pro';

          pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
          try
            DualName := pro_item_msg_INI.ReadString('Descriptions', IntToStr((CzytajWartosc(NazwaPlikuPro, 4, 4))), '');
          finally
            pro_item_msg_INI.Free;
          end;

          Item.SubItems.Add(DualName);

          if FileExists(NazwaPlikuPro) then
          begin
            if FileGetAttr(NazwaPlikuPro) = 1 then
              Item.SubItems.Add('-R-');
            if FileGetAttr(NazwaPlikuPro) = 32 then
              Item.SubItems.Add('-A-');
          end
          else
            Item.SubItems.Add('');

          Item.ImageIndex := 1;
        end;
      end;
      CloseFile(plikT);

      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := SearchRec.Name + '   ' + DualName;
      StatusBar1.Update;
    end;

    while FindNext(SearchRec) = 0 do
    begin
      ProgressBar1.StepBy(1);

      NazwaPlikuPro := SearchRec.Name;

      if SearchRec.Size = rozmiar_pliku then
      begin
        Inc(licznik);
        NazwaPliku := SearchRec.Name;
        NazwaPlikuPro := SearchRec.Name;

        if ReadOnlyAttr = '1' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000001); { ustawia atrybut readonly dla pliku pro }
        if ReadOnlyAttr = '0' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000020); { ustawia atrybut archive dla pliku pro }

        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }
        AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
        Reset(plikT);
        While not Eof(plikT) do
        begin
          Readln(plikT, pro_name);
          if pro_name = NazwaPliku then
          begin
            Item := ListViewFiles.Items.Add;
            Item.Caption := SearchRec.Name;
            NazwaPlikuPro := F2Folder + sciezka_do_plikow_pro_items + pro_name + '.pro';

            pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
            try
              DualName := pro_item_msg_INI.ReadString('Descriptions', IntToStr((CzytajWartosc(NazwaPlikuPro, 4, 4))), '');
            finally
              pro_item_msg_INI.Free;
            end;

            Item.SubItems.Add(DualName);
            if FileExists(NazwaPlikuPro) then
            begin
              if FileGetAttr(NazwaPlikuPro) = 1 then
                Item.SubItems.Add('-R-');
              if FileGetAttr(NazwaPlikuPro) = 32 then
                Item.SubItems.Add('-A-');
            end
            else
              Item.SubItems.Add('');

            Item.ImageIndex := 1;
          end;
        end;
        CloseFile(plikT);
      end;
      StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
      StatusBar1.Panels[1].Text := SearchRec.Name + '   ' + DualName;
      StatusBar1.Update;
    end;
  end;
  ProgressBar1.position := 0;
  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';

  FindClose(SearchRec);
  ListViewFiles.Items.EndUpdate;
  Screen.Cursor := crDefault;

  if New_item_test = True then
    ActualIndex := licznik - 1 { ustawia na ostatnim elemencie w liscie }
  else
    ActualIndex := 0;

  New_item_test := False;

  if Assigned(ListViewFiles.Items[ActualIndex]) then
  begin
    ListViewFiles.Items[ActualIndex].Focused := True;
    ListViewFiles.Items[ActualIndex].Selected := True;
    ListViewFiles.SetFocus;
    All_components_Visible;
  end
  else
  begin
    All_components_Not_Visible;
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;

    EditWeight.Visible := False;
    EditPrice.Visible := False;
    StaticTextWeight.Visible := False;
    StaticTextPrice.Visible := False;

    BitBtnSave.Visible := False;
    BitBtnCancel.Visible := False;

    Edit_item_name.Text := '                                  NO FILE FOUND';
    Editor.Lines.Text := ('Nothing found');
    Editor.Enabled := False;
    Edit_item_name.Enabled := False;

    Edit_ItemID.Visible := False;
    Edit_ItemSize.Visible := False;

    ComboBoxInventoryFrame.ItemIndex := 0;
    ComboBoxGroundFrame.ItemIndex := 0;
  end;

end;

Procedure TForm_Main.Wypakowuj_plik_wg_rozmiaru(MainPath, path, nazwa_pliku: String); { wypakowuje wskazany plik z plikow *.dat }
begin
  repeat
    if nazwa_pliku[Length(nazwa_pliku)] = ' ' then
      Delete(nazwa_pliku, Length(nazwa_pliku), 1);
  until nazwa_pliku[Length(nazwa_pliku)] <> ' ';

  if FO1_active = False then
  begin
    if znajdz_plik(plik_patch000_dat, path + nazwa_pliku) <> 0 then
      wypakuj_plik(plik_patch000_dat, path + nazwa_pliku, IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed, MainPath + path)
    else if znajdz_plik(plik_master_dat, path + nazwa_pliku) <> 0 then
      wypakuj_plik(plik_master_dat, path + nazwa_pliku, IntToStr(plik_z_dat.unpackedsize), IntToStr(plik_z_dat.packedsize), IntToStr(plik_z_dat.position), plik_z_dat.compresed, MainPath + path)
  end;
  if FO1_active = True then
  begin
    WypakujFO1(plik_master_dat, path + nazwa_pliku);
  end;
end;

procedure TForm_Main.UpdateList_Items_and_unpack(rozmiar_pliku: Integer);
var
  Item: TListItem;
  SearchRec: TSearchRec;
  DualName: String;
  NazwaPliku: String[8];
  pro_name: String[8];
  NazwaPlikuPro: String;
  nazwa_pliku_pro: string[12];
  licznik: Integer;

  plikT: Textfile;

  // incremental:Integer; {zmienna do incrementacji wartosci podczas odczytu nazwy z pliku items.lst i odczytu z pliku proto_msg}

  plik: file of Byte; // do sprawdzania czy istnieje zanim bedzie wypakowany i ewentualnie skasowany jesli rozmiar nie taki jak trzeba
  // rozmiar:Integer;

  Time_start: TTime;
  Time_stop: TTime;
  czas, estimated_time: TTime;
  licznik_czasu: Integer;

begin
  Lista_ammo;
  licznik := 0;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';
  StatusBar1.Update;
  ProgressBar1.Max := Ile_plikow_pro;

  Screen.Cursor := crHourGlass;
  ListViewFiles.Items.BeginUpdate;
  ListViewFiles.Items.Clear;

  // najpierw wypakuj pliki jesli ich nie ma i sprawdzaj od razu rozmiar, a jesli rozmiar nie taki jak trzeba to skasuj, bo niepotrzebny
  UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }
  AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
  Reset(plikT);
  licznik_czasu := 0;
  Time_start := Now; { start liczenia czasu operacji sprawdzania i wypakowywania plików }
  While not Eof(plikT) do
  begin
    Application.ProcessMessages;
    Readln(plikT, nazwa_pliku_pro);
    ProgressBar1.StepBy(1);

    Inc(licznik_czasu);
    if not FileExists(F2Folder + sciezka_do_plikow_pro_items + nazwa_pliku_pro) then
    begin
      Time_stop := Now;
      czas := Ile_plikow_pro * (Time_stop - Time_start) / licznik_czasu - (Time_stop - Time_start);
      estimated_time := Ile_plikow_pro * (Time_stop - Time_start) / licznik_czasu;

      StatusBar1.Panels[0].Text := 'Estimated total time : ' + FormatDateTime('hh:nn:ss', estimated_time);
      StatusBar1.Panels[1].Text := 'Time left to end : ' + FormatDateTime('hh:nn:ss', czas);
      StatusBar1.Update;

      Wypakowuj_plik_wg_rozmiaru(F2Folder + '\data\', 'proto\items\', nazwa_pliku_pro { ,rozmiar_pliku } );

      UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + nazwa_pliku_pro, $00000020); { ustawia atrybut archive dla pliku pro }
      AssignFile(plik, F2Folder + sciezka_do_plikow_pro_items + nazwa_pliku_pro);
      Reset(plik);
      if FileSize(plik) <> rozmiar_pliku then
      begin
        CloseFile(plik);
        Erase(plik);
      end
      else
      begin
        CloseFile(plik);
        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + nazwa_pliku_pro, $00000001); { ustawia atrybut readOnly dla pliku pro }
      end;
    end;
  end;
  ProgressBar1.position := 0;
  Time_stop := Now;
  CloseFile(plikT);

  StatusBar1.Panels[0].Text := 'Total time: ' + FormatDateTime('hh:nn:ss', Time_stop - Time_start);
  StatusBar1.Panels[1].Text := 'Was not too long, was it?';
  StatusBar1.Update;

  Sleep(1500);

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';
  StatusBar1.Update;

  // incremental:=0; {zmienna do incrementacji wartosci podczas odczytu nazwy z pliku items.lst i odczytu z pliku proto_msg}
  if FindFirst(ActualFolder + '*.pro', (faArchive + faReadOnly), SearchRec) = 0 then
  begin
    // inc(incremental);
    NazwaPlikuPro := SearchRec.Name;
    // UstawAtrybutPliku(F2Folder+sciezka_do_plikow_pro_items+NazwaPlikuPro,$00000001); {ustawia atrybut readonly dla pliku pro}
    // else UstawAtrybutPliku(F2Folder+sciezka_do_plikow_pro_items+NazwaPlikuPro,$00000020);{ustawia atrybut archive dla pliku pro}

    if SearchRec.Size = rozmiar_pliku then
    begin
      Inc(licznik);
      NazwaPliku := SearchRec.Name;
      NazwaPlikuPro := SearchRec.Name;
      UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000001); { ustawia atrybut readonly dla pliku pro }

      UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }
      AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
      Reset(plikT);
      While not Eof(plikT) do
      begin
        // Application.ProcessMessages;
        Readln(plikT, pro_name);
        if pro_name = NazwaPliku then
        begin
          Item := ListViewFiles.Items.Add;
          Item.Caption := SearchRec.Name;
          NazwaPlikuPro := F2Folder + sciezka_do_plikow_pro_items + pro_name + '.pro';

          pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
          try
            DualName := pro_item_msg_INI.ReadString('Descriptions', IntToStr((CzytajWartosc(NazwaPlikuPro, 4, 4))), '');
          finally
            pro_item_msg_INI.Free;
          end;

          Item.SubItems.Add(DualName);
          if FileExists(NazwaPlikuPro) then
          begin
            if FileGetAttr(NazwaPlikuPro) = 1 then
              Item.SubItems.Add('-R-');
            if FileGetAttr(NazwaPlikuPro) = 32 then
              Item.SubItems.Add('-A-');
          end
          else
            Item.SubItems.Add('');

          Item.ImageIndex := 1;
        end;
      end;
      CloseFile(plikT);

      // Form_Splash.Memo_splash.Lines[ListViewFiles.ItemIndex]:=SearchRec.Name+'   '+DualName;
      // Form_Splash.Progressbar_splash.StepBy(1);
      // Form_Splash.Update;
      // StatusBar1.Panels[0].Text:='Total time: '+ TimeToStr(Time_stop-Time_start);
      // StatusBar1.Panels[1].Text:='Was not too long, was it?';
      ProgressBar1.StepBy(1);

    end;
    ProgressBar1.position := 0;

    while FindNext(SearchRec) = 0 do
    begin
      // inc(incremental);
      NazwaPlikuPro := SearchRec.Name;

      if SearchRec.Size = rozmiar_pliku then
      begin
        Inc(licznik);
        NazwaPliku := SearchRec.Name;
        NazwaPlikuPro := SearchRec.Name;
        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000001); { ustawia atrybut readonly dla pliku pro }

        UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }
        AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
        Reset(plikT);
        While not Eof(plikT) do
        begin
          // Application.ProcessMessages;
          Readln(plikT, pro_name);
          if pro_name = NazwaPliku then
          begin
            Item := ListViewFiles.Items.Add;
            Item.Caption := SearchRec.Name;
            NazwaPlikuPro := F2Folder + sciezka_do_plikow_pro_items + pro_name + '.pro';

            pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
            try
              DualName := pro_item_msg_INI.ReadString('Descriptions', IntToStr((CzytajWartosc(NazwaPlikuPro, 4, 4))), '');
            finally
              pro_item_msg_INI.Free;
            end;

            Item.SubItems.Add(DualName);
            if FileExists(NazwaPlikuPro) then
            begin
              if FileGetAttr(NazwaPlikuPro) = 1 then
                Item.SubItems.Add('-R-');
              if FileGetAttr(NazwaPlikuPro) = 32 then
                Item.SubItems.Add('-A-');
            end
            else
              Item.SubItems.Add('');

            Item.ImageIndex := 1;
          end;
        end;
        CloseFile(plikT);
        // DualName:=ReadIni(F2Folder+sciezka_do_pro_item_msg+pro_item_ini,'Descriptions',IntToStr(100*StrToInt(NazwaPliku)));
        // Item.SubItems.Add(DualName);
        // item.ImageIndex:=1;
      end;
      // Form_Splash.Memo_splash.Lines[ListViewFiles.ItemIndex]:=SearchRec.Name+'   '+DualName;
      // Form_Splash.Progressbar_splash.StepBy(1);
      // Form_Splash.Update;
      // StatusBar1.Panels[0].Text:='Total time: '+ TimeToStr(Time_stop-Time_start);
      // StatusBar1.Panels[1].Text:='Was not too long, was it?';
      ProgressBar1.StepBy(1);

    end;
    ProgressBar1.position := 0;

  end;
  FindClose(SearchRec);
  ListViewFiles.Items.EndUpdate;
  Screen.Cursor := crDefault;

  // Form_Splash.Hide;
  // Form_Splash.Close;
  // Form_Splash:=nil;

  if New_item_test = True then
    ActualIndex := licznik - 1 { ustawia na ostatnim elemencie w liscie }
  else
    ActualIndex := 0;
  New_item_test := False;
  if Assigned(ListViewFiles.Items[ActualIndex]) then
  begin
    ListViewFiles.Items[ActualIndex].Focused := True;
    ListViewFiles.Items[ActualIndex].Selected := True;
    ListViewFiles.SetFocus;
    All_components_Visible;
  end
  else
  begin
    All_components_Not_Visible;
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;

    EditWeight.Visible := False;
    EditPrice.Visible := False;
    StaticTextWeight.Visible := False;
    StaticTextPrice.Visible := False;

    BitBtnSave.Visible := False;
    BitBtnCancel.Visible := False;

    Edit_item_name.Text := '                                  NO FILE EXISTS';
    Editor.Lines.Text := ('Nothing found');
    Editor.Enabled := False;
    Edit_item_name.Enabled := False;

    Edit_ItemID.Visible := False;
    Edit_ItemSize.Visible := False;

    ComboBoxInventoryFrame.ItemIndex := 0;
    ComboBoxGroundFrame.ItemIndex := 0;
  end;
end;

procedure TForm_Main.UpdateList_and_unpack_all;
var
  Item: TListItem;
  DualName: String;
  plikT: Textfile;
  NazwaPlikuPro: String[12];
  incremental: Integer; { zmienna do incrementacji wartosci podczas odczytu nazwy z pliku items.lst i odczytu z pliku proto_msg }
  nazwa_pliku_pro: string[12];
  Time_start: TTime;
  Time_stop: TTime;
  czas: TTime;
  licznik: Integer;

begin
  Lista_ammo;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';
  StatusBar1.Update;
  ProgressBar1.Max := Ile_plikow_pro;

  Screen.Cursor := crHourGlass;
  ListViewFiles.Items.BeginUpdate;
  ListViewFiles.Items.Clear;

  // najpierw wypakuj pliki jesli ich nie ma i sprawdzaj od razu rozmiar, a jesli rozmiar nie taki jak trzeba to skasuj, bo niepotrzebny

  UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName, $00000020); { ustawia atrybut archive dla pliku items.lst }

  AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
  Reset(plikT);
  licznik := 0;
  Time_start := Now; { start liczenia czasu operacji sprawdzania i wypakowywania plików }
  While not Eof(plikT) do
  begin
    Application.ProcessMessages;
    Readln(plikT, nazwa_pliku_pro);
    ProgressBar1.StepBy(1);

    Inc(licznik);
    if not FileExists(F2Folder + sciezka_do_plikow_pro_items + nazwa_pliku_pro) then
    begin
      Time_stop := Now;
      czas := Ile_plikow_pro * (Time_stop - Time_start) / licznik - (Time_stop - Time_start);

      StatusBar1.Panels[1].Text := 'Time to end: ' + FormatDateTime('hh:nn:ss', czas);
      StatusBar1.Update;

      Wypakowuj_plik_wg_rozmiaru(F2Folder + '\data\', 'proto\items\', nazwa_pliku_pro { ,rozmiar_pliku } );
    end;
  end;
  ProgressBar1.position := 0;
  Time_stop := Now;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Time: ' + FormatDateTime('hh:nn:ss', Time_stop - Time_start);
  StatusBar1.Update;
  Sleep(1500);

  CloseFile(plikT);

  incremental := 0;

  if FileExists(F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName) then
  begin
    // showmessage('plik istnieje: '+F2Folder+sciezka_do_plikow_pro_items+Items_pro_LstFileName);  // for debug
    AssignFile(plikT, F2Folder + sciezka_do_plikow_pro_items + Items_pro_LstFileName);
    Reset(plikT);
    While not Eof(plikT) do
    begin
      Application.ProcessMessages;
      Readln(plikT, NazwaPlikuPro);
      // showmessage('plik proto o nazwie '+NazwaPlikuPro+' istnieje');          //for debug
      if FileExists(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) then
      begin
        // showmessage('plik proto o nazwie '+NazwaPlikuPro+' istnieje');          //for debug
        if ReadOnlyAttr = '1' then
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000001) { ustawia atrybut readonly dla pliku pro }
        else
          UstawAtrybutPliku(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro, $00000020); { ustawia atrybut archive dla pliku pro }

        Item := ListViewFiles.Items.Add;
        Item.Caption := NazwaPlikuPro;
        Inc(incremental);
      end
      else
      begin
        Item := ListViewFiles.Items.Add;
        Item.Caption := NazwaPlikuPro; { 'file not exists'; }
        Inc(incremental);
      end;

      pro_item_msg_INI := TMemIniFile.Create(F2Folder + sciezka_do_pro_item_msg + pro_item_ini, TEncoding.UTF8);
      try
        DualName := pro_item_msg_INI.ReadString('Descriptions', IntToStr(100 * incremental), '');
      finally
        pro_item_msg_INI.Free;
      end;

      Item.SubItems.Add(DualName);
      if FileExists(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) then
      begin
        if FileGetAttr(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) = 1 then
          Item.SubItems.Add('-R-');
        if FileGetAttr(F2Folder + sciezka_do_plikow_pro_items + NazwaPlikuPro) = 32 then
          Item.SubItems.Add('-A-');
      end
      else
        Item.SubItems.Add('');

      Item.ImageIndex := 1;
    end;

    /// ++++++++++++++++++++++++++++++++++
    { While not Eof(plikT) do
      begin
      Readln(plikT,pro_name);
      if pro_name=NazwaPliku then
      begin
      item:=ListViewFiles.Items.Add;
      item.Caption:=SearchRec.Name;
      NazwaPlikuPro:=F2Folder+sciezka_do_plikow_pro_items+pro_name+'.pro';

      pro_item_msg_INI := TMemIniFile.Create(F2Folder+sciezka_do_pro_item_msg+pro_item_ini, TEncoding.UTF8);
      try
      DualName:=pro_item_msg_INI.ReadString('Descriptions',IntToStr((CzytajWartosc(NazwaPlikuPro,4,4))),'');
      finally
      pro_item_msg_INI.Free;
      end;

      Item.SubItems.Add(DualName);
      if FileExists(NazwaPlikuPro) then
      begin
      if FileGetAttr(NazwaPlikuPro)=1 then Item.SubItems.Add('-R-');
      if FileGetAttr(NazwaPlikuPro)=32 then Item.SubItems.Add('-A-');
      end
      else
      Item.SubItems.Add('');

      item.ImageIndex:=1;
      end;
      end; }
    // +++++++++++++++++++++++++++++++++++++
    CloseFile(plikT);
  end;

  // Form_Splash.Progressbar_splash.StepBy(1);
  // StatusBar1.Panels[0].Text:=Application.Title+' v.'+wersja;
  // StatusBar1.Panels[1].Text:='Time: '+ TimeToStr(Time_stop-Time_start);
  ProgressBar1.StepBy(1);

  ListViewFiles.Items.EndUpdate;
  Screen.Cursor := crDefault;

  // Form_Splash.Hide;
  // Form_Splash.Close;
  // Form_Splash:=nil;

  ActualIndex := 0; { ustawia na pierwszym elemencie w liscie }
  if Assigned(ListViewFiles.Items[ActualIndex]) then
  begin
    ListViewFiles.Items[ActualIndex].Focused := True;
    ListViewFiles.Items[ActualIndex].Selected := True;
    All_components_Visible;
  end
  else
  begin
    All_components_Not_Visible;
    TabSheetArmor.TabVisible := False;
    TabSheetContainer.TabVisible := False;
    TabSheetDrug.TabVisible := False;
    TabSheetWeapon.TabVisible := False;
    TabSheetAmmo.TabVisible := False;
    TabSheetMisc.TabVisible := False;
    TabSheetKey.TabVisible := False;

    EditWeight.Visible := False;
    EditPrice.Visible := False;
    StaticTextWeight.Visible := False;
    StaticTextPrice.Visible := False;

    BitBtnSave.Visible := False;
    BitBtnCancel.Visible := False;

    Edit_item_name.Text := '                                  NO FILE FOUND';
    Editor.Lines.Text := ('Nothing found');
    Editor.Enabled := False;
    Edit_item_name.Enabled := False;

    Edit_ItemID.Visible := False;
    Edit_ItemSize.Visible := False;

  end;
  ProgressBar1.position := 0;
  // Lista_ammo;{Wyszukuje pliki *.pro ammo i robi wpisy do *.ini}{przeniesione do Form_Main.create}
end;

{ ++++++++++++++++++++++++++++++++++++++++++++++++++++++-----------------------------++++++++++++++++++++++++++++ }
{ ++++++++++++++++++++++++++++++++++++++++++++++++++++++-----------------------------++++++++++++++++++++++++++++ }
{ ++++++++++++++++++++++++++++++++++++++++++++++++++++++-----------------------------++++++++++++++++++++++++++++ }

procedure TForm_Main.About1Click(Sender: TObject);
begin
  if not Assigned(AboutBox) then
    AboutBox := TAboutbox.Create(Application);
  AboutBox.Show;
end;

procedure TForm_Main.ComboBoxDefaultAmmoKeyPress(Sender: TObject; var Key: Char);
var
  linia: string;
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnCancel.Enabled := True;

  Save1.Enabled := True;
  linia := linia + Key;
end;

procedure TForm_Main.Edit_item_nameClick(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnCancel.Enabled := True;
  Save1.Enabled := True;
end;

procedure TForm_Main.ComboBoxInventoryFrameChange(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  // BitBtnReset.Enabled:=True;
  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;

  Show_Frm(NazwaPlikuObrazka_FRM, 1);
end;

procedure TForm_Main.ComboBoxGroundFrameChange(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  // BitBtnReset.Enabled:=True;
  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;

  Show_Frm(NazwaPlikuObrazka_FRM, 2);
end;

procedure TForm_Main.archive1Click(Sender: TObject);
begin
  readonly1.Checked := False;
  archive1.Checked := True;
  ReadOnlyAttr := '0';
  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    program_INI.WriteString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
  finally
    program_INI.Free;
  end;
  UpdateList;
end;

procedure TForm_Main.readonly1Click(Sender: TObject);
begin
  readonly1.Checked := True;
  archive1.Checked := False;
  ReadOnlyAttr := '1';
  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    program_INI.WriteString('Main', 'ReadOnlyAttr', ReadOnlyAttr);
  finally
    program_INI.Free;
  end;
  UpdateList;
end;

procedure TForm_Main.Editprotomsg1Click(Sender: TObject);
begin
  if not FileExists(F2Folder + sciezka_do_pro_item_msg + 'proto.msg') then
  begin
    ShowMessage('"proto.msg" not exists');
  end
  else
  begin
    if not Assigned(Form_Edit_msg) then
      Form_Edit_msg := TForm_Edit_msg.Create(Application);
    Form_Edit_msg.Show;
    // Form_Main.Hide;
    Form_Main.Enabled := False;
  end;
  // WinExec(LPCSTR('notepad.exe '+'readme.txt'),UINT(1));
end;

procedure TForm_Main.ComboBox1Change(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  // BitBtnReset.Enabled:=True;
  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;

  Show_Frm(NazwaPlikuObrazka_FRM, 3);
end;

procedure TForm_Main.ComboBox2Change(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  // BitBtnReset.Enabled:=True;
  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;

  Show_Frm(NazwaPlikuObrazka_FRM, 4);
end;

procedure TForm_Main.ComboBox_CriticalFailChange(Sender: TObject);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.All_components_Not_Visible;
begin
  with Image5 do
  begin
    Picture := nil;
  end;

  with Image6 do
  begin
    Picture := nil;
  end;

  ListViewFiles.Visible := False;
  PageControl1.Visible := False;
  // BitBtnSave.Visible:=False;

  Label49.Visible := False; // dodane 11-06-2008

  Label26.Visible := False;
  Label31.Visible := False;
  Label9.Visible := False;
  Label_material.Visible := False;
  Label32.Visible := False;

  StaticTextWeight.Visible := False;
  StaticTextPrice.Visible := False;
  StaticText1.Visible := False;
  StaticText2.Visible := False;

  ComboBoxInventoryFrame.Visible := False;
  ComboBoxGroundFrame.Visible := False;
  ComboBox_Material_Type.Visible := False;
  ComboBox_Scripts.Visible := False;

  Edit_ItemID.Visible := False;
  Edit_ItemSize.Visible := False;
  EditWeight.Visible := False;
  EditPrice.Visible := False;

  Editor.Visible := False;
  Image1.Visible := False;
  Image2.Visible := False;

  Edit_item_name.Text := 'File not exists';
  BitBtn_EDIT.Visible := False;
  BitBtnSave.Visible := False;
  BitBtnCancel.Visible := False;

  BitBtn1.Visible := False;
  Edit_Search.Visible := False;
  Edit_item_name.Visible := False;

end;

procedure TForm_Main.All_components_Visible;
var
  Rct: TRect;
begin

  // rysowanie ramek wokol komponentów Image itemow
  with Image5 do
  begin
    if changed_Background = True then // dodane 17-02-2010
    begin
      Picture := nil;
      Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
      Rct.Top := 0;
      Rct.Left := 0;
      Rct.Right := Width;
      Rct.Bottom := Height;
      Canvas.FillRect(Rct);
      Canvas.Rectangle(0, 0, 215, 147);
    end
    else
    begin
      Picture := nil;
      Canvas.Brush.Color := clBtnFace;
      Canvas.Rectangle(0, 0, 215, 147);
    end;
  end;

  with Image6 do
  begin
    if changed_Background = True then // dodane 17-02-2010
    begin
      Picture := nil;
      Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
      Rct.Top := 0;
      Rct.Left := 0;
      Rct.Right := Width;
      Rct.Bottom := Height;
      Canvas.FillRect(Rct);
      Canvas.Rectangle(0, 0, 215, 147);
    end
    else
    begin
      Picture := nil;
      Canvas.Brush.Color := clBtnFace;
      Canvas.Rectangle(0, 0, 215, 147);
    end;
  end;

  ListViewFiles.Visible := True;
  PageControl1.Visible := True;
  // BitBtnSave.Visible:=True;

  Label49.Visible := True; // dodane 11-06-2008
  Label26.Visible := True;
  Label31.Visible := True;
  Label9.Visible := True;
  Label_material.Visible := True;
  Label32.Visible := True;

  StaticTextWeight.Visible := True;
  StaticTextPrice.Visible := True;
  StaticText1.Visible := True;
  StaticText2.Visible := True;

  ComboBoxInventoryFrame.Visible := True;
  ComboBoxGroundFrame.Visible := True;
  ComboBox_Material_Type.Visible := True;
  ComboBox_Scripts.Visible := True;

  Edit_ItemID.Visible := True;
  Edit_ItemSize.Visible := True;

  EditWeight.Visible := True;
  EditPrice.Visible := True;

  Editor.Visible := True;
  Image1.Visible := True;
  Image2.Visible := True;

  BitBtn1.Visible := True;
  Edit_Search.Visible := True;
  Edit_item_name.Visible := True;

end;

procedure TForm_Main.All1Click(Sender: TObject);
begin
  UpdateList;
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Armor1Click(Sender: TObject);
begin
  UpdateList_Items(129);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Weapon1Click(Sender: TObject);
begin
  Form_Main.Enabled := False;
  UpdateList_Items(122);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
  Form_Main.Enabled := True;
end;

procedure TForm_Main.Ammo1Click(Sender: TObject);
begin
  UpdateList_Items(81);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Drugs1Click(Sender: TObject);
begin
  UpdateList_Items(125);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Misc1Click(Sender: TObject);
begin
  UpdateList_Items(69);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Keys1Click(Sender: TObject);
begin
  UpdateList_Items(61);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Container1Click(Sender: TObject);
begin
  UpdateList_Items(65);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

// unpacking files

procedure TForm_Main.Allfiles1Click(Sender: TObject);
begin
  UpdateList_and_unpack_all;
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Armor2Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(129);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Weapon2Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(122);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Ammo2Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(81);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Drug1Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(125);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Misc2Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(69);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Container2Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(65);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Key1Click(Sender: TObject);
begin
  UpdateList_Items_and_unpack(61);
  BitBtnSave.Enabled := False;
  BitBtnCancel.Enabled := False;
end;

procedure TForm_Main.Enable1Click(Sender: TObject);
begin
  if Disable1.Checked = True then
  begin
    Enable1.Checked := True;
    Disable1.Checked := False;
    // use_master_dat:=true;
    use_master_dat := False;
  end;
end;

procedure TForm_Main.Disable1Click(Sender: TObject);
begin
  if Enable1.Checked = True then
  begin
    Enable1.Checked := False;
    Disable1.Checked := True;
    // use_master_dat:=false;
    use_master_dat := True;
  end;
end;

function ExecuteFile(const NazwaPliku, Parametry, DomyslnyFolder: string; Tryb: Integer): THandle;
begin
  ExecuteFile := ShellExecute(Application.MainForm.Handle, nil, PChar(NazwaPliku), PChar(Parametry), PChar(DomyslnyFolder), Tryb);
end;

procedure TForm_Main.Readme1Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'https://ammo-mod.fmcx.pl/f2wedit_help/f2wedit_readme.html', nil, nil, SW_SHOWNORMAL);

  // if jezyk_gry='pl' then
  // begin
  // if not FileExists('f2wedit_readme.html') then
  // begin
  // ShowMessage('File "f2wedit_readme.html" not found!');
  // end
  // else
  // begin
  // ExecuteFile('f2wedit_readme.html','' ,'',SW_NORMAL);
  { if not Assigned(Form_Readme) then
    Form_Readme:=TForm_Readme.Create(Application);
    Form_Readme.Show;
    //      Form_Main.Hide;
    Form_Main.Enabled:=False;
  }
  // end;
  // end
  // else
  // begin
  // if not FileExists('f2wedit_readme_EN.html') then
  // begin
  // ShowMessage('File "f2wedit_readme_EN.html" not found!');
  // end
  // else
  // begin
  // ExecuteFile('f2wedit_readme_EN.html','' ,'',SW_NORMAL);
  { if not Assigned(Form_Readme) then
    Form_Readme:=TForm_Readme.Create(Application);
    Form_Readme.Show;
    //      Form_Main.Hide;
    Form_Main.Enabled:=False;
  }
  // end;
  // end
end;

procedure TForm_Main.ComboBox_CriticalFailDropDown(Sender: TObject);
var
  cbx: TComboBox;
  i, W, t: Integer;

  bmp: TBitmap;
begin
  cbx := TComboBox(Sender);

  // potrzebujemy tymczasowego obiektu TCanvas (bo nie można użyć ComboBox.Canvas), więc tworzymy bitmapę
  bmp := TBitmap.Create;
  // przypisujemy czcionkę z kontrolki combobox
  bmp.Canvas.Font := cbx.Font;

  W := 0;
  for i := 0 to cbx.Items.Count - 1 do
  begin
    t := bmp.Canvas.TextWidth(cbx.Items[i]);
    if t > W then
      W := t;
  end;

  bmp.Free();

  // dodajemy szerokość ramki i odstęp tekstu od ramki
  Inc(W, 1 + 2 + 2 + 1); // 1 piksel na ramkę + 2 piksele na odstęp, razy 2 bo z lewej i prawej strony

  // jeśli pozycji na liście jest więcej niż się zmieści w okienku...
  if cbx.Items.Count > cbx.DropDownCount then
    Inc(W, GetSystemMetrics(SM_CXVSCROLL)); // ...to rozszerzamy o szerokość pionowego suwaka

  // if w>650 then w:=650;

  SendMessage(cbx.Handle, CB_SETDROPPEDWIDTH, W, 0);
end;

procedure TForm_Main.ComboBox_FireSoundIDDropDown(Sender: TObject);

var
  cbx: TComboBox;
  i, W, t: Integer;

  bmp: TBitmap;
begin
  cbx := TComboBox(Sender);

  // potrzebujemy tymczasowego obiektu TCanvas (bo nie można użyć ComboBox.Canvas), więc tworzymy bitmapę
  bmp := TBitmap.Create;
  // przypisujemy czcionkę z kontrolki combobox
  bmp.Canvas.Font := cbx.Font;

  W := 0;
  for i := 0 to cbx.Items.Count - 1 do
  begin
    t := bmp.Canvas.TextWidth(cbx.Items[i]);
    if t > W then
      W := t;
  end;

  bmp.Free();

  // dodajemy szerokość ramki i odstęp tekstu od ramki
  Inc(W, 1 + 2 + 2 + 1); // 1 piksel na ramkę + 2 piksele na odstęp, razy 2 bo z lewej i prawej strony

  // jeśli pozycji na liście jest więcej niż się zmieści w okienku...
  if cbx.Items.Count > cbx.DropDownCount then
    Inc(W, GetSystemMetrics(SM_CXVSCROLL)); // ...to rozszerzamy o szerokość pionowego suwaka

  // if w>650 then w:=650;

  SendMessage(cbx.Handle, CB_SETDROPPEDWIDTH, W, 0);
end;

procedure TForm_Main.BitBtnCancelClick(Sender: TObject);
begin
  // use_master_dat:=true;
  use_master_dat := False;
  ShowSelected(Selected_Item);
  // use_master_dat:=false;
  use_master_dat := True;

  BitBtnSave.Enabled := False;
  BitBtnSave.Visible := False;

  BitBtnCancel.Enabled := False;
  BitBtnCancel.Visible := False;

  Save1.Enabled := False;

  ListViewFiles.Enabled := True;

  New1.Enabled := True;
  Ustawienia1.Enabled := True;
  Ustawienia2.Enabled := True;
  Help1.Enabled := True;

  Image1.Update;
  Image2.Update;

  ListViewFiles.SetFocus;

end;

procedure TForm_Main.Checkforupdate1Click(Sender: TObject);
begin
  if FileExists(ExtractFilePath(Application.ExeName) + '\f2wedit_updater.exe') then
    ShellExecute(Handle, 'open', 'f2wedit_updater.exe', nil, '', SW_SHOWNORMAL)
  else
  begin
    if MessageBox(Handle, 'Unfortunately "F2wedit Updater" is missing. You will be redirected to the web-site for downloading neccessary file.', 'Downloading file.', MB_YESNO + MB_ICONQUESTION) = IdYes
    then
      ShellExecute(Handle, 'open', 'https://ammo-mod.fmcx.pl/f2wedit/f2wedit_updater.zip', nil, nil, SW_SHOWNORMAL);

    // ShellExecute(Handle,'open','https://ammo-mod.fmcx.pl/f2wedit/f2wedit_updater.zip',nil,nil,SW_SHOWNORMAL);
  end;

  { If not Assigned(Form_Update) then
    begin
    Form_Update:=TForm_Update.Create(nil);   // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
    Form_Update.ShowModal;
    end
    else
    begin
    Form_Update.Close;
    Form_Update.Destroy;
    Form_Update:=TForm_Update.Create(nil);         // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
    Form_Update.ShowModal;
    end;
  }
end;

procedure TForm_Main.Saveasbmp1Click(Sender: TObject);
var
  i, j: Integer;
  col: DWORD;
  R, B, G: Byte;
  // nazwa_obrazka:String[8];
begin
  Image1.Picture.Bitmap.PixelFormat := pf24bit;
  for i := 0 to Image1.Width - 1 do
    for j := 0 to Image1.Height - 1 do
    begin
      col := Image1.Picture.Bitmap.Canvas.Pixels[i, j];
      R := GetRValue(col);
      G := GetGValue(col);
      B := GetBValue(col);
      if (R = 65) and (G = 110) and (B = 155) then
      begin
        R := 255;
        G := 255;
        B := 255;
        Image1.Picture.Bitmap.Canvas.Pixels[i, j] := RGB(R, G, B);
      end;
    end;

  if not DirectoryExists(F2Folder + '\data\art\inven\bmp\') then
    ForceDirectories(F2Folder + '\data\art\inven\bmp\');
  SavePictureDialog1.FileName := F2Folder + '\data\art\inven\bmp\' + ExtractFileName(ComboBoxInventoryFrame.Items[ComboBoxInventoryFrame.ItemIndex]) + '.bmp';

  if SavePictureDialog1.Execute then
  begin
    Image1.Picture.Bitmap.PixelFormat := pf8bit;

    Image1.Picture.SaveToFile(SavePictureDialog1.FileName);
  end;

  Image1.Picture.Bitmap.PixelFormat := pf24bit;
  for i := 0 to Image1.Width - 1 do
    for j := 0 to Image1.Height - 1 do
    begin
      col := Image1.Picture.Bitmap.Canvas.Pixels[i, j];
      R := GetRValue(col);
      G := GetGValue(col);
      B := GetBValue(col);
      if (R = 255) and (G = 255) and (B = 255) then
      begin
        R := 65;
        G := 110;
        B := 155;
        Image1.Picture.Bitmap.Canvas.Pixels[i, j] := RGB(R, G, B);
      end;
    end;
end;

procedure TForm_Main.Saveasbmp2Click(Sender: TObject);
var
  i, j: Integer;
  col: DWORD;
  R, B, G: Byte;
  // nazwa_obrazka:String[8];
begin
  Image2.Picture.Bitmap.PixelFormat := pf24bit;
  for i := 0 to Image2.Width - 1 do
    for j := 0 to Image2.Height - 1 do
    begin
      col := Image2.Picture.Bitmap.Canvas.Pixels[i, j];
      R := GetRValue(col);
      G := GetGValue(col);
      B := GetBValue(col);
      if (R = 65) and (G = 110) and (B = 155) then
      begin
        R := 255;
        G := 255;
        B := 255;
        Image2.Picture.Bitmap.Canvas.Pixels[i, j] := RGB(R, G, B);
      end;
    end;

  if not DirectoryExists(F2Folder + '\data\art\items\bmp\') then
    ForceDirectories(F2Folder + '\data\art\items\bmp\');
  SavePictureDialog2.FileName := F2Folder + '\data\art\items\bmp\' + ExtractFileName(ComboBoxGroundFrame.Items[ComboBoxGroundFrame.ItemIndex]) + '.bmp';

  if SavePictureDialog2.Execute then
  begin
    Image2.Picture.Bitmap.PixelFormat := pf8bit;

    Image2.Picture.SaveToFile(SavePictureDialog2.FileName);
  end;

  Image2.Picture.Bitmap.PixelFormat := pf24bit;
  for i := 0 to Image2.Width - 1 do
    for j := 0 to Image2.Height - 1 do
    begin
      col := Image2.Picture.Bitmap.Canvas.Pixels[i, j];
      R := GetRValue(col);
      G := GetGValue(col);
      B := GetBValue(col);
      if (R = 255) and (G = 255) and (B = 255) then
      begin
        R := 65;
        G := 110;
        B := 155;
        Image2.Picture.Bitmap.Canvas.Pixels[i, j] := RGB(R, G, B);
      end;
    end;
  // ShowMessage('Disabled because not fully implemented yet. Will be in next version.')
end;

procedure TForm_Main.Homepage1Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'https://ammo-mod.fmcx.pl', nil, nil, SW_SHOWNORMAL);
end;

procedure TForm_Main.Saveasbmp32bit1Click(Sender: TObject);
begin
  if SavePictureDialog1.Execute then
  begin
    Image1.Picture.Bitmap.PixelFormat := pf32bit;
    Image1.Picture.SaveToFile(SavePictureDialog1.FileName);
  end;
end;

procedure TForm_Main.Saveimageasbmp32bit1Click(Sender: TObject);
begin
  if SavePictureDialog2.Execute then
  begin
    Image2.Picture.Bitmap.PixelFormat := pf32bit;
    Image2.Picture.SaveToFile(SavePictureDialog2.FileName);
  end;
end;

procedure TForm_Main.Image1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
// var // R, G, B: Byte;
// col:DWORD;
begin
  { col := Image1.Picture.Bitmap.Canvas.Pixels[X, Y];
    R := GetRValue(Col);
    G := GetGValue(Col);
    B := GetBValue(Col);
    Label52.Caption:=IntToStr(R)+', '+IntToStr(G)+', '+IntToStr(B);
  }
  Image1.Hint := 'Right click to save image to *.bmp' + #10#13 + 'Image size: ' + IntToStr(Image1.Width) + ' x ' + IntToStr(Image1.Height);
  // Label52.Caption:=
end;

procedure TForm_Main.Image2MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
// var R, G, B: Byte;
// col:DWORD;
begin
  { col := Image1.Picture.Bitmap.Canvas.Pixels[X, Y];
    R := GetRValue(Col);
    G := GetGValue(Col);
    B := GetBValue(Col);
    Label52.Caption:=IntToStr(R)+', '+IntToStr(G)+', '+IntToStr(B);
  }
  Image2.Hint := 'Right click to save image to *.bmp' + #10#13 + 'Image size: ' + IntToStr(Image2.Width) + ' x ' + IntToStr(Image2.Height);
  // Label52.Caption:=
end;

procedure TForm_Main.PopupMenu1Popup(Sender: TObject);
begin
  Properties1.Caption := 'Image size: ' + IntToStr(Image1.Width) + ' x ' + IntToStr(Image1.Height);
end;

procedure TForm_Main.PopupMenu2Popup(Sender: TObject);
begin
  Properties2.Caption := 'Image size: ' + IntToStr(Image2.Width) + ' x ' + IntToStr(Image2.Height);
end;

/// ///////////////////////////////////////////////////////
/// / FO1 DAT unpacker /////////////////////////
/// /////////////////////////////////////////////////////
function TForm_Main.ReadReverseDD(var f: file): longint;
var
  B: Byte;
  res: longint;
  a: array [1 .. 4] of Byte absolute res;
begin
  res := 0;
  blockread(f, res, 4);
  B := a[1];
  a[1] := a[4];
  a[4] := B;
  B := a[2];
  a[2] := a[3];
  a[3] := B;
  Result := res;
end;

function TForm_Main.ReadString(var f: file): string;
var
  B: Byte;
  res: string[255];
begin
  Result := '';
  blockread(f, B, 1);
  blockread(f, res[1], B);
  SetLength(res, B);
  ReadString := res;
end;

function TForm_Main.TrailZeros(d: longint): string;
var
  i: Byte;
begin
  Result := IntToStr(d);
  for i := Length(Result) + 1 to 10 do
    Result := ' ' + Result;
end;

procedure TForm_Main.Unpack(len: Integer);
var
  bytesToRead: Word;
  c2: Integer;
  bytesLeft: Integer;
begin
  while len > 0 do
  begin
    blockread(f, bytesToRead, 2);
    bytesToRead := (lo(bytesToRead) shl 8) + hi(bytesToRead);
    bytesLeft := bytesToRead and $7FFF;
    if bytesToRead and $8000 <> 0 then
    begin
      // copy bytesLeft into output stream
      blockread(f, buffer^, bytesLeft, c2);
    end
    else
    begin
      // unpack bytesLeft
      c2 := LzUnSquash(f, buffer^, bytesLeft);
    end;
    blockwrite(f1, buffer^, c2);
    dec(len, c2);
  end;
end;

procedure TForm_Main.MyCreateDir(s: string);
var
  i: Integer;
  p, R: string;
begin
  if s = '' then
    Exit;
  if s[Length(s)] <> '\' then
    s := s + '\';
  R := '';
  i := 1;
  while i <> 0 do
  begin
    i := Pos('\', s);
    if i <> 0 then
    begin
      p := copy(s, 1, i - 1);
      Delete(s, 1, i);
      R := R + p + '\';
      CreateDir(R);
      // CreateDir(r);
    end;
  end;
end;

procedure TForm_Main.CopyPlik(var ffrom: file; sto: string; l, att: longint);
var
  R: Integer;
begin
  // write(sto,' ');
  MyCreateDir(ExtractFileDir(sto));
  // ShowMessage(sto);
  AssignFile(f1, sto);
  // assign (f1, sto);
  Rewrite(f1, 1);

  if att = $20 then
  begin
    // write (#9'plain file  ');
    while l <> 0 do
    begin
      if l > bufSize then
        R := bufSize
      else
        R := l;
      blockread(ffrom, buffer^, R, R);
      blockwrite(f1, buffer^, R);
      // write('.');
      l := l - R;
    end;
  end
  else if att = $40 then
  begin
    // write (#9'packed file  ');
    Unpack(l);
  end;

  // writeln;
  CloseFile(f1);
end;

Procedure TForm_Main.WypakujFO1(dat_file: String; sciezka_plik: String);
var
  s, s1, s2: string[255];
  att, sp, fl: Integer;
  oldPos: Integer;

begin
  FileMode := 0;
  try
    s2 := sciezka_plik + #0;

    op := 2;

    AssignFile(f, dat_file);
    Reset(f, 1);
    GetMem(buffer, bufSize);

    DirCnt := ReadReverseDD(f);

    ReadReverseDD(f);
    ReadReverseDD(f);
    ReadReverseDD(f);
    for i := 1 to DirCnt do
      dirs[i] := ReadString(f);

    for i := 1 to DirCnt do
    begin
      FileCnt := ReadReverseDD(f);
      ReadReverseDD(f);
      ReadReverseDD(f);
      ReadReverseDD(f);
      for j := 1 to FileCnt do
      begin
        s := ReadString(f);
        att := ReadReverseDD(f);
        sp := ReadReverseDD(f); { startpos }
        fl := ReadReverseDD(f);
        ReadReverseDD(f);

        if dirs[i] = '.' then
          s1 := s
        else
          s1 := dirs[i] + '\' + s;

        s1 := s1 + #0;
        if ((op = 2) and (StrLIComp(PAnsiChar(@s1[1]), PAnsiChar(@s2[1]), Length(s2) - 1) = 0)) then
        begin
          Delete(s1, Length(s1), 1);
          oldPos := filePos(f);
          Seek(f, sp);
          CopyPlik(f, F2Folder + '\DATA\' + s1, fl, att);
          Seek(f, oldPos);
        end;
      end;
    end;

    FreeMem(buffer, bufSize);
    CloseFile(f);
  except
    on e: Exception do
    begin
      // writeln;
      // writeln ('Error: ', E.Message);
    end;
  end;
  FileMode := 2;
end;

procedure TForm_Main.ExtractFRMfiles1Click(Sender: TObject);
var
  iter: Integer;
begin
  // wypakuj FO1/2 FRM-y
  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Stage 1 of 2: Extracting inventory FRMs...';
  StatusBar1.Update;
  ProgressBar1.Max := ComboBoxInventoryFrame.Items.Count - 1;

  ListViewFiles.Items.BeginUpdate;
  Screen.Cursor := crHourGlass;

  for iter := 0 to ComboBoxInventoryFrame.Items.Count - 1 do
  begin
    Application.ProcessMessages;

    NazwaPlikuObrazka_FRM := F2Folder + sciezka_do_plikow_art_inven_lst + ComboBoxInventoryFrame.Items[iter];

    repeat
      if NazwaPlikuObrazka_FRM[Length(NazwaPlikuObrazka_FRM)] = ' ' then
        Delete(NazwaPlikuObrazka_FRM, Length(NazwaPlikuObrazka_FRM), 1);
    until NazwaPlikuObrazka_FRM[Length(NazwaPlikuObrazka_FRM)] <> ' ';

    if not FileExists(NazwaPlikuObrazka_FRM) then
    begin
      Wypakowuj_plik(F2Folder + '\data\', 'art\inven\', ComboBoxInventoryFrame.Items[iter]);
    end;

    StatusBar1.Panels[1].Text := 'extracting: ' + ComboBoxInventoryFrame.Items[iter];
    ProgressBar1.StepBy(1);
  end;

  StatusBar1.Update;

  Sleep(1500);

  ProgressBar1.position := 0;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Stage 2 of 2: Extracting ground FRMs...';
  StatusBar1.Update;
  Screen.Cursor := crDefault;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';
  StatusBar1.Update;
  ProgressBar1.Max := ComboBoxGroundFrame.Items.Count - 1;

  Screen.Cursor := crHourGlass;

  for iter := 0 to ComboBoxGroundFrame.Items.Count - 1 do
  begin
    Application.ProcessMessages;

    NazwaPlikuObrazka_FRM := F2Folder + sciezka_do_plikow_art_items_lst + ComboBoxGroundFrame.Items[iter];

    repeat
      if NazwaPlikuObrazka_FRM[Length(NazwaPlikuObrazka_FRM)] = ' ' then
        Delete(NazwaPlikuObrazka_FRM, Length(NazwaPlikuObrazka_FRM), 1);
    until NazwaPlikuObrazka_FRM[Length(NazwaPlikuObrazka_FRM)] <> ' ';

    if not FileExists(NazwaPlikuObrazka_FRM) then
    begin
      Wypakowuj_plik(F2Folder + '\data\', 'art\items\', ComboBoxGroundFrame.Items[iter]);
    end;

    StatusBar1.Panels[1].Text := 'extracting: ' + ComboBoxGroundFrame.Items[iter];
    ProgressBar1.StepBy(1);
  end;

  StatusBar1.Update;

  StatusBar1.Panels[1].Text := 'Finished!';

  Sleep(1500);

  ProgressBar1.position := 0;

  ListViewFiles.Items.EndUpdate;

  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := '';
  StatusBar1.Update;
  Screen.Cursor := crDefault;

end;

procedure TForm_Main.CheckBoxUse_ContMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;
  Save1.Enabled := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.Options1Click(Sender: TObject);
begin
  All_components_Not_Visible;

  FO1_active := False;
  use_master_dat := True;

  Form_Main.Show;
  Form_Main.Update;
  Sleep(100);
  StatusBar1.Panels[0].Text := Application.Title + ' v.' + wersja;
  StatusBar1.Panels[1].Text := 'Reload F2wedit ...';
  StatusBar1.Update;

  If not Assigned(Form_Select_Dat_Files) then
  begin
    Form_Select_Dat_Files := TForm_Select_Dat_Files.Create(nil); // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
    Form_Select_Dat_Files.ShowModal;
  end
  else
  begin
    Form_Select_Dat_Files.Close;
    Form_Select_Dat_Files.Destroy;
    Form_Select_Dat_Files := TForm_Select_Dat_Files.Create(nil); // dlaczego 'nil' a nie 'Application' ?? Nie wiem ;) ale na razie działa 08/12/2006
    Form_Select_Dat_Files.ShowModal;
  end;

  if Sprawdzanie_plikow = True then
  begin
    Form_Main.Caption := Application.Title + ' v.' + wersja + '     ' + F2Folder;
    CheckF2weditIni;
    UpdateList;
    Lista_ammo; { Wyszukuje pliki *.pro ammo i robi wpisy do *.ini }

    changed_Background := True;

    with Image5 do
    begin
      Picture := nil;
      Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
      Rct.Top := 0;
      Rct.Left := 0;
      Rct.Right := Width;
      Rct.Bottom := Height;
      Canvas.FillRect(Rct);
      Canvas.Rectangle(0, 0, 215, 147);
    end;

    with Image6 do
    begin
      Picture := nil;
      Canvas.Brush.Color := RGB(kolor1[0], kolor2[0], kolor3[0]);
      Rct.Top := 0;
      Rct.Left := 0;
      Rct.Right := Width;
      Rct.Bottom := Height;
      Canvas.FillRect(Rct);
      Canvas.Rectangle(0, 0, 215, 147);
    end;

    All_components_Visible;
  end;
end;

procedure TForm_Main.EditorKeyPress(Sender: TObject; var Key: Char);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;
  Save1.Enabled := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.EditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;

  BitBtnSave.Visible := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  Save1.Enabled := True;
  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.UstawAtrybutPliku(nazwa_pliku: String; atrybut: Integer);
var
  fileDate: Integer;
begin
  fileDate := FileAge(nazwa_pliku);
  FileSetAttr(nazwa_pliku, atrybut);
  FileSetDate(nazwa_pliku, fileDate);
end;

procedure TForm_Main.CheckBox_1HandMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;
  Save1.Enabled := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.CheckBox_1HandClick(Sender: TObject);
// var FLAG_hex_string_tym:String[6];

begin
  if CheckBox_1Hand.Checked = True then
    CheckBox_2Hand.Checked := False;
  if CheckBox_1Hand.Checked = False then
    CheckBox_2Hand.Checked := True;

  // FLAG_dec:=CzytajWartosc(ActualFile,$18,3);
  // FLAG_hex_string_tym:=IntToHex(FLAG_dec,6);

  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string_tym[6]:='0';
  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string_tym[6]:='1';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string_tym[6]:='2';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string_tym[6]:='3';

  // Flag_hex_string:=Flag_hex_string_tym[1]+Flag_hex_string_tym[2]+Flag_hex_string_tym[3]+Flag_hex_string_tym[4]+Flag_hex_string_tym[5]+Flag_hex_string[6];
  // FLAG_dec:=StrToIntDef('$'+Flag_hex_string_tym,default);
  // ZapiszWartosc(ActualFile,$18,3,IntToStr(FLAG_dec));
end;

procedure TForm_Main.CheckBox_2HandClick(Sender: TObject);
// var FLAG_hex_string_tym:String[6];
begin
  if CheckBox_2Hand.Checked = True then
    CheckBox_1Hand.Checked := False;
  if CheckBox_2Hand.Checked = False then
    CheckBox_1Hand.Checked := True;

  // FLAG_dec:=CzytajWartosc(ActualFile,$18,3);
  // FLAG_hex_string_tym:=IntToHex(FLAG_dec,6);

  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string_tym[6]:='0';
  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string_tym[6]:='1';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string_tym[6]:='2';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string_tym[6]:='3';

  // Flag_hex_string:=Flag_hex_string_tym[1]+Flag_hex_string_tym[2]+Flag_hex_string_tym[3]+Flag_hex_string_tym[4]+Flag_hex_string_tym[5]+Flag_hex_string[6];
  // FLAG_dec:=StrToIntDef('$'+Flag_hex_string_tym,default);
  // ZapiszWartosc(ActualFile,$18,3,IntToStr(FLAG_dec));
end;

procedure TForm_Main.CheckBox_BigGunClick(Sender: TObject);
// var FLAG_hex_string_tym:String[6];
begin
  if CheckBox_2Hand.Checked = True then
    CheckBox_1Hand.Checked := False;
  if CheckBox_2Hand.Checked = False then
    CheckBox_1Hand.Checked := True;
  if (CheckBox_BigGun.Checked = True) and (CheckBox_Energy.Checked = True) then
    CheckBox_Energy.Checked := False;

  // FLAG_dec:=CzytajWartosc(ActualFile,$18,3);
  // FLAG_hex_string_tym:=IntToHex(FLAG_dec,6);

  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string_tym[6]:='0';
  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string_tym[6]:='1';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string_tym[6]:='2';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string_tym[6]:='3';

  // Flag_hex_string:=Flag_hex_string_tym[1]+Flag_hex_string_tym[2]+Flag_hex_string_tym[3]+Flag_hex_string_tym[4]+Flag_hex_string_tym[5]+Flag_hex_string[6];
  // FLAG_dec:=StrToIntDef('$'+Flag_hex_string_tym,default);
  // ZapiszWartosc(ActualFile,$18,3,IntToStr(FLAG_dec));
end;

procedure TForm_Main.CheckBox_EnergyClick(Sender: TObject);
begin
  // if CheckBox_Energy.Checked=False then CheckBox_Energy.Checked:=True;
  if CheckBox_Energy.Checked = True then
    CheckBox_BigGun.Checked := False;
end;

Procedure TForm_Main.Zapisz_Weapon(ActualFile: String);
var
  zmienna1: Integer;
  weapon_flag: Byte;
  linia: String;
begin
  // 18-08-2019 zastapione przez ponizsze
  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string[6]:='0';
  // if (CheckBox_1Hand.Checked=True) and (CheckBox_2Hand.Checked=False) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string[6]:='1';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=False) then FLAG_hex_string[6]:='2';
  // if (CheckBox_1Hand.Checked=False) and (CheckBox_2Hand.Checked=True) and (CheckBox_BigGun.Checked=True) then FLAG_hex_string[6]:='3';

  // 18-08-2019 dodane
  weapon_flag := 0;

  if CheckBox_1Hand.Checked = True then
    weapon_flag := weapon_flag + 0;
  if CheckBox_2Hand.Checked = True then
    weapon_flag := weapon_flag + 2;
  if CheckBox_BigGun.Checked = True then
    weapon_flag := weapon_flag + 1;
  if CheckBox_Energy.Checked = True then
    weapon_flag := weapon_flag + 4;
  if CheckBox_Use.Checked = True then
    weapon_flag := weapon_flag + 8;

  linia := IntToHex(weapon_flag, 1);
  FLAG_hex_string[6] := AnsiChar(linia[1]);

  FLAG_hex_string := FLAG_hex_string[1] + FLAG_hex_string[2] + FLAG_hex_string[3] + FLAG_hex_string[4] + FLAG_hex_string[5] + FLAG_hex_string[6] + IntToStr(ComboBoxATmode2.ItemIndex) +
    IntToStr(ComboBoxATmode1.ItemIndex);
  FLAG_dec := StrToIntDef('$' + FLAG_hex_string, default);
  ZapiszWartosc(ActualFile, $18, 4, IntToStr(FLAG_dec));

  ZapiszWartosc(ActualFile, $39, 4, IntToStr(ComboBoxHoldFrame.ItemIndex)); // wg nowego

  ZapiszWartosc(ActualFile, $3D, 4, EditMinDmg.Text);
  ZapiszWartosc(ActualFile, $41, 4, EditMaxDmg.Text);

  ZapiszWartosc(ActualFile, $45, 4, IntToStr(ComboBoxDmgType.ItemIndex));

  ZapiszWartosc(ActualFile, $49, 4, EditRangeMode1.Text);
  ZapiszWartosc(ActualFile, $4D, 4, EditRangeMode2.Text);

  { if ComboBoxFiringFrame.ItemIndex=0 then ZapiszWartosc(ActualFile,$51,4,IntToStr($FFFFFFFF))
    else
    ZapiszWartosc(ActualFile,$51,4,IntToStr($05000000+ComboBoxFiringFrame.ItemIndex)); }

  if ComboBoxFiringFrame.ItemIndex = 0 then
  begin
    ZapiszWartosc(ActualFile, $51, 2, IntToStr($FFFF));
    ZapiszWartosc(ActualFile, $53, 2, IntToStr($FFFF));
  end
  else
  begin
    ZapiszWartosc(ActualFile, $51, 2, IntToStr($0500));
    ZapiszWartosc(ActualFile, $53, 2, IntToStr(ComboBoxFiringFrame.ItemIndex));
  end;

  ZapiszWartosc(ActualFile, $55, 4, EditMinStrenght.Text);

  ZapiszWartosc(ActualFile, $59, 4, EditAPmode1.Text);
  ZapiszWartosc(ActualFile, $5D, 4, EditAPmode2.Text);

  // ZapiszWartosc(ActualFile,$61,4,EditCriticalFail.Text);

  { Crit Fail }
  begin
    // ZapiszWartosc(ActualFile,$65,2,IntToStr(0));
    // ZapiszWartosc(ActualFile,$67,2,IntToStr(ComboBox_Perk.ItemIndex));

    ZapiszWartosc(ActualFile, $61, 4, IntToStr(ComboBox_CriticalFail.ItemIndex));
  end;
  { Crit Fail }

  { Perk }
  if FO1_active = False then
  begin
    if ComboBox_Perk.ItemIndex = 119 then
    begin
      ZapiszWartosc(ActualFile, $65, 2, IntToStr($FFFF));
      ZapiszWartosc(ActualFile, $67, 2, IntToStr($FFFF));
    end
    else
    begin
      ZapiszWartosc(ActualFile, $65, 2, IntToStr(0));
      ZapiszWartosc(ActualFile, $67, 2, IntToStr(ComboBox_Perk.ItemIndex));
    end;
  end
  else
  begin
    if ComboBox_Perk.ItemIndex = 64 then
    begin
      ZapiszWartosc(ActualFile, $65, 2, IntToStr($FFFF));
      ZapiszWartosc(ActualFile, $67, 2, IntToStr($FFFF));
    end
    else
    begin
      ZapiszWartosc(ActualFile, $65, 2, IntToStr(0));
      ZapiszWartosc(ActualFile, $67, 2, IntToStr(ComboBox_Perk.ItemIndex));
    end;
  end;
  { end Perk }

  ZapiszWartosc(ActualFile, $69, 4, EditBurstRound.Text);

  ZapiszWartosc(ActualFile, $6D, 4, IntToStr(ComboBoxAmmoType.ItemIndex));

  program_INI := TMemIniFile.Create(ExtractFilePath(Application.ExeName) + f2wedit_ini, TEncoding.UTF8);
  program_INI.AutoSave := True;
  try
    zmienna1 := program_INI.ReadInteger('Ammo' + IntToStr(ComboBoxDefaultAmmo.ItemIndex), 'ammo_id', 14); // np. 14 - rakieta burząca ale moze byc dowolny id_ammo
  finally
    program_INI.Free;
  end;

  ZapiszWartosc(ActualFile, $71, 4, IntToStr(zmienna1));
  ZapiszWartosc(ActualFile, $75, 4, EditAmmoCapacity.Text);

  if ComboBox_FireSoundID.ItemIndex = 0 then
    ZapiszWartosc(ActualFile, $79, 1, IntToStr(ComboBox_FireSoundID.ItemIndex))
  else
    ZapiszWartosc(ActualFile, $79, 1, IntToStr(ComboBox_FireSoundID.ItemIndex + 32));
end;

procedure TForm_Main.CheckBox_2HandMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;
  Save1.Enabled := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.CheckBox_BigGunMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;
  Save1.Enabled := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

procedure TForm_Main.CheckBox_EnergyMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ListViewFiles.Enabled := False;
  BitBtnSave.Enabled := True;
  BitBtnSave.Visible := True;
  Save1.Enabled := True;

  BitBtnCancel.Enabled := True;
  BitBtnCancel.Visible := True;

  New1.Enabled := False;
  Ustawienia1.Enabled := False;
  Ustawienia2.Enabled := False;
end;

end.


// *********************************************************************************************************
// ************************ koniec programu ****************************************************************
// *********************************************************************************************************

// 04-05-2012 starsza wersja MSG2INI do wersji 1.4.5.20 wlacznie
  procedure TForm_Main.Msg2Ini
(nazwa_msg, nazwa_ini: String);

var
  i: Integer;
  plikT1, plikT2: Textfile;
  linia: String;

begin
  AssignFile(plikT1, nazwa_msg);
  Reset(plikT1);

  AssignFile(plikT2, nazwa_ini);
  Rewrite(plikT2);
  Writeln(plikT2, '[Descriptions]');
  While not Eof(plikT1) do
  begin
    { repeat
      linia:='';
      Readln(plikT1,linia);
      until linia[1]<>'#'; }
    Readln(plikT1, linia);
    if Length(linia) > 0 then
      if linia[1] = '{' then
      begin
        Delete(linia, 1, 1); { kasuje z lini pierwszy znak = { }
        Delete(linia, Length(linia), 1); { kasuje z lini ostatni znak = }      { }
        for i := 1 to Length(linia) do
        begin
          if linia[i] = '}' then
          begin
            Delete(linia, i, 4); { kasuje z lini ciąg 4 nawiasów }{ }{ }
            Insert('=', linia, i);
            Break;
          end;
        end;
        Writeln(plikT2, linia);
      end
      else // jesli linia zaczyna sie od znaku # to
      begin
        for i := 1 to Length(linia) do
          Delete(linia, 1, Length(linia)); { kasuje cala linie }
      end;
  end;
  CloseFile(plikT1);
  CloseFile(plikT2);
end;
