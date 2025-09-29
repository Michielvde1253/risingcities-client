package net.bigpoint.cityrama.view.bonusDay.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.bonusDay.components.BonusDayInfoComponent;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.SlimProgressBarTimer;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class BonusDayInfoSkin extends SparkSkin implements IStateClient2
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _311641483progressTimerSlim:SlimProgressBarTimer;
      
      private var _1643334319timerLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:BonusDayInfoComponent;
      
      public function BonusDayInfoSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 245;
                  if(!_loc1_)
                  {
                     this.minHeight = 90;
                     if(_loc2_)
                     {
                        this.mxmlContent = [this._BonusDayInfoSkin_Group1_c()];
                        if(_loc1_ && Boolean(this))
                        {
                        }
                        addr68:
                        this.addEventListener("creationComplete",this.___BonusDayInfoSkin_SparkSkin1_creationComplete);
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.currentState = "normal";
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr68);
                  }
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.header.text = LocaUtils.getString("rcl.misc.bonusDay","rcl.misc.bonusDay.header.capital");
            if(!_loc3_)
            {
               this.flavourLabel.text = LocaUtils.getString("rcl.misc.bonusDay","rcl.misc.bonusDay.flavour.normal");
               if(_loc3_)
               {
               }
            }
            this.timerLabel.text = LocaUtils.getString("rcl.misc.bonusDay","rcl.misc.bonusDay.timerLabel");
         }
      }
      
      private function _BonusDayInfoSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._BonusDayInfoSkin_RentCollectorBubbleComponent1_i(),this._BonusDayInfoSkin_Group2_c(),this._BonusDayInfoSkin_BriskImageDynaLib1_c(),this._BonusDayInfoSkin_VGroup1_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr72:
               _loc1_.document = this;
               §§goto(addr75);
            }
         }
         addr75:
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.bottom = 0;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(!_loc2_)
                  {
                     _loc1_.id = "bubble";
                     if(_loc3_)
                     {
                     }
                  }
                  addr69:
                  this.bubble = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr80:
                  return _loc1_;
               }
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"bubble",this.bubble);
         §§goto(addr69);
      }
      
      private function _BonusDayInfoSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 8;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.left = 8;
               if(_loc3_)
               {
                  _loc1_.right = 18;
                  if(_loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._BonusDayInfoSkin_BlueBarComponent1_c(),this._BonusDayInfoSkin_HGroup1_c()];
                  §§goto(addr62);
               }
               _loc1_.height = 30;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr62);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr93:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         if(_loc3_ || _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr47:
               _loc1_.document = this;
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr47);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            §§goto(addr41);
         }
         addr41:
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._BonusDayInfoSkin_LocaLabel1_i()];
               if(!(_loc3_ && Boolean(_loc1_)))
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
      
      private function _BonusDayInfoSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "eventName";
            if(_loc2_)
            {
            }
            addr68:
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr78:
               this.header = _loc1_;
               if(_loc2_)
               {
                  BindingManager.executeBindings(this,"header",this.header);
               }
            }
            §§goto(addr89);
         }
         _loc1_.maxWidth = 170;
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "header";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr78);
               }
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _BonusDayInfoSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_bonusDay";
               if(!_loc3_)
               {
                  _loc1_.left = -12;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.top = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.top = 50;
            if(_loc3_)
            {
               _loc1_.left = 23;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.right = 35;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr87:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr97:
               _loc1_.document = this;
            }
            _loc1_.bottom = 10;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._BonusDayInfoSkin_LocaLabel2_i(),this._BonusDayInfoSkin_Group3_c(),this._BonusDayInfoSkin_LocaLabel3_i(),this._BonusDayInfoSkin_HGroup2_c()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr87);
            }
            §§goto(addr97);
         }
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.styleName = "residentialCycleText";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.maxWidth = 180;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr89:
                  this.flavourLabel = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr99:
                     BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
                  }
               }
               addr84:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr89);
               }
            }
            _loc1_.id = "flavourLabel";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr84);
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr99);
         }
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 10;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "residentialCycleText";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.maxWidth = 180;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.text = "DEV: this is a timer";
                     if(!_loc2_)
                     {
                        _loc1_.id = "timerLabel";
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  addr84:
                  this.timerLabel = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"timerLabel",this.timerLabel);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 17;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr52);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               §§goto(addr52);
            }
         }
         _loc1_.document = this;
         addr52:
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._BonusDayInfoSkin_BriskImageDynaLib2_c(),this._BonusDayInfoSkin_SlimProgressBarTimer1_i(),this._BonusDayInfoSkin_Group4_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "layer_clock_mini_icon";
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            _loc1_.width = 18;
            if(_loc2_)
            {
               _loc1_.height = 17;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BonusDayInfoSkin_SlimProgressBarTimer1_i() : SlimProgressBarTimer
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarTimer = new SlimProgressBarTimer();
         if(_loc3_)
         {
            _loc1_.progressBarTint = 10739019;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.revertProgress = true;
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               addr47:
               _loc1_.id = "progressTimerSlim";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr64:
                        _loc1_.document = this;
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr79);
                     }
                  }
               }
               this.progressTimerSlim = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
            addr79:
            BindingManager.executeBindings(this,"progressTimerSlim",this.progressTimerSlim);
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _BonusDayInfoSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 18;
            if(_loc3_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.height = 17;
         if(_loc3_)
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
      
      public function ___BonusDayInfoSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1378241396bubble;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1378241396bubble = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._949820541flavourLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._949820541flavourLabel = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1221270899header = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressTimerSlim() : SlimProgressBarTimer
      {
         return this._311641483progressTimerSlim;
      }
      
      public function set progressTimerSlim(param1:SlimProgressBarTimer) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._311641483progressTimerSlim;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._311641483progressTimerSlim = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressTimerSlim",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerLabel() : LocaLabel
      {
         return this._1643334319timerLabel;
      }
      
      public function set timerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1643334319timerLabel;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1643334319timerLabel = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr69:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr69);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : BonusDayInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:BonusDayInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

