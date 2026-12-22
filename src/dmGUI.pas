unit dmGUI;

interface

uses
  System.SysUtils, System.Classes, Vcl.BaseImageCollection, Vcl.ImageCollection, Vcl.Graphics;

type
  TDataModuleGui = class(TDataModule)
    ICTabButtons: TImageCollection;
    ICPlayerButtons: TImageCollection;
    ICIcons: TImageCollection;
    ICGraphics: TImageCollection;
    ICSkinIcons: TImageCollection;
    ICSkinPlayerButtons: TImageCollection;
    ICSkinTabButtons: TImageCollection;
    ICSettingsGraphics: TImageCollection;
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  DataModuleGui: TDataModuleGui;

  procedure AssignCollectionBitmap(aCollection: TImageCollection; aIndex: Integer; aTarget: TPicture; aWidth, aHeight: Integer); overload;
  procedure AssignCollectionBitmap(aCollection: TImageCollection; aName: string; aTarget: TPicture; aWidth, aHeight: Integer); overload;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure AssignCollectionBitmap(aCollection: TImageCollection; aIndex: Integer; aTarget: TPicture; aWidth, aHeight: Integer);
var
  bmp: TBitmap;
begin
  bmp := aCollection.GetBitmap(aIndex, aWidth, aHeight);
  try
    bmp.AlphaFormat := afDefined;
    aTarget.Bitmap.Assign(bmp);
  finally
    bmp.Free;
  end;
end;

procedure AssignCollectionBitmap(aCollection: TImageCollection; aName: string; aTarget: TPicture; aWidth, aHeight: Integer); overload;
var
  bmp: TBitmap;
begin
  bmp := aCollection.GetBitmap(aName, aWidth, aHeight);
  try
    bmp.AlphaFormat := afDefined;
    aTarget.Bitmap.Assign(bmp);
  finally
    bmp.Free;
  end;
end;

end.
