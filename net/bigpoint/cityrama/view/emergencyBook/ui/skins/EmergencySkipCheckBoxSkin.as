package net.bigpoint.cityrama.view.emergencyBook.ui.skins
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
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class EmergencySkipCheckBoxSkin extends SparkSkin implements IStateClient2
   {
      private var _181046420_EmergencySkipCheckBoxSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:CheckBox;
      
      public function EmergencySkipCheckBoxSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.mxmlContent = [this._EmergencySkipCheckBoxSkin_HGroup1_c()];
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr183);
            }
            states = [new State({
               "name":"up",
               "overrides":[]
            }),new State({
               "name":"over",
               "stateGroups":["overStates"],
               "overrides":[]
            }),new State({
               "name":"down",
               "stateGroups":["downStates"],
               "overrides":[]
            }),new State({
               "name":"disabled",
               "stateGroups":["disabledStates"],
               "overrides":[]
            }),new State({
               "name":"upAndSelected",
               "stateGroups":["selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_EmergencySkipCheckBoxSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"icon_nolayer_active"
               })]
            }),new State({
               "name":"overAndSelected",
               "stateGroups":["overStates","selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_EmergencySkipCheckBoxSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"icon_nolayer_active"
               })]
            }),new State({
               "name":"downAndSelected",
               "stateGroups":["downStates","selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_EmergencySkipCheckBoxSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"icon_nolayer_active"
               })]
            }),new State({
               "name":"disabledAndSelected",
               "stateGroups":["disabledStates","selectedStates"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_EmergencySkipCheckBoxSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"icon_nolayer_active"
               })]
            })];
            §§goto(addr46);
         }
         this.currentState = "up";
         if(!_loc1_)
         {
            addr46:
            §§goto(addr183);
         }
         addr183:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr43);
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function _EmergencySkipCheckBoxSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "right";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.gap = 4;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr96);
            }
            addr93:
            _loc1_.document = this;
            §§goto(addr96);
         }
         _loc1_.mxmlContent = [this._EmergencySkipCheckBoxSkin_LocaLabel1_i(),this._EmergencySkipCheckBoxSkin_BriskImageDynaLib1_i()];
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr96:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      private function _EmergencySkipCheckBoxSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.styleName = "emergencyCheckBoxLabel";
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "labelDisplay";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr83);
            }
            §§goto(addr56);
         }
         addr56:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
         }
         this.labelDisplay = _loc1_;
         if(_loc2_ || _loc3_)
         {
            addr83:
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
         }
         addr89:
         return _loc1_;
      }
      
      private function _EmergencySkipCheckBoxSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr39);
         }
         _loc1_.verticalCenter = 0;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr39:
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_nolayer";
               if(!_loc3_)
               {
                  addr56:
                  _loc1_.id = "_EmergencySkipCheckBoxSkin_BriskImageDynaLib1";
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     addr93:
                     this._EmergencySkipCheckBoxSkin_BriskImageDynaLib1 = _loc1_;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        BindingManager.executeBindings(this,"_EmergencySkipCheckBoxSkin_BriskImageDynaLib1",this._EmergencySkipCheckBoxSkin_BriskImageDynaLib1);
                     }
                  }
               }
               §§goto(addr109);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr93);
            }
            addr109:
            return _loc1_;
         }
         §§goto(addr56);
      }
      
      [Bindable(event="propertyChange")]
      public function get _EmergencySkipCheckBoxSkin_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._181046420_EmergencySkipCheckBoxSkin_BriskImageDynaLib1;
      }
      
      public function set _EmergencySkipCheckBoxSkin_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._181046420_EmergencySkipCheckBoxSkin_BriskImageDynaLib1;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._181046420_EmergencySkipCheckBoxSkin_BriskImageDynaLib1 = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_EmergencySkipCheckBoxSkin_BriskImageDynaLib1",_loc2_,param1));
                        }
                     }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : CheckBox
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:CheckBox) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

