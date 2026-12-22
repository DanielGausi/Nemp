object MedienlisteForm: TMedienlisteForm
  Left = 689
  Top = 113
  BorderStyle = bsNone
  ClientHeight = 250
  ClientWidth = 574
  Color = clBtnFace
  Constraints.MinHeight = 200
  Constraints.MinWidth = 300
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnMouseDown = FormMouseDown
  OnMouseMove = FormMouseMove
  OnMouseUp = FormMouseUp
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 13
  object ContainerPanelMedienBibForm: TNempPanel
    Tag = 3
    Left = 0
    Top = 0
    Width = 574
    Height = 250
    Align = alClient
    BevelOuter = bvNone
    DoubleBuffered = False
    ParentDoubleBuffered = False
    TabOrder = 0
    OnMouseDown = ContainerPanelMedienBibFormMouseDown
    OnMouseMove = ContainerPanelMedienBibFormMouseMove
    OnMouseUp = ContainerPanelMedienBibFormMouseUp
    Ratio = 0
    DrawMode = dm_Windows
    DrawFrame = False
    BackgroundBasePanel = True
    OnPaintBackground = ContainerPanelMedienBibFormPaintBackground
    OwnerDraw = False
    object pnlSplit: TPanel
      AlignWithMargins = True
      Left = 8
      Top = 6
      Width = 558
      Height = 236
      Margins.Left = 8
      Margins.Top = 6
      Margins.Right = 8
      Margins.Bottom = 8
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
    end
  end
  object viTabButtons: TVirtualImageList
    AutoFill = True
    Images = <
      item
        CollectionIndex = 0
        CollectionName = 'TabBtnBGNormal'
        Name = 'TabBtnBGNormal'
      end
      item
        CollectionIndex = 1
        CollectionName = 'TabBtnBGHighlight'
        Name = 'TabBtnBGHighlight'
      end
      item
        CollectionIndex = 2
        CollectionName = 'TabBtnBGDown'
        Name = 'TabBtnBGDown'
      end
      item
        CollectionIndex = 3
        CollectionName = 'TabBtnBGDisabled'
        Name = 'TabBtnBGDisabled'
      end
      item
        CollectionIndex = 4
        CollectionName = 'TabBtnBrowse'
        Name = 'TabBtnBrowse'
      end
      item
        CollectionIndex = 5
        CollectionName = 'TabBtnCategory'
        Name = 'TabBtnCategory'
      end
      item
        CollectionIndex = 6
        CollectionName = 'TabBtnCover'
        Name = 'TabBtnCover'
      end
      item
        CollectionIndex = 7
        CollectionName = 'TabBtnCoverflow'
        Name = 'TabBtnCoverflow'
      end
      item
        CollectionIndex = 8
        CollectionName = 'TabBtnEffects'
        Name = 'TabBtnEffects'
      end
      item
        CollectionIndex = 9
        CollectionName = 'TabBtnFavorite'
        Name = 'TabBtnFavorite'
      end
      item
        CollectionIndex = 10
        CollectionName = 'TabBtnHeadphones'
        Name = 'TabBtnHeadphones'
      end
      item
        CollectionIndex = 11
        CollectionName = 'TabBtnLyrics'
        Name = 'TabBtnLyrics'
      end
      item
        CollectionIndex = 12
        CollectionName = 'TabBtnMarkAll'
        Name = 'TabBtnMarkAll'
      end
      item
        CollectionIndex = 13
        CollectionName = 'TabBtnMarkBlack'
        Name = 'TabBtnMarkBlack'
      end
      item
        CollectionIndex = 14
        CollectionName = 'TabBtnMarkBlue'
        Name = 'TabBtnMarkBlue'
      end
      item
        CollectionIndex = 15
        CollectionName = 'TabBtnMarkGreen'
        Name = 'TabBtnMarkGreen'
      end
      item
        CollectionIndex = 16
        CollectionName = 'TabBtnMarkRed'
        Name = 'TabBtnMarkRed'
      end
      item
        CollectionIndex = 17
        CollectionName = 'TabBtnNemp'
        Name = 'TabBtnNemp'
      end
      item
        CollectionIndex = 18
        CollectionName = 'TabBtnTagCloud'
        Name = 'TabBtnTagCloud'
      end
      item
        CollectionIndex = 19
        CollectionName = 'TabBtnViewLocked'
        Name = 'TabBtnViewLocked'
      end
      item
        CollectionIndex = 20
        CollectionName = 'TabBtnViewUnlocked'
        Name = 'TabBtnViewUnlocked'
      end
      item
        CollectionIndex = 21
        CollectionName = 'TabBtnOverlayAlert'
        Name = 'TabBtnOverlayAlert'
      end>
    ImageCollection = DataModuleGui.ICTabButtons
    Width = 24
    Height = 24
    Left = 40
    Top = 43
  end
  object vilIconsWindows: TVirtualImageList
    AutoFill = True
    Images = <
      item
        CollectionIndex = 0
        CollectionName = 'MenuInfo'
        Name = 'MenuInfo'
      end
      item
        CollectionIndex = 1
        CollectionName = 'MenuAddFolder'
        Name = 'MenuAddFolder'
      end
      item
        CollectionIndex = 2
        CollectionName = 'MenuBirthday'
        Name = 'MenuBirthday'
      end
      item
        CollectionIndex = 3
        CollectionName = 'MenuCleanUp'
        Name = 'MenuCleanUp'
      end
      item
        CollectionIndex = 4
        CollectionName = 'MenuCloseNemp'
        Name = 'MenuCloseNemp'
      end
      item
        CollectionIndex = 5
        CollectionName = 'MenuConfigureLibrary'
        Name = 'MenuConfigureLibrary'
      end
      item
        CollectionIndex = 6
        CollectionName = 'MenuDelete'
        Name = 'MenuDelete'
      end
      item
        CollectionIndex = 7
        CollectionName = 'MenuEffects'
        Name = 'MenuEffects'
      end
      item
        CollectionIndex = 8
        CollectionName = 'MenuHeadphones'
        Name = 'MenuHeadphones'
      end
      item
        CollectionIndex = 9
        CollectionName = 'MenuHelp'
        Name = 'MenuHelp'
      end
      item
        CollectionIndex = 10
        CollectionName = 'MenuKeyboard'
        Name = 'MenuKeyboard'
      end
      item
        CollectionIndex = 11
        CollectionName = 'MenuLastFM'
        Name = 'MenuLastFM'
      end
      item
        CollectionIndex = 12
        CollectionName = 'MenuMarkAll'
        Name = 'MenuMarkAll'
      end
      item
        CollectionIndex = 13
        CollectionName = 'MenuMarkBlack'
        Name = 'MenuMarkBlack'
      end
      item
        CollectionIndex = 14
        CollectionName = 'MenuMarkBlue'
        Name = 'MenuMarkBlue'
      end
      item
        CollectionIndex = 15
        CollectionName = 'MenuMarkGreen'
        Name = 'MenuMarkGreen'
      end
      item
        CollectionIndex = 16
        CollectionName = 'MenuMarkRed'
        Name = 'MenuMarkRed'
      end
      item
        CollectionIndex = 17
        CollectionName = 'MenuNempLogo'
        Name = 'MenuNempLogo'
      end
      item
        CollectionIndex = 18
        CollectionName = 'MenuOpen'
        Name = 'MenuOpen'
      end
      item
        CollectionIndex = 19
        CollectionName = 'MenuPlay'
        Name = 'MenuPlay'
      end
      item
        CollectionIndex = 20
        CollectionName = 'MenuRefresh'
        Name = 'MenuRefresh'
      end
      item
        CollectionIndex = 21
        CollectionName = 'MenuReplayGain'
        Name = 'MenuReplayGain'
      end
      item
        CollectionIndex = 22
        CollectionName = 'MenuSave'
        Name = 'MenuSave'
      end
      item
        CollectionIndex = 23
        CollectionName = 'MenuSearch'
        Name = 'MenuSearch'
      end
      item
        CollectionIndex = 24
        CollectionName = 'MenuSettings'
        Name = 'MenuSettings'
      end
      item
        CollectionIndex = 25
        CollectionName = 'MenuShutdown'
        Name = 'MenuShutdown'
      end
      item
        CollectionIndex = 26
        CollectionName = 'MenuSkins'
        Name = 'MenuSkins'
      end
      item
        CollectionIndex = 27
        CollectionName = 'MenuSort'
        Name = 'MenuSort'
      end
      item
        CollectionIndex = 28
        CollectionName = 'MenuStarEmpty'
        Name = 'MenuStarEmpty'
      end
      item
        CollectionIndex = 29
        CollectionName = 'MenuStarFull'
        Name = 'MenuStarFull'
      end
      item
        CollectionIndex = 30
        CollectionName = 'MenuStarHalf'
        Name = 'MenuStarHalf'
      end
      item
        CollectionIndex = 31
        CollectionName = 'MenuStream'
        Name = 'MenuStream'
      end
      item
        CollectionIndex = 32
        CollectionName = 'MenuTagCloud'
        Name = 'MenuTagCloud'
      end
      item
        CollectionIndex = 33
        CollectionName = 'MenuWarning'
        Name = 'MenuWarning'
      end
      item
        CollectionIndex = 34
        CollectionName = 'Menuwinamp'
        Name = 'Menuwinamp'
      end
      item
        CollectionIndex = 35
        CollectionName = 'MenuWizard'
        Name = 'MenuWizard'
      end
      item
        CollectionIndex = 36
        CollectionName = 'MenuAddMusic'
        Name = 'MenuAddMusic'
      end
      item
        CollectionIndex = 37
        CollectionName = 'MenuCDDA'
        Name = 'MenuCDDA'
      end
      item
        CollectionIndex = 38
        CollectionName = 'MenuAddToLibrary'
        Name = 'MenuAddToLibrary'
      end
      item
        CollectionIndex = 39
        CollectionName = 'MenuUSB'
        Name = 'MenuUSB'
      end
      item
        CollectionIndex = 40
        CollectionName = 'MenuFileMissing'
        Name = 'MenuFileMissing'
      end
      item
        CollectionIndex = 41
        CollectionName = 'MenuInfoReplace'
        Name = 'MenuInfoReplace'
      end
      item
        CollectionIndex = 42
        CollectionName = 'MenuOk'
        Name = 'MenuOk'
      end
      item
        CollectionIndex = 43
        CollectionName = 'MenuPause'
        Name = 'MenuPause'
      end
      item
        CollectionIndex = 44
        CollectionName = 'MenuReplayGainDisabled'
        Name = 'MenuReplayGainDisabled'
      end
      item
        CollectionIndex = 45
        CollectionName = 'MenuStop'
        Name = 'MenuStop'
      end
      item
        CollectionIndex = 46
        CollectionName = 'MenuTimer'
        Name = 'MenuTimer'
      end
      item
        CollectionIndex = 47
        CollectionName = 'MenuWarningRed'
        Name = 'MenuWarningRed'
      end
      item
        CollectionIndex = 48
        CollectionName = 'MenuNempUpdate'
        Name = 'MenuNempUpdate'
      end
      item
        CollectionIndex = 49
        CollectionName = 'MenuEmpty'
        Name = 'MenuEmpty'
      end
      item
        CollectionIndex = 50
        CollectionName = 'MenuTreeCollapse'
        Name = 'MenuTreeCollapse'
      end
      item
        CollectionIndex = 51
        CollectionName = 'MenuTreeExpand'
        Name = 'MenuTreeExpand'
      end
      item
        CollectionIndex = 52
        CollectionName = 'ToolBtnBGDisabled'
        Name = 'ToolBtnBGDisabled'
      end
      item
        CollectionIndex = 53
        CollectionName = 'ToolBtnBGDown'
        Name = 'ToolBtnBGDown'
      end
      item
        CollectionIndex = 54
        CollectionName = 'ToolBtnBGHighlight'
        Name = 'ToolBtnBGHighlight'
      end
      item
        CollectionIndex = 55
        CollectionName = 'ToolBtnBGNormal'
        Name = 'ToolBtnBGNormal'
      end
      item
        CollectionIndex = 56
        CollectionName = 'ToolBtnBirthday'
        Name = 'ToolBtnBirthday'
      end
      item
        CollectionIndex = 57
        CollectionName = 'ToolBtnCloseNemp'
        Name = 'ToolBtnCloseNemp'
      end
      item
        CollectionIndex = 58
        CollectionName = 'ToolBtnLastFM'
        Name = 'ToolBtnLastFM'
      end
      item
        CollectionIndex = 59
        CollectionName = 'ToolBtnShutdown'
        Name = 'ToolBtnShutdown'
      end
      item
        CollectionIndex = 60
        CollectionName = 'ToolBtnWarning'
        Name = 'ToolBtnWarning'
      end
      item
        CollectionIndex = 61
        CollectionName = 'ToolBtnwinamp'
        Name = 'ToolBtnwinamp'
      end
      item
        CollectionIndex = 62
        CollectionName = 'SysBtnCloseForm'
        Name = 'SysBtnCloseForm'
      end
      item
        CollectionIndex = 63
        CollectionName = 'SysBtnCloseNemp'
        Name = 'SysBtnCloseNemp'
      end
      item
        CollectionIndex = 64
        CollectionName = 'SysBtnMinimize'
        Name = 'SysBtnMinimize'
      end
      item
        CollectionIndex = 65
        CollectionName = 'ToolBtnWebserver'
        Name = 'ToolBtnWebserver'
      end
      item
        CollectionIndex = 66
        CollectionName = 'BtnVolumeHigh'
        Name = 'BtnVolumeHigh'
      end
      item
        CollectionIndex = 67
        CollectionName = 'BtnVolumeLow'
        Name = 'BtnVolumeLow'
      end
      item
        CollectionIndex = 68
        CollectionName = 'BtnVolumeMute'
        Name = 'BtnVolumeMute'
      end
      item
        CollectionIndex = 69
        CollectionName = 'MenuPlayNext'
        Name = 'MenuPlayNext'
      end
      item
        CollectionIndex = 70
        CollectionName = 'MenuPlayPrev'
        Name = 'MenuPlayPrev'
      end
      item
        CollectionIndex = 71
        CollectionName = 'MenuCancel'
        Name = 'MenuCancel'
      end
      item
        CollectionIndex = 72
        CollectionName = 'TreeCleanChecked'
        Name = 'TreeCleanChecked'
      end
      item
        CollectionIndex = 73
        CollectionName = 'TreeCleanUnchecked'
        Name = 'TreeCleanUnchecked'
      end>
    ImageCollection = DataModuleGui.ICIcons
    Left = 40
    Top = 99
  end
  object vilIconsSkin: TVirtualImageList
    AutoFill = True
    Images = <>
    ImageCollection = DataModuleGui.ICSkinIcons
    Left = 128
    Top = 99
  end
  object Medialist_View_PopupMenu: TPopupMenu
    Left = 272
    Top = 64
  end
  object VST_ColumnPopup: TPopupMenu
    Left = 272
    Top = 120
  end
  object QuickSearchHistory_PopupMenu: TPopupMenu
    Left = 272
    Top = 176
  end
  object DefaultRatingPainter: TRatingPainter
    Images = vilIconsWindows
    StarFullIdx = 29
    StarHalfIdx = 30
    StarEmptyIdx = 28
    CountIconIdx = 19
    StarFullName = 'MenuStarFull'
    StarHalfName = 'MenuStarHalf'
    StarEmptyName = 'MenuStarEmpty'
    CountIconName = 'MenuPlay'
    Left = 440
    Top = 72
  end
  object SkinRatingPainter: TRatingPainter
    Images = vilIconsSkin
    StarFullIdx = -1
    StarHalfIdx = -1
    StarEmptyIdx = -1
    CountIconIdx = -1
    StarFullName = 'MenuStarFull'
    StarHalfName = 'MenuStarHalf'
    StarEmptyName = 'MenuStarEmpty'
    CountIconName = 'MenuPlay'
    Left = 440
    Top = 136
  end
end
