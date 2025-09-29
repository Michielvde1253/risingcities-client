package net.bigpoint.cityrama.view.quest.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   public class InfrastructureIntroScreen extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _97921but:MultistateButton;
      
      private var _1790120620characterName:LocaLabel;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _871500217introText:LocaLabel;
      
      private var _966525464mainflavour:LocaLabel;
      
      private var _683548987mainflavourHeader:LocaLabel;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _creationIsDirty:Boolean = false;
      
      public function InfrastructureIntroScreen()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr75);
            }
            this.showBackButton = false;
            if(_loc2_)
            {
            }
            §§goto(addr70);
         }
         this.styleName = "infrastructureintro";
         if(_loc1_ || _loc1_)
         {
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._InfrastructureIntroScreen_Array1_c);
            if(_loc1_)
            {
               addr70:
               this.addEventListener("creationComplete",this.___InfrastructureIntroScreen_PaperPopupWindow1_creationComplete);
               §§goto(addr75);
            }
         }
         addr75:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._creationIsDirty = true;
            if(_loc2_)
            {
            }
            §§goto(addr27);
         }
         invalidateProperties();
         addr27:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr172);
            }
            this.mainflavourHeader.text = LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.maintextHeader");
            if(_loc2_ || Boolean(this))
            {
               this.mainflavour.text = LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.maintext");
               if(_loc2_)
               {
               }
               §§goto(addr172);
            }
            §§goto(addr107);
         }
         this.introText.text = LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.sideAdvisorInfo");
         if(_loc2_)
         {
            §§goto(addr165);
         }
         addr172:
         if(this._creationIsDirty)
         {
            if(_loc2_ || _loc2_)
            {
               this._creationIsDirty = false;
               if(_loc2_ || _loc1_)
               {
                  this.title = LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.title");
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr165:
                  this.characterName.text = LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.charName");
               }
               this.flavourText.text = LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.flavour");
               if(_loc2_ || _loc1_)
               {
               }
            }
            addr107:
            §§push(this.but);
            if(_loc2_ || Boolean(this))
            {
               addr141:
               §§push(LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.button"));
               if(!(_loc1_ && Boolean(this)))
               {
                  §§pop().label = §§pop();
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.but);
                  }
               }
               §§pop().toolTip = §§pop();
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§goto(addr141);
            §§push(LocaUtils.getString("rcl.miniLayer.infrastructureintro","rcl.miniLayer.infrastructureintro.button.tooltip"));
         }
      }
      
      private function _InfrastructureIntroScreen_Array1_c() : Array
      {
         return [this._InfrastructureIntroScreen_Group1_c(),this._InfrastructureIntroScreen_Group4_c(),this._InfrastructureIntroScreen_Group5_c(),this._InfrastructureIntroScreen_Group7_c(),this._InfrastructureIntroScreen_MultistateButton1_i()];
      }
      
      private function _InfrastructureIntroScreen_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.right = 5;
            if(_loc3_)
            {
               _loc1_.width = 520;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 70;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._InfrastructureIntroScreen_BriskImageDynaLib1_c(),this._InfrastructureIntroScreen_HGroup1_c()];
               if(_loc3_ || Boolean(this))
               {
               }
               addr78:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr78);
               }
            }
         }
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_welcomescreen";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = 40;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 2;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
                  addr83:
                  _loc1_.document = this;
                  §§goto(addr86);
               }
            }
         }
         _loc1_.mxmlContent = [this._InfrastructureIntroScreen_VGroup1_c(),this._InfrastructureIntroScreen_Group3_c()];
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _InfrastructureIntroScreen_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            addr67:
            _loc1_.document = this;
            §§goto(addr70);
         }
         _loc1_.width = 260;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._InfrastructureIntroScreen_Group2_c(),this._InfrastructureIntroScreen_LocaLabel2_i()];
            if(_loc3_ && _loc2_)
            {
            }
            addr70:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr67);
            }
         }
         §§goto(addr67);
      }
      
      private function _InfrastructureIntroScreen_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 250;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._InfrastructureIntroScreen_Rect1_c(),this._InfrastructureIntroScreen_LocaLabel1_i()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr80);
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               addr77:
               _loc1_.document = this;
               §§goto(addr80);
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.left = 5;
            if(_loc2_)
            {
               _loc1_.right = 5;
               if(_loc2_)
               {
                  _loc1_.bottomLeftRadiusX = 10;
                  if(!_loc3_)
                  {
                     _loc1_.bottomLeftRadiusY = 30;
                     if(_loc3_)
                     {
                     }
                     addr49:
                     _loc1_.bottomRightRadiusY = 30;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.topLeftRadiusX = 10;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                        §§goto(addr130);
                     }
                  }
                  _loc1_.bottomRightRadiusX = 10;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr49);
                  }
                  addr91:
                  _loc1_.height = 25;
                  if(!_loc3_)
                  {
                     _loc1_.maxHeight = 25;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr114);
                  }
               }
               addr108:
               _loc1_.fill = this._InfrastructureIntroScreen_RadialGradient1_c();
               if(_loc2_)
               {
                  addr114:
                  _loc1_.filters = [this._InfrastructureIntroScreen_DropShadowFilter1_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr130);
            }
            _loc1_.topLeftRadiusY = 30;
            if(_loc2_)
            {
               _loc1_.topRightRadiusX = 10;
               if(!_loc3_)
               {
                  _loc1_.topRightRadiusY = 30;
                  if(!_loc3_)
                  {
                     §§goto(addr91);
                  }
               }
               §§goto(addr130);
            }
            §§goto(addr108);
         }
         _loc1_.initialized(this,null);
         addr130:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.entries = [this._InfrastructureIntroScreen_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_)
         {
            _loc1_.color = 165328;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.ratio = 0.5;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr46);
         }
         addr46:
         _loc1_.alpha = 0.45;
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.distance = 0;
            if(_loc2_)
            {
               _loc1_.blurX = 3;
               if(_loc3_)
               {
               }
               §§goto(addr66);
            }
            §§goto(addr58);
         }
         _loc1_.blurY = 3;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr58:
            _loc1_.color = 165328;
            if(!_loc3_)
            {
               addr63:
               _loc1_.alpha = 0.45;
            }
            addr66:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _InfrastructureIntroScreen_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 4;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr98);
               }
               this.mainflavourHeader = _loc1_;
               if(!(_loc3_ && _loc3_))
               {
                  addr98:
                  BindingManager.executeBindings(this,"mainflavourHeader",this.mainflavourHeader);
               }
               §§goto(addr104);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr104);
         }
         _loc1_.styleName = "infrastructureFeatureScreenHeader";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.text = "dev";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "mainflavourHeader";
               if(!_loc3_)
               {
                  §§goto(addr66);
               }
            }
            §§goto(addr66);
         }
         addr104:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.verticalCenter = -2;
            if(_loc3_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.percentWidth = 80;
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "mainflavourIfiScreen";
            if(_loc3_ || _loc3_)
            {
               §§goto(addr52);
            }
            addr52:
            _loc1_.text = "dev";
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "mainflavour";
               if(!(_loc2_ && _loc2_))
               {
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr110);
                  }
                  addr99:
                  this.mainflavour = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr110);
               }
               §§goto(addr104);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr99);
            }
            addr104:
            BindingManager.executeBindings(this,"mainflavour",this.mainflavour);
            addr110:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _InfrastructureIntroScreen_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._InfrastructureIntroScreen_BriskImageDynaLib2_c(),this._InfrastructureIntroScreen_BriskImageDynaLib3_c(),this._InfrastructureIntroScreen_BriskImageDynaLib4_c()];
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr77);
            }
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr64);
         }
         _loc1_.dynaBmpSourceName = "iquest_firepic";
         if(_loc3_)
         {
            _loc1_.right = 17;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr64);
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
            }
            §§goto(addr36);
         }
         _loc1_.dynaBmpSourceName = "postit_tape_top";
         if(_loc2_)
         {
            addr36:
            _loc1_.top = -8;
            if(!_loc3_)
            {
               _loc1_.width = 130;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr76);
            }
            _loc1_.horizontalCenter = -1;
            if(_loc2_)
            {
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            addr76:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc3_)
               {
               }
               addr74:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr87);
            }
            §§goto(addr84);
         }
         _loc1_.bottom = -5;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 130;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = -1;
               if(_loc3_)
               {
                  §§goto(addr74);
               }
               addr84:
               _loc1_.document = this;
               addr87:
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      private function _InfrastructureIntroScreen_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 90;
            if(!_loc2_)
            {
               _loc1_.left = 20;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._InfrastructureIntroScreen_BriskImageDynaLib5_i(),this._InfrastructureIntroScreen_LocaLabel3_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr66);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "iquest_sarika";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.top = 10;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.horizontalCenter = -1;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr110);
                  }
               }
            }
            addr104:
            BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
            §§goto(addr110);
         }
         _loc1_.id = "polaroidImage";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr110);
            }
         }
         this.polaroidImage = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr104);
         }
         addr110:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 185;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.bottom = 13;
               if(_loc2_)
               {
               }
               §§goto(addr87);
            }
         }
         _loc1_.maxDisplayedLines = 1;
         if(_loc3_)
         {
            _loc1_.styleName = "featureBubbleText";
            if(_loc3_ || _loc3_)
            {
               _loc1_.text = "dev";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr104);
            }
         }
         _loc1_.id = "characterName";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr87:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr104:
                     this.characterName = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr120);
                  }
                  BindingManager.executeBindings(this,"characterName",this.characterName);
                  addr120:
                  return _loc1_;
               }
               §§goto(addr104);
            }
         }
         §§goto(addr104);
      }
      
      private function _InfrastructureIntroScreen_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 250;
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.left = 205;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 140;
            if(_loc2_)
            {
               §§goto(addr53);
            }
            §§goto(addr66);
         }
         addr53:
         _loc1_.mxmlContent = [this._InfrastructureIntroScreen_BriskImageDynaLib6_c(),this._InfrastructureIntroScreen_BriskImageDynaLib7_c(),this._InfrastructureIntroScreen_Group6_c(),this._InfrastructureIntroScreen_HGroup2_c()];
         if(!_loc3_)
         {
            addr66:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bubble_small";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.left = 0;
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         addr63:
         _loc1_.left = 20;
         if(_loc2_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = 40;
            if(_loc3_)
            {
               _loc1_.right = 16;
               if(_loc2_)
               {
               }
               §§goto(addr44);
            }
         }
         _loc1_.mxmlContent = [this._InfrastructureIntroScreen_BriskImageDynaLib8_c()];
         if(_loc3_)
         {
            addr44:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr49:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr49);
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_infrastructurequestscreens";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "iquest_bell";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr77);
            }
            §§goto(addr69);
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr74:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr77);
            }
            addr77:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _InfrastructureIntroScreen_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.top = 30;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 60;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.width = 180;
                  if(!_loc3_)
                  {
                     _loc1_.height = 94;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr90:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._InfrastructureIntroScreen_LocaLabel4_i()];
                     if(!_loc3_)
                     {
                        §§goto(addr90);
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "welcomeIntroText";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "introText";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr78:
                     this.introText = _loc1_;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"introText",this.introText);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.top = 18;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._InfrastructureIntroScreen_BriskImageDynaLib9_c(),this._InfrastructureIntroScreen_HGroup3_c()];
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr71);
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr68:
               _loc1_.document = this;
               §§goto(addr71);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.dynaBmpSourceName = "bubble-top";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr68);
               }
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _InfrastructureIntroScreen_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 700;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr61:
                  _loc1_.height = 62;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                     }
                     addr90:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           addr100:
                           _loc1_.document = this;
                        }
                     }
                  }
                  _loc1_.mxmlContent = [this._InfrastructureIntroScreen_LocaLabel5_i()];
                  if(_loc2_)
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr100);
               }
            }
            return _loc1_;
         }
         _loc1_.top = 8;
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         §§goto(addr90);
      }
      
      private function _InfrastructureIntroScreen_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc3_ || _loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.id = "flavourText";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     addr69:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  addr79:
                  BindingManager.executeBindings(this,"flavourText",this.flavourText);
               }
               §§goto(addr85);
            }
            addr74:
            this.flavourText = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr79);
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr69);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _InfrastructureIntroScreen_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.bottom = 15;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.right = 5;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.width = 184;
                  if(_loc2_)
                  {
                     _loc1_.label = "Button";
                     if(_loc3_)
                     {
                     }
                  }
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr66:
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.but = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               _loc1_.id = "but";
               if(_loc2_)
               {
                  §§goto(addr61);
               }
               §§goto(addr66);
            }
            BindingManager.executeBindings(this,"but",this.but);
         }
         return _loc1_;
      }
      
      public function ___InfrastructureIntroScreen_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get but() : MultistateButton
      {
         return this._97921but;
      }
      
      public function set but(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._97921but;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._97921but = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"but",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get characterName() : LocaLabel
      {
         return this._1790120620characterName;
      }
      
      public function set characterName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1790120620characterName;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterName",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1790120620characterName = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._800887486flavourText = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get introText() : LocaLabel
      {
         return this._871500217introText;
      }
      
      public function set introText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._871500217introText;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"introText",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._871500217introText = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainflavour() : LocaLabel
      {
         return this._966525464mainflavour;
      }
      
      public function set mainflavour(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._966525464mainflavour;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainflavour",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._966525464mainflavour = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get mainflavourHeader() : LocaLabel
      {
         return this._683548987mainflavourHeader;
      }
      
      public function set mainflavourHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._683548987mainflavourHeader;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._683548987mainflavourHeader = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainflavourHeader",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._2112922897polaroidImage = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

