package net.bigpoint.cityrama.view.featureScreens.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureCharacterScreenVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   public class FeatureCharacterScreen extends PaperPopupWindow
   {
      public static const INTRO_BUTTON_CLICKED:String = "INTRO_BUTTON_CLICKED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         INTRO_BUTTON_CLICKED = "INTRO_BUTTON_CLICKED";
         if(_loc1_)
         {
         }
         §§goto(addr47);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "closeButton":false,
         "controlBarGroup":false,
         "contentGroup":false,
         "backButton":false,
         "tabBar":false,
         "sideMenu":false,
         "titleDisplay":false
      };
      
      addr47:
      
      private var _1443225712characterGfx:BriskImageDynaLib;
      
      private var _1790120620characterName:LocaLabel;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _320321758gfxLeft_storyScreen:BriskImageDynaLib;
      
      private var _794730917gfxRight_storyScreen:BriskImageDynaLib;
      
      private var _990699913introductionScreenComponent:HGroup;
      
      private var _1984686051layerButton:MultistateButton;
      
      private var _407411515mainGfx_introductionScreen:BriskImageDynaLib;
      
      private var _1439580930mainGfx_storyScreen:BriskImageDynaLib;
      
      private var _304398368mainLayerHeader_introductionScreen:LocaLabel;
      
      private var _1891767488mainLayerText_introductionScreen:LocaLabel;
      
      private var _724451559mainLayerText_storyScreen:LocaLabel;
      
      private var _1746842564storyScreenComponent:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:FeatureCharacterScreenVo;
      
      private var _isDirty:Boolean = false;
      
      public function FeatureCharacterScreen()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && _loc1_))
         {
            this.showBackButton = false;
            if(_loc2_)
            {
            }
            §§goto(addr67);
         }
         addr62:
         this.styleName = "introduction";
         if(_loc1_)
         {
            addr67:
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._FeatureCharacterScreen_Array1_c);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr58);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr58);
         }
         addr58:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:FeatureCharacterScreenVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || _loc2_)
               {
                  this._isDirty = true;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         this._data = param1;
         addr49:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc2_ || Boolean(this))
            {
               §§push(this._isDirty);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr215);
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§pop();
                     addr96:
                     if(!_loc3_)
                     {
                        §§push(this._data);
                        if(_loc2_ || _loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_ && _loc1_)
                           {
                           }
                           §§goto(addr215);
                        }
                        addr214:
                        addr215:
                        if(§§pop())
                        {
                           if(_loc2_ || _loc2_)
                           {
                              this.mainLayerText_storyScreen.text = this._data.mainLayerText;
                              if(!(_loc3_ && _loc3_))
                              {
                                 this.mainGfx_storyScreen.briskDynaVo = this._data.mainGfx;
                                 if(!_loc3_)
                                 {
                                    addr244:
                                    this.gfxLeft_storyScreen.briskDynaVo = this._data.smallGfxLeft;
                                    if(_loc2_)
                                    {
                                       this.gfxRight_storyScreen.briskDynaVo = this._data.smallGfxRight;
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              addr276:
                              this.mainLayerText_introductionScreen.text = this._data.mainLayerText;
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr290);
                        }
                        else
                        {
                           this.mainLayerHeader_introductionScreen.text = this._data.mainLayerTextHeader;
                           if(!_loc3_)
                           {
                              §§goto(addr276);
                           }
                        }
                        this.mainGfx_introductionScreen.briskDynaVo = this._data.mainGfx;
                        addr290:
                        return;
                        §§push(§§pop().isStoryScreen);
                     }
                     this.title = this._data.title;
                     if(!_loc3_)
                     {
                        addr103:
                        this.flavourText.text = this._data.flavourText;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     addr152:
                     this.layerButton.toolTip = this._data.buttonTooltip;
                     addr147:
                     addr151:
                     addr149:
                     if(!(_loc3_ && _loc2_))
                     {
                        this.characterName.text = this._data.characterName;
                        if(_loc2_)
                        {
                           addr168:
                           this.characterGfx.briskDynaVo = this._data.characterGfx;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr244);
                        }
                        §§goto(addr215);
                     }
                     this.introductionScreenComponent.includeInLayout = this.introductionScreenComponent.visible = !this._data.isStoryScreen;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr244);
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     this._isDirty = false;
                     if(!_loc3_)
                     {
                        this.setStyle("styleName",this._data.layerStyleName);
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr96);
                        }
                        §§goto(addr168);
                     }
                     §§goto(addr103);
                  }
                  addr212:
                  §§goto(addr214);
                  §§push(this._data);
               }
               §§goto(addr290);
            }
            this.storyScreenComponent.includeInLayout = this.storyScreenComponent.visible = this._data.isStoryScreen;
            if(_loc2_)
            {
               §§goto(addr212);
            }
            §§goto(addr244);
         }
         §§push(this.layerButton);
         if(_loc2_ || _loc2_)
         {
            §§push(this._data);
            if(_loc2_)
            {
               §§push(§§pop().buttonLabel);
               if(_loc2_)
               {
                  §§pop().label = §§pop();
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr147);
                  }
                  §§goto(addr212);
               }
               §§goto(addr152);
            }
            §§goto(addr151);
         }
         §§goto(addr149);
      }
      
      private function handleButtonClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            dispatchEvent(new Event(INTRO_BUTTON_CLICKED,true));
            if(_loc1_)
            {
            }
            §§goto(addr39);
         }
         this.layerButton.enabled = false;
         addr39:
      }
      
      private function _FeatureCharacterScreen_Array1_c() : Array
      {
         return [this._FeatureCharacterScreen_Group1_c(),this._FeatureCharacterScreen_Group5_c(),this._FeatureCharacterScreen_Group6_c(),this._FeatureCharacterScreen_MultistateButton1_i()];
      }
      
      private function _FeatureCharacterScreen_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.right = 5;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.width = 520;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr84);
            }
            _loc1_.mxmlContent = [this._FeatureCharacterScreen_BriskImageDynaLib1_c(),this._FeatureCharacterScreen_HGroup1_i(),this._FeatureCharacterScreen_HGroup3_i()];
            addr61:
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr84);
            }
            §§goto(addr89);
         }
         _loc1_.top = 70;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr61);
         }
         addr84:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr89:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_welcomescreen";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = 40;
            if(!_loc3_)
            {
               _loc1_.right = 2;
               if(_loc3_)
               {
               }
            }
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.includeInLayout = false;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.visible = false;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr107);
               }
            }
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_VGroup1_c(),this._FeatureCharacterScreen_Group3_c()];
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "introductionScreenComponent";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr117);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr107:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr112:
                  this.introductionScreenComponent = _loc1_;
                  if(!_loc3_)
                  {
                     addr117:
                     BindingManager.executeBindings(this,"introductionScreenComponent",this.introductionScreenComponent);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr112);
      }
      
      private function _FeatureCharacterScreen_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 260;
               if(_loc3_)
               {
               }
               §§goto(addr66);
            }
            addr63:
            _loc1_.document = this;
            §§goto(addr66);
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_Group2_c(),this._FeatureCharacterScreen_HGroup2_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr66:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _FeatureCharacterScreen_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 250;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._FeatureCharacterScreen_Rect1_c(),this._FeatureCharacterScreen_LocaLabel1_i()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.left = 5;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 5;
               if(!_loc2_)
               {
                  _loc1_.bottomLeftRadiusX = 10;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.bottomLeftRadiusY = 30;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  addr87:
                  _loc1_.topLeftRadiusY = 30;
                  if(!_loc2_)
                  {
                     addr92:
                     _loc1_.topRightRadiusX = 10;
                     if(_loc3_)
                     {
                        addr97:
                        _loc1_.topRightRadiusY = 30;
                        if(_loc3_)
                        {
                        }
                        addr129:
                        _loc1_.fill = this._FeatureCharacterScreen_RadialGradient1_c();
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.height = 25;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.maxHeight = 25;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr129);
                     }
                     addr142:
                     _loc1_.initialized(this,null);
                  }
               }
               _loc1_.bottomRightRadiusX = 10;
               if(!_loc2_)
               {
                  _loc1_.bottomRightRadiusY = 30;
                  if(!_loc2_)
                  {
                     _loc1_.topLeftRadiusX = 10;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr97);
                  }
                  §§goto(addr87);
               }
               §§goto(addr92);
            }
            §§goto(addr146);
         }
         _loc1_.filters = [this._FeatureCharacterScreen_DropShadowFilter1_c()];
         if(!_loc2_)
         {
            §§goto(addr142);
         }
         addr146:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.entries = [this._FeatureCharacterScreen_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc2_)
         {
            _loc1_.color = 165328;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.ratio = 0.5;
               if(_loc2_)
               {
               }
            }
            §§goto(addr45);
         }
         _loc1_.alpha = 0.45;
         addr45:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc3_)
         {
            _loc1_.distance = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.blurX = 3;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.blurY = 3;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr72);
            }
            §§goto(addr69);
         }
         _loc1_.color = 165328;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr69:
            _loc1_.alpha = 0.45;
            §§goto(addr72);
         }
         addr72:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.verticalCenter = 4;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr100);
            }
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.styleName = "infrastructureFeatureScreenHeader";
               if(!_loc2_)
               {
                  _loc1_.id = "mainLayerHeader_introductionScreen";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr84:
            this.mainLayerHeader_introductionScreen = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               addr94:
               BindingManager.executeBindings(this,"mainLayerHeader_introductionScreen",this.mainLayerHeader_introductionScreen);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _FeatureCharacterScreen_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.verticalCenter = -1;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.percentWidth = 90;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.height = 160;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr113);
            }
            §§goto(addr100);
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_LocaLabel2_i()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr100:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr110:
                  _loc1_.document = this;
               }
            }
            addr113:
            return _loc1_;
         }
         §§goto(addr110);
      }
      
      private function _FeatureCharacterScreen_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "mainflavourIfiScreen";
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            _loc1_.id = "mainLayerText_introductionScreen";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr58:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                        addr63:
                        this.mainLayerText_introductionScreen = _loc1_;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr79);
                     }
                     BindingManager.executeBindings(this,"mainLayerText_introductionScreen",this.mainLayerText_introductionScreen);
                     §§goto(addr79);
                  }
                  addr79:
                  return _loc1_;
               }
               §§goto(addr63);
            }
         }
         §§goto(addr58);
      }
      
      private function _FeatureCharacterScreen_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_BriskImageDynaLib2_i(),this._FeatureCharacterScreen_BriskImageDynaLib3_c(),this._FeatureCharacterScreen_BriskImageDynaLib4_c()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "iquest_academy";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.right = 17;
                  if(_loc3_)
                  {
                     _loc1_.id = "mainGfx_introductionScreen";
                     if(_loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr74:
               this.mainGfx_introductionScreen = _loc1_;
               if(!(_loc2_ && _loc3_))
               {
                  addr84:
                  BindingManager.executeBindings(this,"mainGfx_introductionScreen",this.mainGfx_introductionScreen);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr74);
         }
         §§goto(addr84);
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc2_)
               {
               }
               addr68:
               _loc1_.horizontalCenter = -1;
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
               §§goto(addr86);
            }
            _loc1_.top = -8;
            if(_loc3_)
            {
            }
            addr86:
            return _loc1_;
         }
         _loc1_.width = 130;
         if(_loc3_ && Boolean(this))
         {
         }
         §§goto(addr68);
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr91);
            }
            _loc1_.horizontalCenter = -1;
            §§goto(addr61);
         }
         _loc1_.bottom = -5;
         if(_loc2_)
         {
            _loc1_.width = 130;
            if(!_loc3_)
            {
               §§goto(addr61);
            }
            §§goto(addr78);
         }
         addr61:
         if(!(_loc3_ && _loc2_))
         {
            addr78:
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.top = 40;
            if(!_loc2_)
            {
               _loc1_.right = 2;
               if(!_loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_)
                     {
                     }
                  }
                  addr57:
                  _loc1_.mxmlContent = [this._FeatureCharacterScreen_VGroup2_c(),this._FeatureCharacterScreen_Group4_c()];
                  if(_loc3_)
                  {
                     _loc1_.id = "storyScreenComponent";
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr109);
               }
               §§goto(addr98);
            }
            _loc1_.visible = false;
            if(!_loc2_)
            {
               §§goto(addr57);
            }
            addr98:
            this.storyScreenComponent = _loc1_;
            if(_loc3_)
            {
            }
            addr109:
            return _loc1_;
         }
         BindingManager.executeBindings(this,"storyScreenComponent",this.storyScreenComponent);
         §§goto(addr57);
      }
      
      private function _FeatureCharacterScreen_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._FeatureCharacterScreen_HGroup4_c(),this._FeatureCharacterScreen_LocaLabel3_i()];
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr68);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._FeatureCharacterScreen_BriskImageDynaLib5_i(),this._FeatureCharacterScreen_BriskImageDynaLib6_i()];
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "iquest_firedept";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "gfxLeft_storyScreen";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               addr78:
               this.gfxLeft_storyScreen = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"gfxLeft_storyScreen",this.gfxLeft_storyScreen);
            addr94:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         §§goto(addr78);
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "iquest_catshot";
               if(_loc2_)
               {
                  _loc1_.id = "gfxRight_storyScreen";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     addr78:
                     this.gfxRight_storyScreen = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"gfxRight_storyScreen",this.gfxRight_storyScreen);
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr78);
         }
         addr94:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalCenter = -2;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.width = 240;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.styleName = "infraStoryLayerSmallFlavourText";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr99:
                  BindingManager.executeBindings(this,"mainLayerText_storyScreen",this.mainLayerText_storyScreen);
               }
               §§goto(addr105);
            }
            _loc1_.id = "mainLayerText_storyScreen";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr105);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr105);
         }
         this.mainLayerText_storyScreen = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr65);
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_BriskImageDynaLib7_i(),this._FeatureCharacterScreen_BriskImageDynaLib8_c(),this._FeatureCharacterScreen_BriskImageDynaLib9_c()];
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr65);
         }
         addr65:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "iquest_gradeshot";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "mainGfx_storyScreen";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr84:
               BindingManager.executeBindings(this,"mainGfx_storyScreen",this.mainGfx_storyScreen);
            }
            §§goto(addr90);
         }
         this.mainGfx_storyScreen = _loc1_;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.top = -8;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.width = 130;
                     if(!_loc3_)
                     {
                        _loc1_.horizontalCenter = -1;
                        if(_loc3_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc3_ || _loc3_)
               {
               }
               addr52:
               _loc1_.width = 130;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.horizontalCenter = -1;
                  if(_loc2_)
                  {
                  }
                  addr84:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr84);
                  }
               }
            }
            _loc1_.bottom = -5;
            if(_loc2_)
            {
            }
            §§goto(addr52);
         }
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = 90;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.left = 20;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr81);
            }
            §§goto(addr78);
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_BriskImageDynaLib10_i(),this._FeatureCharacterScreen_LocaLabel4_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  addr78:
                  _loc1_.document = this;
                  §§goto(addr81);
               }
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "iquest_teacher";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 10;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr109);
               }
               §§goto(addr76);
            }
            _loc1_.horizontalCenter = -1;
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "characterGfx";
               if(!_loc3_)
               {
                  addr76:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr88:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.characterGfx = _loc1_;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr109);
               }
               §§goto(addr88);
            }
         }
         BindingManager.executeBindings(this,"characterGfx",this.characterGfx);
         addr109:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 185;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.bottom = 13;
               if(!_loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.styleName = "featureBubbleText";
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.id = "characterName";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && _loc3_))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  this.characterName = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"characterName",this.characterName);
         addr100:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = 18;
            if(_loc2_ || _loc3_)
            {
            }
            addr67:
            _loc1_.document = this;
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._FeatureCharacterScreen_BriskImageDynaLib11_c(),this._FeatureCharacterScreen_HGroup5_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr70:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _FeatureCharacterScreen_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.dynaBmpSourceName = "bubble-top";
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 700;
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.top = 8;
                     if(_loc2_)
                     {
                        _loc1_.height = 62;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                     }
                     addr95:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               _loc1_.mxmlContent = [this._FeatureCharacterScreen_LocaLabel5_i()];
               if(!_loc3_)
               {
                  §§goto(addr95);
               }
            }
            §§goto(addr108);
         }
         _loc1_.document = this;
         addr108:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.id = "flavourText";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           §§goto(addr89);
                        }
                     }
                  }
               }
               addr78:
               this.flavourText = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr78);
         }
         addr83:
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr89:
         return _loc1_;
      }
      
      private function _FeatureCharacterScreen_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 15;
            if(_loc3_)
            {
               _loc1_.right = 5;
               if(!_loc2_)
               {
                  _loc1_.width = 184;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr102);
               }
               _loc1_.addEventListener("click",this.__layerButton_click);
               if(!_loc2_)
               {
                  _loc1_.id = "layerButton";
                  if(_loc3_)
                  {
                  }
                  addr96:
                  BindingManager.executeBindings(this,"layerButton",this.layerButton);
                  §§goto(addr102);
               }
            }
            addr69:
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr86);
            }
            §§goto(addr96);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         addr86:
         this.layerButton = _loc1_;
         if(_loc3_ || _loc2_)
         {
         }
         addr102:
         return _loc1_;
      }
      
      public function __layerButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.handleButtonClick();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get characterGfx() : BriskImageDynaLib
      {
         return this._1443225712characterGfx;
      }
      
      public function set characterGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1443225712characterGfx;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1443225712characterGfx = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterGfx",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get characterName() : LocaLabel
      {
         return this._1790120620characterName;
      }
      
      public function set characterName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1790120620characterName;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterName",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1790120620characterName = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._800887486flavourText = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get gfxLeft_storyScreen() : BriskImageDynaLib
      {
         return this._320321758gfxLeft_storyScreen;
      }
      
      public function set gfxLeft_storyScreen(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._320321758gfxLeft_storyScreen;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._320321758gfxLeft_storyScreen = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gfxLeft_storyScreen",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get gfxRight_storyScreen() : BriskImageDynaLib
      {
         return this._794730917gfxRight_storyScreen;
      }
      
      public function set gfxRight_storyScreen(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._794730917gfxRight_storyScreen;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._794730917gfxRight_storyScreen = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gfxRight_storyScreen",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get introductionScreenComponent() : HGroup
      {
         return this._990699913introductionScreenComponent;
      }
      
      public function set introductionScreenComponent(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._990699913introductionScreenComponent;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._990699913introductionScreenComponent = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"introductionScreenComponent",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get layerButton() : MultistateButton
      {
         return this._1984686051layerButton;
      }
      
      public function set layerButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1984686051layerButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1984686051layerButton = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerButton",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGfx_introductionScreen() : BriskImageDynaLib
      {
         return this._407411515mainGfx_introductionScreen;
      }
      
      public function set mainGfx_introductionScreen(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._407411515mainGfx_introductionScreen;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._407411515mainGfx_introductionScreen = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGfx_introductionScreen",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGfx_storyScreen() : BriskImageDynaLib
      {
         return this._1439580930mainGfx_storyScreen;
      }
      
      public function set mainGfx_storyScreen(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1439580930mainGfx_storyScreen;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1439580930mainGfx_storyScreen = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGfx_storyScreen",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainLayerHeader_introductionScreen() : LocaLabel
      {
         return this._304398368mainLayerHeader_introductionScreen;
      }
      
      public function set mainLayerHeader_introductionScreen(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._304398368mainLayerHeader_introductionScreen;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._304398368mainLayerHeader_introductionScreen = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainLayerHeader_introductionScreen",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainLayerText_introductionScreen() : LocaLabel
      {
         return this._1891767488mainLayerText_introductionScreen;
      }
      
      public function set mainLayerText_introductionScreen(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1891767488mainLayerText_introductionScreen;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1891767488mainLayerText_introductionScreen = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainLayerText_introductionScreen",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mainLayerText_storyScreen() : LocaLabel
      {
         return this._724451559mainLayerText_storyScreen;
      }
      
      public function set mainLayerText_storyScreen(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._724451559mainLayerText_storyScreen;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._724451559mainLayerText_storyScreen = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainLayerText_storyScreen",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get storyScreenComponent() : HGroup
      {
         return this._1746842564storyScreenComponent;
      }
      
      public function set storyScreenComponent(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1746842564storyScreenComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1746842564storyScreenComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storyScreenComponent",_loc2_,param1));
         addr51:
      }
   }
}

