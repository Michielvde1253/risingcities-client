package net.bigpoint.cityrama.view.featuredEvent.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventTooltip;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FeaturedEventSingleTooltipSkin extends SparkSkin
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _1977189542headerIcon:BriskImageDynaLib;
      
      private var _177936123infoText:LocaLabel;
      
      private var _770681112progressTimer:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FeaturedEventTooltip;
      
      public function FeaturedEventSingleTooltipSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr67);
            }
            this.width = 250;
            if(_loc1_ || Boolean(this))
            {
               this.minHeight = 90;
               if(_loc2_)
               {
               }
            }
            §§goto(addr67);
         }
         this.mxmlContent = [this._FeaturedEventSingleTooltipSkin_Group1_c()];
         addr67:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr32);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               addr32:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function _FeaturedEventSingleTooltipSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr76);
            }
         }
         _loc1_.mxmlContent = [this._FeaturedEventSingleTooltipSkin_Group2_c()];
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr76);
               }
            }
         }
         addr76:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._FeaturedEventSingleTooltipSkin_RentCollectorBubbleComponent1_i(),this._FeaturedEventSingleTooltipSkin_HGroup1_c(),this._FeaturedEventSingleTooltipSkin_BriskImageDynaLib4_i(),this._FeaturedEventSingleTooltipSkin_HGroup2_c(),this._FeaturedEventSingleTooltipSkin_VGroup1_c()];
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.right = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr66);
            }
            _loc1_.id = "bubble";
            if(!(_loc3_ && Boolean(this)))
            {
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               this.bubble = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr66);
         }
         addr98:
         BindingManager.executeBindings(this,"bubble",this.bubble);
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = 5;
               if(_loc3_)
               {
               }
               §§goto(addr66);
            }
            _loc1_.right = 15;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && Boolean(this))
               {
               }
            }
            addr66:
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.top = 9;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr122);
            }
            _loc1_.document = this;
            §§goto(addr122);
         }
         _loc1_.height = 30;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._FeaturedEventSingleTooltipSkin_BriskImageDynaLib1_c(),this._FeaturedEventSingleTooltipSkin_BriskImageDynaLib2_c(),this._FeaturedEventSingleTooltipSkin_BriskImageDynaLib3_c()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            addr122:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _FeaturedEventSingleTooltipSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc2_)
               {
               }
               addr54:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr59:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               §§goto(addr54);
            }
            §§goto(addr59);
         }
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc3_)
               {
               }
               addr59:
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr74:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.percentWidth = 90;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr59);
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.left = -5;
               if(!_loc3_)
               {
                  _loc1_.top = -5;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "headerIcon";
                     if(!(_loc3_ && _loc3_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr83:
                     this.headerIcon = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr83);
         }
         addr93:
         BindingManager.executeBindings(this,"headerIcon",this.headerIcon);
         addr99:
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 40;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.top = 11;
               if(_loc2_)
               {
               }
               addr56:
               _loc1_.height = 30;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.mxmlContent = [this._FeaturedEventSingleTooltipSkin_LocaLabel1_i()];
                        addr81:
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  §§goto(addr113);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr113);
            }
            _loc1_.document = this;
            addr113:
            return _loc1_;
         }
         _loc1_.right = 33;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr56);
         }
         §§goto(addr81);
      }
      
      private function _FeaturedEventSingleTooltipSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "eventName";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.maxWidth = 170;
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
            _loc1_.maxDisplayedLines = 2;
            if(!_loc2_)
            {
               _loc1_.id = "header";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr69);
                  }
               }
            }
            §§goto(addr84);
         }
         this.header = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr84:
            BindingManager.executeBindings(this,"header",this.header);
            §§goto(addr69);
         }
         addr69:
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.left = 5;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.right = 15;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr90);
            }
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            _loc1_.paddingTop = 45;
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._FeaturedEventSingleTooltipSkin_LocaLabel2_i(),this._FeaturedEventSingleTooltipSkin_TimerBarComponent1_i(),this._FeaturedEventSingleTooltipSkin_Group3_c()];
         if(_loc3_ || Boolean(_loc1_))
         {
            addr80:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr90:
                  _loc1_.document = this;
                  §§goto(addr93);
               }
            }
            addr93:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _FeaturedEventSingleTooltipSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 60;
            if(_loc3_)
            {
               _loc1_.styleName = "residentialCycleText";
               if(_loc3_)
               {
                  _loc1_.id = "infoText";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr79);
         }
         this.infoText = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr79:
            BindingManager.executeBindings(this,"infoText",this.infoText);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc2_)
         {
            _loc1_.showBoostButton = false;
            if(!_loc3_)
            {
               _loc1_.revertFlow = true;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.width = 170;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            _loc1_.id = "progressTimer";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               addr78:
               this.progressTimer = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"progressTimer",this.progressTimer);
         addr94:
         return _loc1_;
      }
      
      private function _FeaturedEventSingleTooltipSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 5;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1378241396bubble;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1378241396bubble = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1221270899header = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerIcon() : BriskImageDynaLib
      {
         return this._1977189542headerIcon;
      }
      
      public function set headerIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1977189542headerIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1977189542headerIcon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerIcon",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177936123infoText;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._177936123infoText = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressTimer() : TimerBarComponent
      {
         return this._770681112progressTimer;
      }
      
      public function set progressTimer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._770681112progressTimer;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._770681112progressTimer = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressTimer",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FeaturedEventTooltip
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FeaturedEventTooltip) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
      }
   }
}

