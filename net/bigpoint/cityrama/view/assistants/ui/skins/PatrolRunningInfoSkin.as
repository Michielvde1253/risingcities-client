package net.bigpoint.cityrama.view.assistants.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.assistants.ui.components.PatrolInfoComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class PatrolRunningInfoSkin extends SparkSkin implements IStateClient2
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var _770681112progressTimer:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PatrolInfoComponent;
      
      public function PatrolRunningInfoSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 250;
                  if(_loc1_)
                  {
                  }
                  §§goto(addr92);
               }
               this.minHeight = 90;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.mxmlContent = [this._PatrolRunningInfoSkin_Group1_c()];
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr75);
            }
         }
         this.currentState = "normal";
         if(!_loc1_)
         {
            addr75:
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr92);
         }
         addr92:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr50);
         }
         addr50:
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
      
      private function _PatrolRunningInfoSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._PatrolRunningInfoSkin_Group2_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr84);
            }
         }
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._PatrolRunningInfoSkin_RentCollectorBubbleComponent1_i(),this._PatrolRunningInfoSkin_HGroup1_c(),this._PatrolRunningInfoSkin_BriskImageDynaLib4_c(),this._PatrolRunningInfoSkin_HGroup2_c(),this._PatrolRunningInfoSkin_VGroup1_c()];
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.bottom = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.right = 0;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.id = "bubble";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr79:
                        this.bubble = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.document = this;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr79);
                     }
                  }
               }
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"bubble",this.bubble);
         addr90:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 5;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.right = 15;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr120:
                  _loc1_.document = this;
                  §§goto(addr123);
               }
               _loc1_.top = 9;
               if(_loc3_ || _loc2_)
               {
               }
            }
            _loc1_.height = 30;
            if(_loc3_)
            {
            }
            §§goto(addr123);
         }
         _loc1_.mxmlContent = [this._PatrolRunningInfoSkin_BriskImageDynaLib1_c(),this._PatrolRunningInfoSkin_BriskImageDynaLib2_c(),this._PatrolRunningInfoSkin_BriskImageDynaLib3_c()];
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            addr123:
            return _loc1_;
         }
         §§goto(addr120);
      }
      
      private function _PatrolRunningInfoSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr69:
               _loc1_.document = this;
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr69);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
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
                  _loc1_.percentWidth = 90;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr67);
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr64:
               _loc1_.document = this;
               §§goto(addr67);
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
               if(!_loc3_)
               {
                  _loc1_.left = -10;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr66);
               }
               _loc1_.top = -4;
               if(_loc3_)
               {
               }
               §§goto(addr66);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.left = 5;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 11;
               if(_loc3_)
               {
                  _loc1_.right = 10;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr99);
               }
            }
            _loc1_.height = 30;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr99);
            }
            _loc1_.mxmlContent = [this._PatrolRunningInfoSkin_LocaLabel1_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         addr99:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "eventName";
            if(_loc3_)
            {
               _loc1_.maxWidth = 170;
               if(!_loc2_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "header";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  this.header = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr85);
            }
         }
         BindingManager.executeBindings(this,"header",this.header);
         addr85:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.left = 5;
            if(!_loc3_)
            {
               _loc1_.right = 15;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr94:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr104:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.paddingTop = 45;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._PatrolRunningInfoSkin_LocaLabel2_i(),this._PatrolRunningInfoSkin_TimerBarComponent1_i(),this._PatrolRunningInfoSkin_Group3_c()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr104);
         }
         §§goto(addr94);
      }
      
      private function _PatrolRunningInfoSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 60;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.styleName = "residentialCycleText";
               if(!_loc2_)
               {
                  _loc1_.id = "infoText";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ && _loc3_)
                           {
                           }
                        }
                        addr84:
                        BindingManager.executeBindings(this,"infoText",this.infoText);
                     }
                  }
               }
               §§goto(addr90);
            }
         }
         this.infoText = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc3_)
         {
            _loc1_.showBoostButton = false;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.revertFlow = true;
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
            _loc1_.width = 170;
            if(_loc2_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.id = "progressTimer";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr57:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr95);
               }
            }
            this.progressTimer = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"progressTimer",this.progressTimer);
            }
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _PatrolRunningInfoSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 5;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr39);
            }
         }
         _loc1_.document = this;
         addr39:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1378241396bubble = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
                  }
               }
            }
         }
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1221270899header = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._177936123infoText = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressTimer",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._770681112progressTimer = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PatrolInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PatrolInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

