{

    Unit BaseForms

    ---------------------------------------------------------------
    Nemp - Noch ein Mp3-Player
    Copyright (C) 2005-2022, Daniel Gaussmann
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
unit BaseForms;

interface

uses
  Windows, Messages, Graphics, Forms, Classes, Controls, WinApi.ShellApi,
  Vcl.Menus, Vcl.StdCtrls, Vcl.ImgList, System.SysUtils,
  VirtualTrees,
  Nemp_ConstantsAndTypes ;


  type

    TNempForm = class(TForm)
      private
        fMenusCloned: Boolean;
      protected
        property MenusCloned: Boolean read fMenusCloned write fMenusCloned;
        procedure CopyMenuItems(SourceParent, TargetParent: TMenuItem; AOwner: TComponent);
        procedure ClonePopupMenu(Source, Target: TPopupMenu);

        procedure SwapPopupMenu(aControl: TControl);
        procedure SwapImageList(aButton: TCustomButton); overload;
        procedure SwapImageList(aVST: TVirtualStringTree); overload;

        procedure SwapPopupMenus(aPanel: TWinControl);
        procedure SwapImageLists(aPanel: TWinControl);

      public
        NempRegionsDistance: TNempRegionsDistance;

        constructor Create(AOwner: TComponent); override;

        function GetMenuItemByName(aItemName: string): TMenuItem;

        procedure EnableMenuItem(aItemName: string; aEnabled: Boolean);
        procedure SetMenuItemCaption(aItemName, aCaption: string);
        procedure SetMenuItemChecked(aItemName: string; aChecked: Boolean);
        procedure SetMenuItemVisible(aItemName: string; aVisible: Boolean);
        procedure SetMenuItemDefault(aItemName: string; aDefault: Boolean);

        //
        procedure SwapStuffForProperScaling(aPanel: TWinControl);

    end;

    TNempCustomMainForm = class(TNempForm)
      public
        procedure SaveWindowPosition(aMode, aCustomScalingFactor: Integer);
        procedure LoadWindowPosition;
    end;

    TNempSubForm = class(TNempForm)
      private

      protected
        fNempFormID: TENempFormIDs;
        MainForm: TNempForm;
        DownX: Integer;
        DownY: Integer;
        BLeft: Integer;
        BTop: Integer;
        BWidth: Integer;
        BHeight: Integer;

        procedure CreateParams(var Params: TCreateParams); override;

      public
        property NempFormID: TENempFormIDs read fNempFormID;

        procedure InitForm(aID: TENempFormIDs; aMainForm: TNempForm);
        procedure SaveWindowPosition;
        procedure LoadWindowPosition;
        procedure DoFormResize;
    end;

    function UnscaleValue(aValue, aDPI, aPartyModeFactor: Integer): Integer; overload;
    function UnscaleValue(aValue, aDPI: Integer): Integer; overload;
    // function ScaleValue(aValue, aDPI: Integer): Integer;

implementation

uses gnuGettext;

type
  THackControl = class(TControl);

function UnscaleValue(aValue, aDPI, aPartyModeFactor: Integer): Integer;
begin
  Result := MulDiv(MulDiv(aValue, 96, aDPI), 100, aPartyModeFactor);
  // MulDiv(aValue, 100, aPartyModeFactor);
end;

function UnscaleValue(aValue, aDPI: Integer): Integer;
begin
  Result := MulDiv(aValue, 96, aDPI);
end;

//function ScaleValue(aValue, aDPI: Integer): Integer;
//begin
//  Result := MulDiv(aValue, 96, 96);
//  MulDiv(aValue, aDPI, 96);
//end;

{ TNempForm }

constructor TNempForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  fMenusCloned := False;
end;

procedure TNempForm.ClonePopupMenu(Source, Target: TPopupMenu);
begin
  if fMenusCloned then
    exit;
  Target.Items.Clear;
  Target.OnPopup := Source.OnPopup;
  CopyMenuItems(Source.Items, Target.Items, Target.Owner);
end;

procedure TNempForm.CopyMenuItems(SourceParent, TargetParent: TMenuItem;
  AOwner: TComponent);
var
  i: Integer;
  SrcItem, DstItem: TMenuItem;
begin
  for i := 0 to SourceParent.Count - 1 do
  begin
    SrcItem := SourceParent.Items[i];
    DstItem := TMenuItem.Create(AOwner);
    DstItem.Name := SrcItem.Name;

    DstItem.ShortCut := SrcItem.ShortCut;
    DstItem.Enabled := SrcItem.Enabled;
    DstItem.Visible := SrcItem.Visible;
    DstItem.RadioItem := SrcItem.RadioItem;
    DstItem.Tag := SrcItem.Tag;
    DstItem.Action := SrcItem.Action;
    DstItem.OnClick := SrcItem.OnClick;

    DstItem.Caption := SrcItem.Caption;  // set Caption after Action
    DstItem.ImageIndex := SrcItem.ImageIndex;
    TargetParent.Add(DstItem);

    if SrcItem.Count > 0 then
      CopyMenuItems(SrcItem, DstItem, AOwner);
  end;
end;


procedure TNempForm.SwapPopupMenu(aControl: TControl);
var
  currentMenu: TPopupMenu;
  swapComponent: TComponent;
  newParent: TCustomForm;
begin
  newParent := nil;
  currentMenu := THackControl(aControl).PopupMenu;
  if assigned(currentMenu) then begin
    newParent := GetParentForm(aControl);
    if assigned(newParent) then begin
      swapComponent := newParent.FindComponent(currentMenu.Name);
      if (swapComponent is TPopupMenu) then
        THackControl(aControl).PopupMenu := TPopupMenu(swapComponent);
    end;
  end;

  // special case VirtualStringTree: Swap also the Header-PopupMenu
  if (aControl is TVirtualStringTree) and assigned(TVirtualStringTree(aControl).Header.PopupMenu) then begin
    if not assigned(newParent) then
      newParent := GetParentForm(aControl);
    if assigned(newParent) then begin
      swapComponent := newParent.FindComponent(TVirtualStringTree(aControl).Header.PopupMenu.Name);
      if (swapComponent is TPopupMenu) then
        TVirtualStringTree(aControl).Header.PopupMenu := TPopupMenu(swapComponent);
    end;
  end;
end;

procedure TNempForm.SwapImageList(aButton: TCustomButton);
var
  currentImages: TCustomImageList;
  swapComponent: TComponent;
  newParent: TCustomForm;
begin
  currentImages := aButton.Images;
  if assigned(currentImages) then begin
    newParent := GetParentForm(aButton);
    if assigned(newParent) then begin
      swapComponent := newParent.FindComponent(currentImages.Name);
      if (swapComponent is TCustomImageList) then
        aButton.Images := TCustomImageList(swapComponent);
    end;
  end;
end;

procedure TNempForm.SwapImageList(aVST: TVirtualStringTree);
var
  currentImages: TCustomImageList;
  swapComponent: TComponent;
  newParent: TCustomForm;
begin
  currentImages := aVST.Images;
  if assigned(currentImages) then begin
    newParent := GetParentForm(aVST);
    if assigned(newParent) then begin
      swapComponent := newParent.FindComponent(currentImages.Name);
      if (swapComponent is TCustomImageList) then
        aVST.Images := TCustomImageList(swapComponent);
    end;
  end;
end;

procedure TNempForm.SwapPopupMenus(aPanel: TWinControl);
var
  i: Integer;
  Ctrl: TControl;
begin
  if not assigned(aPanel) then
    exit;
  for i := 0 to aPanel.ControlCount - 1 do begin
    Ctrl := aPanel.Controls[i];
    if Assigned(THackControl(Ctrl).PopupMenu) then
      SwapPopupMenu(Ctrl);

    if Ctrl is TWinControl then
      SwapPopupMenus(TWinControl(Ctrl));
  end;
end;

procedure TNempForm.SwapImageLists(aPanel: TWinControl);
var
  i: Integer;
  Ctrl: TControl;
begin
  if not assigned(aPanel) then
    exit;
  for i := 0 to aPanel.ControlCount - 1 do begin
    Ctrl := aPanel.Controls[i];
    // Buttons
    if (Ctrl is TCustomButton) and assigned(TCustomButton(Ctrl).Images) then
      SwapImageList(TCustomButton(Ctrl));
    // and Trees
    if (Ctrl is TVirtualStringTree) and assigned(TVirtualStringTree(Ctrl).Images) then
      SwapImageList(TVirtualStringTree(Ctrl));
    // recursion
    if Ctrl is TWinControl then
      SwapImageLists(TWinControl(Ctrl));
  end;
end;

procedure TNempForm.SwapStuffForProperScaling(aPanel: TWinControl);
begin
  SwapPopupMenus(aPanel);
  SwapImageLists(aPanel);
end;

function TNempForm.GetMenuItemByName(aItemName: string): TMenuItem;
var
  Comp: TComponent;
begin
  Result := nil;
  Comp := FindComponent(trim(aItemName));
  if (Comp is TMenuItem) then
    Result := TMenuItem(Comp);
end;

procedure TNempForm.EnableMenuItem(aItemName: string; aEnabled: Boolean);
var
  Comp: TComponent;
begin
  Comp := FindComponent(trim(aItemName));
  if (Comp is TMenuItem) then
    TMenuItem(Comp).Enabled := aEnabled;
end;

procedure TNempForm.SetMenuItemCaption(aItemName, aCaption: string);
var
  Comp: TComponent;
begin
  Comp := FindComponent(trim(aItemName));
  if (Comp is TMenuItem) then
    TMenuItem(Comp).Caption := aCaption;
end;

procedure TNempForm.SetMenuItemChecked(aItemName: string; aChecked: Boolean);
var
  Comp: TComponent;
begin
  Comp := FindComponent(trim(aItemName));
  if (Comp is TMenuItem) then
    TMenuItem(Comp).Checked := aChecked;
end;

procedure TNempForm.SetMenuItemVisible(aItemName: string; aVisible: Boolean);
var
  Comp: TComponent;
begin
  Comp := FindComponent(trim(aItemName));
  if (Comp is TMenuItem) then
    TMenuItem(Comp).Visible := aVisible;
end;

procedure TNempForm.SetMenuItemDefault(aItemName: string; aDefault: Boolean);
var
  Comp: TComponent;
begin
  Comp := FindComponent(trim(aItemName));
  if (Comp is TMenuItem) then
    TMenuItem(Comp).Default := aDefault;
end;

{ TNempSubForm }

procedure TNempSubForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.WndParent := Application.Handle;
end;

procedure TNempSubForm.DoFormResize;
begin
  if assigned(OnResize) then
    OnResize(self);
end;

procedure TNempSubForm.InitForm(aID: TENempFormIDs; aMainForm: TNempForm);
begin
  TranslateComponent (self);
  DragAcceptFiles (Handle, True);

  fNempFormID := aID;
  MainForm := aMainForm;

  LoadWindowPosition;

  Top     := NempOptions.FormPositions[fNempFormID].Top;
  Left    := NempOptions.FormPositions[fNempFormID].Left;
  Height  := ScaleValue(NempOptions.FormPositions[fNempFormID].Height);
  Width   := ScaleValue(NempOptions.FormPositions[fNempFormID].Width);

  BTop    := Top; //NempOptions.FormPositions[fNempFormID].Top;
  BLeft   := Left; // NempOptions.FormPositions[fNempFormID].Left;
  BHeight := Height; // NempOptions.FormPositions[fNempFormID].Height;
  BWidth  := Width; // NempOptions.FormPositions[fNempFormID].Width;

  NempRegionsDistance.docked := NempOptions.FormPositions[fNempFormID].Docked;

  NempRegionsDistance.RelativPositionX := Left - NempOptions.FormPositions[nfMainMini].Left;
  NempRegionsDistance.RelativPositionY := Top - NempOptions.FormPositions[nfMainMini].Top;

  Caption := NEMP_CAPTION;
end;

procedure TNempSubForm.LoadWindowPosition;
var rawIniString: String;
begin
  rawIniString := NempSettingsManager.ReadString('NempForms', cDefaultWindowData[fNempFormID].Key, '');
  NempOptions.FormPositions[fNempFormID].GetDataFromString(rawIniString);
end;

procedure TNempSubForm.SaveWindowPosition;
var
  cDPI: Integer;
begin
  cDPI := CurrentPPI;
  // Copy Data into the Settings-Object
  NempOptions.FormPositions[fNempFormID].Top     := Top;
  NempOptions.FormPositions[fNempFormID].Left    := Left;
  NempOptions.FormPositions[fNempFormID].Width   := UnscaleValue(Width, cDPI);
  NempOptions.FormPositions[fNempFormID].Height  := UnscaleValue(Height, cDPI);
  NempOptions.FormPositions[fNempFormID].Docked  := NempRegionsDistance.docked ;

  // store settings in the SettingsManager
  NempSettingsManager.WriteString('NempForms', cDefaultWindowData[fNempFormID].Key,
      NempOptions.FormPositions[fNempFormID].SetDataToString );
end;

{ TNempCustomMainForm }

procedure TNempCustomMainForm.LoadWindowPosition;
var
  rawIniString: string;
begin
  rawIniString := NempSettingsManager.ReadString('NempForms', cDefaultWindowData[nfMain].Key, '');
  NempOptions.FormPositions[nfMain].GetDataFromString(rawIniString);

  rawIniString := NempSettingsManager.ReadString('NempForms', cDefaultWindowData[nfMainMini].Key, '');
  NempOptions.FormPositions[nfMainMini].GetDataFromString(rawIniString);

  NempOptions.MainFormMaximized := NempSettingsManager.ReadBool('NempForms', 'MainFormMaximized' , False);
end;

procedure TNempCustomMainForm.SaveWindowPosition(aMode, aCustomScalingFactor: Integer);
var
  aFormID: TENempFormIDs;
  cDPI: Integer;
begin
  case aMode of
    0: aFormID := nfMain;
    1: aFormID := nfMainMini;
  else
    aFormID := nfMain;
  end;

  cDPI := CurrentPPI;
  NempOptions.FormPositions[aFormID].Top     := Top;
  NempOptions.FormPositions[aFormID].Left    := Left;
  NempOptions.FormPositions[aFormID].Width   := UnscaleValue(Width, cDPI, aCustomScalingFactor);
  NempOptions.FormPositions[aFormID].Height  := UnscaleValue(Height, cDPI, aCustomScalingFactor);

  NempSettingsManager.WriteString('NempForms', cDefaultWindowData[aFormID].Key,
      NempOptions.FormPositions[aFormID].SetDataToString );
  if aMode = 0 then
    NempSettingsManager.WriteBool('NempForms', 'MainFormMaximized' , NempOptions.MainFormMaximized);
end;


end.
