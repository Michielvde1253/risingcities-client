package net.bigpoint.cityrama.view.optionsmenu.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.CheckBox;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class OptionsCheckBoxSkin extends SparkSkin implements IStateClient2
   {
      private var _371881729_OptionsCheckBoxSkin_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _371881728_OptionsCheckBoxSkin_BriskImageDynaLib3:BriskImageDynaLib;
      
      private var _371881726_OptionsCheckBoxSkin_BriskImageDynaLib5:BriskImageDynaLib;
      
      private var _371881725_OptionsCheckBoxSkin_BriskImageDynaLib6:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:CheckBox;
      
      public function OptionsCheckBoxSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr273);
         }
         mx_internal::_document = this;
         if(_loc2_ || _loc1_)
         {
            this.mxmlContent = [this._OptionsCheckBoxSkin_HGroup1_c()];
            if(!_loc1_)
            {
               this.currentState = "up";
               if(_loc1_ && _loc2_)
               {
               }
            }
            states = [new State({
               "name":"up",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib2",
                  "name":"dynaBmpSourceName",
                  "value":"options_bg_off"
               }),new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib3",
                  "name":"dynaBmpSourceName",
                  "value":"checkmark_gray"
               })]
            }),new State({
               "name":"over",
               "stateGroups":["overStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib2",
                  "name":"dynaBmpSourceName",
                  "value":"options_bg_off"
               }),new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib3",
                  "name":"dynaBmpSourceName",
                  "value":"checkmark_gray"
               })]
            }),new State({
               "name":"down",
               "stateGroups":["downStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib2",
                  "name":"dynaBmpSourceName",
                  "value":"options_bg_off"
               }),new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib3",
                  "name":"dynaBmpSourceName",
                  "value":"checkmark_gray"
               })]
            }),new State({
               "name":"disabled",
               "stateGroups":["disabledStates"],
               "overrides":[]
            }),new State({
               "name":"upAndSelected",
               "stateGroups":["selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib5",
                  "name":"dynaBmpSourceName",
                  "value":"options_bg_off"
               }),new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib6",
                  "name":"dynaBmpSourceName",
                  "value":"checkmark_gray"
               })]
            }),new State({
               "name":"overAndSelected",
               "stateGroups":["overStates","selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib5",
                  "name":"dynaBmpSourceName",
                  "value":"options_bg_off"
               }),new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib6",
                  "name":"dynaBmpSourceName",
                  "value":"checkmark_gray"
               })]
            }),new State({
               "name":"downAndSelected",
               "stateGroups":["downStates","selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib5",
                  "name":"dynaBmpSourceName",
                  "value":"options_bg_off"
               }),new SetProperty().initializeFromObject({
                  "target":"_OptionsCheckBoxSkin_BriskImageDynaLib6",
                  "name":"dynaBmpSourceName",
                  "value":"checkmark_gray"
               })]
            }),new State({
               "name":"disabledAndSelected",
               "stateGroups":["disabledStates","selectedStates"],
               "overrides":[]
            })];
         }
         addr273:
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
            }
            §§goto(addr44);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function _OptionsCheckBoxSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalAlign = "left";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.gap = 6;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr74);
            }
            §§goto(addr63);
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            addr63:
            _loc1_.mxmlContent = [this._OptionsCheckBoxSkin_Group1_c(),this._OptionsCheckBoxSkin_Group2_c(),this._OptionsCheckBoxSkin_LocaLabel1_i()];
            if(!_loc3_)
            {
               addr74:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr79);
                  }
               }
            }
            §§goto(addr79);
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _OptionsCheckBoxSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._OptionsCheckBoxSkin_BriskImageDynaLib1_c(),this._OptionsCheckBoxSkin_BriskImageDynaLib2_i(),this._OptionsCheckBoxSkin_BriskImageDynaLib3_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _OptionsCheckBoxSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
               }
               addr54:
               _loc1_.dynaBmpSourceName = "options_frame";
               if(!_loc2_)
               {
                  addr59:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr54);
         }
         §§goto(addr59);
      }
      
      private function _OptionsCheckBoxSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr51);
         }
         _loc1_.verticalCenter = 0;
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               addr51:
               _loc1_.dynaBmpSourceName = "options_bg_on";
               if(_loc2_)
               {
                  _loc1_.id = "_OptionsCheckBoxSkin_BriskImageDynaLib2";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        addr93:
                        BindingManager.executeBindings(this,"_OptionsCheckBoxSkin_BriskImageDynaLib2",this._OptionsCheckBoxSkin_BriskImageDynaLib2);
                     }
                  }
                  this._OptionsCheckBoxSkin_BriskImageDynaLib2 = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr93);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr93);
      }
      
      private function _OptionsCheckBoxSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(_loc3_)
               {
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "_OptionsCheckBoxSkin_BriskImageDynaLib3";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr98:
                     this._OptionsCheckBoxSkin_BriskImageDynaLib3 = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr108:
                  BindingManager.executeBindings(this,"_OptionsCheckBoxSkin_BriskImageDynaLib3",this._OptionsCheckBoxSkin_BriskImageDynaLib3);
               }
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr98);
         }
         §§goto(addr108);
      }
      
      private function _OptionsCheckBoxSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._OptionsCheckBoxSkin_BriskImageDynaLib4_c(),this._OptionsCheckBoxSkin_BriskImageDynaLib5_i(),this._OptionsCheckBoxSkin_BriskImageDynaLib6_i()];
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _OptionsCheckBoxSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
            }
            §§goto(addr76);
         }
         _loc1_.dynaBmpSourceName = "options_frame";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _OptionsCheckBoxSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_optionsPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr74:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"_OptionsCheckBoxSkin_BriskImageDynaLib5",this._OptionsCheckBoxSkin_BriskImageDynaLib5);
                     §§goto(addr95);
                  }
               }
               _loc1_.dynaBmpSourceName = "options_bg_on";
               if(_loc3_)
               {
                  _loc1_.id = "_OptionsCheckBoxSkin_BriskImageDynaLib5";
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr74);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr95:
            return _loc1_;
         }
         this._OptionsCheckBoxSkin_BriskImageDynaLib5 = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr89);
      }
      
      private function _OptionsCheckBoxSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr79);
                  }
               }
               addr74:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
            }
            BindingManager.executeBindings(this,"_OptionsCheckBoxSkin_BriskImageDynaLib6",this._OptionsCheckBoxSkin_BriskImageDynaLib6);
            §§goto(addr79);
         }
         _loc1_.id = "_OptionsCheckBoxSkin_BriskImageDynaLib6";
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
         }
         addr79:
         this._OptionsCheckBoxSkin_BriskImageDynaLib6 = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _OptionsCheckBoxSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "checkBoxLabel";
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "labelDisplay";
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr83:
            this.labelDisplay = _loc1_;
            if(!_loc3_)
            {
               addr88:
               BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      [Bindable(event="propertyChange")]
      public function get _OptionsCheckBoxSkin_BriskImageDynaLib2() : BriskImageDynaLib
      {
         return this._371881729_OptionsCheckBoxSkin_BriskImageDynaLib2;
      }
      
      public function set _OptionsCheckBoxSkin_BriskImageDynaLib2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._371881729_OptionsCheckBoxSkin_BriskImageDynaLib2;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_OptionsCheckBoxSkin_BriskImageDynaLib2",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._371881729_OptionsCheckBoxSkin_BriskImageDynaLib2 = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _OptionsCheckBoxSkin_BriskImageDynaLib3() : BriskImageDynaLib
      {
         return this._371881728_OptionsCheckBoxSkin_BriskImageDynaLib3;
      }
      
      public function set _OptionsCheckBoxSkin_BriskImageDynaLib3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._371881728_OptionsCheckBoxSkin_BriskImageDynaLib3;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._371881728_OptionsCheckBoxSkin_BriskImageDynaLib3 = param1;
                  if(_loc3_ || Boolean(param1))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_OptionsCheckBoxSkin_BriskImageDynaLib3",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get _OptionsCheckBoxSkin_BriskImageDynaLib5() : BriskImageDynaLib
      {
         return this._371881726_OptionsCheckBoxSkin_BriskImageDynaLib5;
      }
      
      public function set _OptionsCheckBoxSkin_BriskImageDynaLib5(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._371881726_OptionsCheckBoxSkin_BriskImageDynaLib5;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._371881726_OptionsCheckBoxSkin_BriskImageDynaLib5 = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_OptionsCheckBoxSkin_BriskImageDynaLib5",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _OptionsCheckBoxSkin_BriskImageDynaLib6() : BriskImageDynaLib
      {
         return this._371881725_OptionsCheckBoxSkin_BriskImageDynaLib6;
      }
      
      public function set _OptionsCheckBoxSkin_BriskImageDynaLib6(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._371881725_OptionsCheckBoxSkin_BriskImageDynaLib6;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._371881725_OptionsCheckBoxSkin_BriskImageDynaLib6 = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_OptionsCheckBoxSkin_BriskImageDynaLib6",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : CheckBox
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:CheckBox) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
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
   }
}

