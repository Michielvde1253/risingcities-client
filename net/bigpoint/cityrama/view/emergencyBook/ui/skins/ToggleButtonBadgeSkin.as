package net.bigpoint.cityrama.view.emergencyBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.HGroup;
   import spark.components.ToggleButton;
   import spark.skins.SparkSkin;
   
   public class ToggleButtonBadgeSkin extends SparkSkin implements IStateClient2
   {
      private var _1163583107_ToggleButtonBadgeSkin_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ToggleButton;
      
      public function ToggleButtonBadgeSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr43);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr43);
         }
         addr43:
         this.mxmlContent = [this._ToggleButtonBadgeSkin_HGroup1_c()];
         if(_loc1_)
         {
            this.currentState = "up";
            if(_loc2_)
            {
            }
            §§goto(addr202);
         }
         states = [new State({
            "name":"up",
            "stateGroups":["normalStates"],
            "overrides":[]
         }),new State({
            "name":"over",
            "stateGroups":["normalStates"],
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ToggleButtonBadgeSkin_BriskImageDynaLib2",
               "name":"dynaBmpSourceName",
               "value":"ui_main_scrollarrow_down_activ"
            })]
         }),new State({
            "name":"down",
            "stateGroups":["normalStates"],
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ToggleButtonBadgeSkin_BriskImageDynaLib2",
               "name":"dynaBmpSourceName",
               "value":"ui_main_scrollarrow_down"
            })]
         }),new State({
            "name":"disabled",
            "stateGroups":["normalStates"],
            "overrides":[]
         }),new State({
            "name":"upAndSelected",
            "stateGroups":["selectedStates"],
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ToggleButtonBadgeSkin_BriskImageDynaLib2",
               "name":"dynaBmpSourceName",
               "value":"ui_main_scrollarrow_up"
            })]
         }),new State({
            "name":"overAndSelected",
            "stateGroups":["selectedStates"],
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ToggleButtonBadgeSkin_BriskImageDynaLib2",
               "name":"dynaBmpSourceName",
               "value":"ui_main_scrollarrow_up_activ"
            })]
         }),new State({
            "name":"downAndSelected",
            "stateGroups":["selectedStates"],
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ToggleButtonBadgeSkin_BriskImageDynaLib2",
               "name":"dynaBmpSourceName",
               "value":"ui_main_scrollarrow_up"
            })]
         }),new State({
            "name":"disabledAndSelected",
            "stateGroups":["selectedStates"],
            "overrides":[]
         })];
         addr202:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr37);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               addr37:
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
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function _ToggleButtonBadgeSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            _loc1_.verticalAlign = "middle";
            §§goto(addr44);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr44:
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc3_))
               {
                  addr71:
                  _loc1_.paddingLeft = 10;
                  if(!_loc3_)
                  {
                     _loc1_.paddingRight = 5;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr107);
                  }
                  §§goto(addr97);
               }
            }
            _loc1_.mxmlContent = [this._ToggleButtonBadgeSkin_BriskImageDynaLib1_c(),this._ToggleButtonBadgeSkin_BriskImageDynaLib2_i()];
            if(_loc2_)
            {
               addr97:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr107);
                  }
               }
               §§goto(addr107);
            }
            addr107:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _ToggleButtonBadgeSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.dynaBmpSourceName = "list_header_badge";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _ToggleButtonBadgeSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.dynaBmpSourceName = "ui_main_scrollarrow_down";
         if(!_loc2_)
         {
            _loc1_.id = "_ToggleButtonBadgeSkin_BriskImageDynaLib2";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
         }
         addr79:
         this._ToggleButtonBadgeSkin_BriskImageDynaLib2 = _loc1_;
         if(_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"_ToggleButtonBadgeSkin_BriskImageDynaLib2",this._ToggleButtonBadgeSkin_BriskImageDynaLib2);
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _ToggleButtonBadgeSkin_BriskImageDynaLib2() : BriskImageDynaLib
      {
         return this._1163583107_ToggleButtonBadgeSkin_BriskImageDynaLib2;
      }
      
      public function set _ToggleButtonBadgeSkin_BriskImageDynaLib2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1163583107_ToggleButtonBadgeSkin_BriskImageDynaLib2;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1163583107_ToggleButtonBadgeSkin_BriskImageDynaLib2 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ToggleButtonBadgeSkin_BriskImageDynaLib2",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ToggleButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._213507019hostComponent = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
   }
}

