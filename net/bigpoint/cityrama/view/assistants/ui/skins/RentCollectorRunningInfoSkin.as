package net.bigpoint.cityrama.view.assistants.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorInfoComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class RentCollectorRunningInfoSkin extends SparkSkin implements IStateClient2
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var _770681112progressTimer:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:RentCollectorInfoComponent;
      
      public function RentCollectorRunningInfoSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr97);
            }
            §§goto(addr63);
         }
         this.width = 250;
         if(_loc2_)
         {
            this.minHeight = 90;
            if(!(_loc1_ && _loc1_))
            {
               this.mxmlContent = [this._RentCollectorRunningInfoSkin_Group1_c()];
               if(_loc1_)
               {
               }
               §§goto(addr80);
            }
            addr63:
            this.currentState = "normal";
            if(!(_loc1_ && _loc1_))
            {
               addr80:
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
            }
            §§goto(addr97);
         }
         addr97:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         addr40:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function _RentCollectorRunningInfoSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._RentCollectorRunningInfoSkin_Group2_c()];
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr71);
            }
         }
         addr71:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._RentCollectorRunningInfoSkin_RentCollectorBubbleComponent1_i(),this._RentCollectorRunningInfoSkin_HGroup1_c(),this._RentCollectorRunningInfoSkin_BriskImageDynaLib4_c(),this._RentCollectorRunningInfoSkin_HGroup2_c(),this._RentCollectorRunningInfoSkin_VGroup1_c()];
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc3_)
            {
            }
            addr47:
            _loc1_.right = 0;
            if(!_loc2_)
            {
               _loc1_.id = "bubble";
               if(_loc2_)
               {
               }
               addr79:
               this.bubble = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr89:
                  BindingManager.executeBindings(this,"bubble",this.bubble);
               }
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr89);
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr79);
         }
         _loc1_.bottom = 0;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr47);
         }
         §§goto(addr89);
      }
      
      private function _RentCollectorRunningInfoSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.left = 5;
               if(_loc2_)
               {
                  _loc1_.right = 15;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc2_)
                        {
                        }
                        addr71:
                        _loc1_.height = 30;
                        if(_loc2_)
                        {
                        }
                     }
                     _loc1_.top = 9;
                     if(_loc2_)
                     {
                        §§goto(addr71);
                     }
                     §§goto(addr112);
                  }
               }
               §§goto(addr99);
            }
            _loc1_.mxmlContent = [this._RentCollectorRunningInfoSkin_BriskImageDynaLib1_c(),this._RentCollectorRunningInfoSkin_BriskImageDynaLib2_c(),this._RentCollectorRunningInfoSkin_BriskImageDynaLib3_c()];
            if(!(_loc3_ && _loc3_))
            {
               addr99:
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr112);
         }
         _loc1_.document = this;
         addr112:
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 90;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            _loc1_.percentHeight = 100;
            §§goto(addr36);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
         if(!_loc3_)
         {
            addr36:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr66);
            }
            _loc1_.document = this;
            §§goto(addr66);
         }
         addr66:
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc2_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.left = -10;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = -4;
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.left = 5;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 11;
               if(!_loc2_)
               {
                  _loc1_.right = 10;
                  if(_loc3_)
                  {
                     _loc1_.height = 30;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr101);
               }
            }
            §§goto(addr84);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc3_)
            {
               addr84:
               _loc1_.mxmlContent = [this._RentCollectorRunningInfoSkin_LocaLabel1_i()];
               if(!(_loc2_ && _loc3_))
               {
                  addr96:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr101:
                        _loc1_.document = this;
                        §§goto(addr104);
                     }
                  }
               }
               §§goto(addr104);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr96);
      }
      
      private function _RentCollectorRunningInfoSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "eventName";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.maxWidth = 170;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr99);
            }
            _loc1_.maxDisplayedLines = 2;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "header";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  this.header = _loc1_;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"header",this.header);
         addr99:
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.left = 5;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.right = 15;
               if(_loc3_)
               {
               }
               _loc1_.mxmlContent = [this._RentCollectorRunningInfoSkin_LocaLabel2_i(),this._RentCollectorRunningInfoSkin_TimerBarComponent1_i(),this._RentCollectorRunningInfoSkin_Group3_c()];
               §§goto(addr66);
            }
            §§goto(addr56);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr56:
               _loc1_.paddingTop = 45;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr66);
            }
            addr66:
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr97);
            }
            _loc1_.document = this;
            §§goto(addr97);
         }
         addr97:
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 60;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.styleName = "residentialCycleText";
               if(_loc3_)
               {
                  _loc1_.id = "infoText";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr74:
            this.infoText = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         addr79:
         BindingManager.executeBindings(this,"infoText",this.infoText);
         return _loc1_;
      }
      
      private function _RentCollectorRunningInfoSkin_TimerBarComponent1_i() : TimerBarComponent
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
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.width = 170;
                  if(!_loc2_)
                  {
                     _loc1_.id = "progressTimer";
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr79:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr84:
                  this.progressTimer = _loc1_;
                  if(_loc3_)
                  {
                     addr89:
                     BindingManager.executeBindings(this,"progressTimer",this.progressTimer);
                  }
               }
               return _loc1_;
            }
            §§goto(addr89);
         }
         §§goto(addr84);
      }
      
      private function _RentCollectorRunningInfoSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 5;
            if(_loc3_)
            {
            }
            §§goto(addr37);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr37);
            }
         }
         addr37:
         _loc1_.document = this;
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1378241396bubble = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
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
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1221270899header = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177936123infoText;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._177936123infoText = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._770681112progressTimer;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._770681112progressTimer = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressTimer",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : RentCollectorInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:RentCollectorInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(this))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

