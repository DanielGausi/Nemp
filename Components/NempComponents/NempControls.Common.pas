unit NempControls.Common;

interface

uses
  Windows, Messages, Vcl.Controls, Vcl.Forms, System.Types, System.Classes, Vcl.Graphics, Vcl.ImgList;

type
  TNempDrawMode = (dm_Windows, dm_Skin);

  procedure DrawParentImage(Control: TControl; Dest: TCanvas; InvalidateParent: Boolean = False); overload;
  procedure DrawParentImage(Control: TControl; DC: HDC; InvalidateParent: Boolean = False); overload;
  function TileGraphic(const Source: TGraphic; const Target: TCanvas; Offset: TPoint): Boolean;
  procedure DrawImageStretchedAlpha(ImageList: TCustomImageList; Index: Integer;
    Target: TCanvas; const TargetRect: TRect; Enabled: Boolean);

implementation

procedure DrawParentImage(Control: TControl; Dest: TCanvas; InvalidateParent: Boolean = False);
begin
  DrawParentImage(Control, Dest.Handle, InvalidateParent );
end;

procedure DrawParentImage(Control: TControl; DC: HDC; InvalidateParent: Boolean = False);
var
  SaveIndex: Integer;
  P: TPoint;
begin
  if Control.Parent = nil then
    Exit;
  SaveIndex := SaveDC( DC );
  GetViewportOrgEx( DC, P );
  SetViewportOrgEx( DC, P.X - Control.Left, P.Y - Control.Top, nil );
  IntersectClipRect( DC, 0, 0, Control.Parent.ClientWidth, Control.Parent.ClientHeight );

  if not ( csDesigning in Control.ComponentState ) then
  begin
    Control.Parent.Perform( wm_EraseBkgnd, DC, 0 );
    Control.Parent.Perform( wm_PrintClient, DC, prf_Client or prf_Children or prf_NonClient or prf_owned);
  end
  else
  begin
    // Wrapping the following calls in a try..except is necessary to prevent
    // cascading access violations in the Form Designer (and ultimately the
    // shutting down of the IDE) in the Form Designer under the following
    // specific condition:
    //   1. Control on Form Designer supports Transparency (thus this procedure
    //      is called).
    //   2. Control is selected in the Form Designer such that grab handles are
    //      visible.
    //   3. User selects File|Close All Files, or Creates a New Application
    //      (i.e. Anything that closes the current project).
    //   4. Cascading access violations are created inside the IDE Form Designer
    //
    // The same problem also occurs in Delphi 7 under Windows XP if you add a
    // Delphi32.exe.manifest to the Delphi\Bin folder. This will cause controls
    // such as TPanel to appear transparent when on the Form Designer. Repeating
    // the steps above, will result in the cascading access violations as
    // described above.

    try
      Control.Parent.Perform( wm_EraseBkgnd, DC, 0 );
      Control.Parent.Perform( wm_PrintClient, DC, prf_Client );
    except
    end;
  end;
  RestoreDC( DC, SaveIndex );
  if InvalidateParent then
  begin
    if not (Control.Parent is TCustomControl) and
       not (Control.Parent is TCustomForm) and
       not (csDesigning in Control.ComponentState) then
    begin
      Control.Parent.Invalidate;
    end;
  end;
end;

// procedure TileGraphic(const ATile: TBitmap; aDoTile: Boolean; const ATarget: TCanvas; X, Y: Integer; Stretch: Boolean = False);
function TileGraphic(const Source: TGraphic; const Target: TCanvas; Offset: TPoint): Boolean;
var
  xstart, xLoop, yLoop: Integer;
begin
  if (not assigned(Source)) or (Source.Width * Source.Height = 0) then begin
    result := False;
    exit;
  end;

  result := True;
  xLoop := Offset.X mod Source.Width;
  if xLoop > 0 then
    xLoop := xLoop - Source.Width;
  xstart := xLoop;

  yloop := Offset.Y mod Source.Height;
  if yLoop > 0 then
    yLoop := yLoop - Source.Height;

  while yLoop < Target.ClipRect.Bottom do begin
    xLoop := xstart;
    while xLoop < Target.ClipRect.Right do begin
      Target.Draw(xLoop, yLoop, Source);
      Inc(xLoop, Source.Width);
    end;
    inc(yLoop, Source.Height);
  end;
end;

procedure DrawImageStretchedAlpha(ImageList: TCustomImageList; Index: Integer;
  Target: TCanvas; const TargetRect: TRect; Enabled: Boolean);
var
  Bmp: TBitmap;
  BlendFunc: TBlendFunction;
begin
  Bmp := TBitmap.Create;
  try
    // 32-Bit Format mit Alpha-Kanal erzwingen
    Bmp.PixelFormat := pf32bit;
    Bmp.AlphaFormat := afDefined;
    Bmp.SetSize(ImageList.Width, ImageList.Height);

    // Bitmap komplett transparent (ARGB = 0) initialisieren
    ZeroMemory(Bmp.ScanLine[Bmp.Height - 1], Bmp.Width * Bmp.Height * 4);

    // Bild direkt auf das 32-Bit-Bitmap zeichnen (erhält den Alpha-Kanal)
    ImageList.Draw(Bmp.Canvas, 0, 0, Index, Enabled);

    // Blend-Funktion für AlphaBlend konfigurieren
    BlendFunc.BlendOp := AC_SRC_OVER;
    BlendFunc.BlendFlags := 0;
    BlendFunc.SourceConstantAlpha := 255; // 255 = volle Deckkraft des Originals
    BlendFunc.AlphaFormat := AC_SRC_ALPHA; // WICHTIG: Nutzt den Alpha-Kanal des Bitmaps

    // Gestreckt und alpha-transparent auf das Ziel-Canvas zeichnen
    Windows.AlphaBlend(
      Target.Handle,
      TargetRect.Left, TargetRect.Top, TargetRect.Width, TargetRect.Height,
      Bmp.Canvas.Handle,
      0, 0, Bmp.Width, Bmp.Height,
      BlendFunc
    );
  finally
    Bmp.Free;
  end;
end;

end.
