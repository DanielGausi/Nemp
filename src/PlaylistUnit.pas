{

    Unit PlaylistUnit
    Form PlaylistForm

    This is one of the forms showing on viewing mode "Seperate Windows"
    The playercontrol stays in the Mainform, the other parts switch to other
    forms.

    The three forms are
      - AuswahlUnit
      - MedienlisteUnit
      - PlaylistUnit
    Changes made in one of these forms should probably done in the
    other ones too.

    ---------------------------------------------------------------
    Nemp - Noch ein Mp3-Player
    Copyright (C) 2005-2019, Daniel Gaussmann
    http://www.gausi.de
    mail@gausi.de
    ---------------------------------------------------------------
    This program is free software; you can redistribute it and/or modify it
    under the terms of the GNU General Public License as published by the
    Free Software Foundation; either version 2 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful, but
    WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
    or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License
    for more details.

    You should have received a copy of the GNU General Public License along
    with this program; if not, write to the Free Software Foundation, Inc.,
    51 Franklin St, Fifth Floor, Boston, MA 02110, USA

    See license.txt for more information

    ---------------------------------------------------------------
}
unit PlaylistUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,ShellApi,
  VirtualTrees, Hilfsfunktionen,   Dialogs, ImgList, ExtCtrls,
  Nemp_ConstantsAndTypes, NempAudioFiles, TreeHelper,
  gnuGettext, StdCtrls, Buttons, SkinButtons, NempPanel, BaseForms,
  System.ImageList, Vcl.VirtualImageList, Vcl.Menus;

type
  TPlaylistForm = class(TNempSubForm)
    ContainerPanelPlaylistForm: TNempPanel;
    pnlSplit: TPanel;
    vilIconsSkin: TVirtualImageList;
    vilIconsWindows: TVirtualImageList;
    viTabButtons: TVirtualImageList;
    PlaylistManagerPopup: TPopupMenu;
    PlayListPOPUP: TPopupMenu;
    PlaylistVST_HeaderPopup: TPopupMenu;
    DefaultRatingPainter: TRatingPainter;
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ContainerPanelPlaylistFormMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ContainerPanelPlaylistFormMouseMove(Sender: TObject;
      Shift: TShiftState; X, Y: Integer);
    procedure ContainerPanelPlaylistFormMouseUp(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ContainerPanelPlaylistFormPaintBackground(Sender: TNempPanel;
      var Bitmap: TGraphic; var Offset: TPoint; var Tile: Boolean);
  private
    { Private-Deklarationen }

    ResizeFlag: Cardinal;

    procedure WMWindowPosChanging(var Message: TWMWINDOWPOSCHANGING); message WM_WINDOWPOSCHANGING;
    // Procedure WMDropFiles (Var aMsg: tMessage);  message WM_DROPFILES;
  public
    { Public-Deklarationen }
    // Resizing-Flag: On WMWindowPosChanging the RelativPositions must be changed
    Resizing: Boolean;
    //NempRegionsDistance: TNempRegionsDistance;
    procedure RepaintForm;

    procedure SetMenuImages(aImageListName: string);
  end;

var
  PlaylistForm: TPlaylistForm;

implementation

uses NempMainUnit,  SplitForm_Hilfsfunktionen, MedienlisteUnit,
  AuswahlUnit, MessageHelper, ExtendedControlsUnit, Nemp_SkinSystem;

{$R *.dfm}



// Zur Zeit wird das nicht automatisch aufgerufen!!!!
procedure TPlaylistForm.FormShow(Sender: TObject);
begin

  ClonePopupMenu(Nemp_MainForm.PlaylistVST_HeaderPopup, PlaylistVST_HeaderPopup);
  ClonePopupMenu(Nemp_MainForm.PlayListPOPUP, PlayListPOPUP);
  ClonePopupMenu(Nemp_MainForm.PlaylistManagerPopup, PlaylistManagerPopup);
  MenusCloned := True; // not again

  Left   := BLeft   ;
  Top    := BTop    ;
  Height := BHeight ;
  Width  := BWidth  ;

  SetRegion(ContainerPanelPlaylistForm, self, NempRegionsDistance, handle);

  // Das ist nötig, um z.B. zu korrigieren, dass die Form komplett unter Form1 versteckt ist!!
  if (Top + NempRegionsDistance.Top >= Nemp_MainForm.Top + Nemp_MainForm.NempRegionsDistance.Top)
     AND
     (Top + NempRegionsDistance.Bottom <= Nemp_MainForm.Top + Nemp_MainForm.NempRegionsDistance.Bottom)
     AND
     (Left + NempRegionsDistance.left >= Nemp_MainForm.Left + Nemp_MainForm.NempRegionsDistance.Left)
     AND
     (Left + NempRegionsDistance.Right <= Nemp_MainForm.Left + Nemp_MainForm.NempRegionsDistance.Right)
  then
    NempRegionsDistance.docked := False;

  Nemp_MainForm.RepairZOrder;
end;

procedure TPlaylistForm.ContainerPanelPlaylistFormMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if button = mbLeft then
  begin
    Resizing := True;
    ReleaseCapture;
    PerForm(WM_SysCommand, ResizeFlag , 0);
  end;
end;

procedure TPlaylistForm.ContainerPanelPlaylistFormMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
    ResizeFlag := GetResizeDirection(Sender, Shift, X, Y);
end;

procedure TPlaylistForm.ContainerPanelPlaylistFormMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
    Resizing := False;
end;

procedure TPlaylistForm.ContainerPanelPlaylistFormPaintBackground(
  Sender: TNempPanel; var Bitmap: TGraphic; var Offset: TPoint; var Tile: Boolean);
begin
  NempSkin.OnPaintControlBackground(Sender, Bitmap, Offset, Tile);
end;

procedure TPlaylistForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  BLeft   := Left  ;
  BTop    := Top   ;
  BHeight := Height;
  BWidth  := Width ;
end;

(*
Procedure TPlaylistForm.WMDropFiles (Var aMsg: tMessage);
Begin
    Inherited;
    Handle_DropFilesForPlaylist(aMsg, False);
end;
*)


procedure TPlaylistForm.FormMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  DownX := X;
  DownY := Y;
  NempRegionsDistance.docked := False;
  Resizing := False;
end;

procedure TPlaylistForm.FormResize(Sender: TObject);
begin
  SetRegion(ContainerPanelPlaylistForm, self, NempRegionsDistance, handle);
  If NempSkin.isActive then
  begin
      NempSkin.RefreshTreeBackgrounds(Nemp_MainForm.PlaylistVST);
      Repaint;
  end;
end;



procedure TPlaylistForm.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if (ssLeft in Shift) then
  begin
    Left := Left + X - DownX;
    Top := Top +  Y - DownY;
    NempRegionsDistance.RelativPositionX := Left - Nemp_MainForm.Left;
    NempRegionsDistance.RelativPositionY := Top - Nemp_MainForm.Top;

    if NempSkin.isActive then
      NempSkin.RefreshTreeBackgrounds(Nemp_MainForm.PlaylistVST);

  end;
end;

procedure TPlaylistForm.FormMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var tmp: boolean;
begin
    BLeft   := Left  ;
    BTop    := Top   ;
    BHeight := Height;
    BWidth  := Width ;
    tmp := false;
    if IsDocked2(PlaylistForm, Nemp_MainForm) then tmp := True;

    if (IsDocked2(PlaylistForm, MedienlisteForm))
        AND (MedienlisteForm.NempRegionsDistance.docked) then tmp := True;

    if (IsDocked2(PlaylistForm, AuswahlForm))
        AND (AuswahlForm.NempRegionsDistance.docked) then tmp := True;

    NempRegionsDistance.docked := tmp;

    if (NempSkin.isActive) {and (NOT Nemp_MainForm.NempSkin.FixedBackGround)} then
    begin
        NempSkin.RepairSkinOffset;
        NempSkin.RefreshTreeBackgrounds(Nemp_MainForm.PlaylistVST);
        RepaintForm;
    end;
end;


procedure TPlaylistForm.RepaintForm;
begin
    Repaint;
    Nemp_MainForm.PlaylistPanel.Repaint;
    Nemp_MainForm.GRPBOXPlaylist.Repaint;
    Nemp_MainForm.PlaylistFillPanel.Repaint;
end;

procedure TPlaylistForm.WMWindowPosChanging(var Message: TWMWINDOWPOSCHANGING);
var tmp: Boolean;
begin
  tmp := SnapForm(Message, PlaylistForm, Nemp_MainForm);

  if Not tmp and not NempRegionsDistance.docked then
      tmp := SnapForm(Message, PlaylistForm, NIL);

  if not tmp and (not NempRegionsDistance.docked) AND assigned(ExtendedControlForm)
      AND (ExtendedControlForm.Visible)
      //AND (NOT MedienlisteForm.NempRegionsDistance.docked)
      then
        tmp := SnapForm(Message, PlaylistForm, ExtendedControlForm);

  if not tmp and (not NempRegionsDistance.docked) AND assigned(MedienlisteForm)
      AND (MedienlisteForm.Visible)
      //AND (NOT MedienlisteForm.NempRegionsDistance.docked)
      then
        tmp := SnapForm(Message, PlaylistForm, MedienlisteForm);

  if not tmp and (not NempRegionsDistance.docked) AND assigned(AuswahlForm)
      //AND (NOT AuswahlForm.NempRegionsDistance.docked)
       AND Auswahlform.Visible
       then
        SnapForm(Message, PlaylistForm, AuswahlForm);

  if Resizing then
  begin
      NempRegionsDistance.RelativPositionX := Left - Nemp_MainForm.Left;
      NempRegionsDistance.RelativPositionY := Top - Nemp_MainForm.Top;
  end;

  Message.Result := 0;
end;


procedure TPlaylistForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Nemp_MainForm.FormKeyDown(Sender, Key, Shift);
end;

procedure TPlaylistForm.SetMenuImages(aImageListName: string);
var
  comp: TComponent;
begin
  comp := FindComponent(aImageListName);
  if (comp is TCustomImageList) then begin
    PlaylistManagerPopup.Images := TCustomImageList(comp);
    PlayListPOPUP.Images := TCustomImageList(comp);
    PlaylistVST_HeaderPopup.Images := TCustomImageList(comp);
  end;
end;


end.
