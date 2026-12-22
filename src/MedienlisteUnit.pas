{

    Unit MedienlisteUnit
    Form MedienlisteForm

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
    Copyright (C) 2005-2010, Daniel Gaussmann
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
unit MedienlisteUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  ShellApi, VirtualTrees,
  Dialogs, ExtCtrls, ImgList, Nemp_ConstantsAndTypes, NempAudioFiles, Hilfsfunktionen,
  Menus,gnuGettext,
  Nemp_RessourceStrings,  StdCtrls, Buttons, SkinButtons, NempPanel, BaseForms,
  System.ImageList, Vcl.VirtualImageList;

type
  TMedienlisteForm = class(TNempSubForm)
    ContainerPanelMedienBibForm: TNempPanel;
    pnlSplit: TPanel;
    viTabButtons: TVirtualImageList;
    vilIconsWindows: TVirtualImageList;
    vilIconsSkin: TVirtualImageList;
    Medialist_View_PopupMenu: TPopupMenu;
    VST_ColumnPopup: TPopupMenu;
    QuickSearchHistory_PopupMenu: TPopupMenu;
    DefaultRatingPainter: TRatingPainter;
    SkinRatingPainter: TRatingPainter;
    procedure FormShow(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

    procedure FormResize(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ContainerPanelMedienBibFormMouseMove(Sender: TObject;
      Shift: TShiftState; X, Y: Integer);
    procedure ContainerPanelMedienBibFormMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ContainerPanelMedienBibFormMouseUp(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ContainerPanelMedienBibFormPaintBackground(Sender: TNempPanel;
      var Bitmap: TGraphic; var Offset: TPoint; var Tile: Boolean);
  private
    { Private-Deklarationen }

    ResizeFlag: Cardinal;
    procedure WMWindowPosChanging(var Message: TWMWINDOWPOSCHANGING); message WM_WINDOWPOSCHANGING;
    //Procedure WMDropFiles (Var aMsg: tMessage);  message WM_DROPFILES;
  public
    { Public-Deklarationen }
    // Resizing-Flag: On WMWindowPosChanging the RelativPositions must be changed
    Resizing: Boolean;
    //NempRegionsDistance: TNempRegionsDistance;

    procedure RepaintForm;
    procedure SetMenuImages(aImageListName: string);

  end;

var
  MedienlisteForm: TMedienlisteForm;

implementation

uses NempMainUnit, SplitForm_Hilfsfunktionen, AuswahlUnit,
  PlaylistUnit, MessageHelper, ExtendedControlsUnit, Nemp_SkinSystem;

{$R *.dfm}


// Zur Zeit wird das nicht automatisch aufgerufen!!!!
procedure TMedienlisteForm.FormShow(Sender: TObject);
begin
  ClonePopupMenu(Nemp_MainForm.Medialist_View_PopupMenu, Medialist_View_PopupMenu);
  ClonePopupMenu(Nemp_MainForm.VST_ColumnPopup, VST_ColumnPopup);
  ClonePopupMenu(Nemp_MainForm.QuickSearchHistory_PopupMenu, QuickSearchHistory_PopupMenu);
  MenusCloned := True; // not again

  Left   := BLeft   ;
  Top    := BTop    ;
  Height := BHeight ;
  Width  := BWidth  ;

  SetRegion(ContainerPanelMedienBibForm, self, NempRegionsDistance, handle);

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

end;

procedure TMedienlisteForm.ContainerPanelMedienBibFormMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if button = mbLeft then
  begin
    Resizing := True;
    ReleaseCapture;
    PerForm(WM_SysCommand, ResizeFlag , 0);
  end;
end;

procedure TMedienlisteForm.ContainerPanelMedienBibFormMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
    ResizeFlag := GetResizeDirection(Sender, Shift, X, Y);
end;

procedure TMedienlisteForm.ContainerPanelMedienBibFormMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
    Resizing := False;
end;

procedure TMedienlisteForm.ContainerPanelMedienBibFormPaintBackground(
  Sender: TNempPanel; var Bitmap: TGraphic; var Offset: TPoint; var Tile: Boolean);
begin
  NempSkin.OnPaintControlBackground(Sender, Bitmap, Offset, Tile);
end;

procedure TMedienlisteForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  BLeft   := Left  ;
  BTop    := Top   ;
  BHeight := Height;
  BWidth  := Width ;
end;


procedure TMedienlisteForm.FormMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  DownX := X;
  DownY := Y;
  NempRegionsDistance.docked := False;
  Resizing := False;
end;

procedure TMedienlisteForm.FormResize(Sender: TObject);
begin

  SetRegion(ContainerPanelMedienBibForm, self, NempRegionsDistance, handle);
  If NempSkin.isActive then
  begin
      NempSkin.RefreshTreeBackgrounds(Nemp_MainForm.VST);
      //Repaint;
  end;
end;

procedure TMedienlisteForm.FormMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  if (ssLeft in Shift) then
  begin
    Left := Left + X - DownX;
    Top := Top +  Y - DownY;
    NempRegionsDistance.RelativPositionX := Left - Nemp_MainForm.Left;
    NempRegionsDistance.RelativPositionY := Top - Nemp_MainForm.Top;

    If NempSkin.isActive then
    begin
      NempSkin.RefreshTreeBackgrounds(Nemp_MainForm.VST);
      //Repaint;
    end;
  end;
end;

procedure TMedienlisteForm.FormMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var tmp: boolean;
begin
    BLeft   := Left  ;
    BTop    := Top   ;
    BHeight := Height;
    BWidth  := Width ;
    tmp := false;
    if IsDocked2(MedienlisteForm, Nemp_MainForm) then tmp := True;

    if (IsDocked2(MedienlisteForm, PlaylistForm))
        AND (PlaylistForm.NempRegionsDistance.docked) then tmp := True;

    if (IsDocked2(MedienlisteForm, AuswahlForm))
        AND (AuswahlForm.NempRegionsDistance.docked) then tmp := True;

    NempRegionsDistance.docked := tmp;

    if (NempSkin.isActive) {and (NOT Nemp_MainForm.NempSkin.FixedBackGround) }then
    begin
        NempSkin.RepairSkinOffset;
        NempSkin.RefreshTreeBackgrounds(Nemp_MainForm.VST);
        RepaintForm;
    end;

end;

procedure TMedienlisteForm.RepaintForm;
begin
    Repaint;
    Nemp_MainForm.MedialistPanel.Repaint;
    Nemp_MainForm.DetailID3TagPanel.Repaint;

    //Nemp_MainForm.TabPanelMedienliste.Repaint;
    Nemp_MainForm.MedienBibHeaderPanel.Repaint;
    Nemp_MainForm.MedienlisteFillPanel.Repaint;
    Nemp_MainForm.GRPBOXVST.Repaint;
end;

procedure TMedienlisteForm.WMWindowPosChanging(var Message: TWMWINDOWPOSCHANGING);
var tmp: Boolean;
begin
  tmp := SnapForm(Message, MedienlisteForm, Nemp_MainForm);

  if Not tmp and (not NempRegionsDistance.docked) then
    tmp := SnapForm(Message, MedienlisteForm, NIL);

  if not tmp and (not NempRegionsDistance.docked) AND assigned(ExtendedControlForm)
      AND (ExtendedControlForm.Visible)
      //AND (NOT MedienlisteForm.NempRegionsDistance.docked)
      then
        tmp := SnapForm(Message, MedienlisteForm, ExtendedControlForm);

  if Not tmp and(not NempRegionsDistance.docked) AND assigned(AuswahlForm)
      //AND (NOT AuswahlForm.NempRegionsDistance.docked)
      And AuswahlForm.Visible
      then
        tmp := SnapForm(Message, MedienlisteForm, AuswahlForm);

  if Not tmp and(not NempRegionsDistance.docked) AND assigned(PlaylistForm)
      //AND (NOT PlaylistForm.NempRegionsDistance.docked)
      And PlaylistForm.Visible
       then
        SnapForm(Message, MedienlisteForm, PlaylistForm);

  if Resizing then
  begin
      NempRegionsDistance.RelativPositionX := Left - Nemp_MainForm.Left;
      NempRegionsDistance.RelativPositionY := Top - Nemp_MainForm.Top;
  end;

  Message.Result := 0;
end;

(*
Procedure TMedienlisteForm.WMDropFiles (Var aMsg: tMessage);
Begin
    Inherited;
    Handle_DropFilesForLibrary(aMsg);
end;
*)



procedure TMedienlisteForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Nemp_MainForm.FormKeyDown(Sender, Key, Shift);
end;

procedure TMedienlisteForm.SetMenuImages(aImageListName: string);
var
  comp: TComponent;
begin
  comp := FindComponent(aImageListName);
  if (comp is TCustomImageList) then begin
    Medialist_View_PopupMenu.Images := TCustomImageList(comp);
    VST_ColumnPopup.Images := TCustomImageList(comp);
    // QuickSearchHistory_PopupMenu.Images := TCustomImageList(comp);
  end;
end;



end.
