package net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Button;
   import spark.skins.SparkSkin;
   
   public class MinimizeButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _910381391_MinimizeButtonSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:Button;
      
      public function MinimizeButtonSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            this.mxmlContent = [this._MinimizeButtonSkin_BriskImageDynaLib1_i()];
            if(_loc1_)
            {
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"up",
               "overrides":[]
            }),new State({
               "name":"over",
               "overrides":[]
            }),new State({
               "name":"down",
               "overrides":[]
            }),new State({
               "name":"upAndSelected",
               "stateGroups":["selected"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_MinimizeButtonSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"twistie_down"
               })]
            }),new State({
               "name":"overAndSelected",
               "stateGroups":["selected"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_MinimizeButtonSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"twistie_down"
               })]
            }),new State({
               "name":"downAndSelected",
               "stateGroups":["selected"],
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_MinimizeButtonSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"twistie_down"
               })]
            }),new State({
               "name":"disabled",
               "overrides":[]
            }),new State({
               "name":"disabledAndSelected",
               "overrides":[]
            })];
            addr160:
            return;
            addr41:
         }
         this.currentState = "normal";
         if(_loc2_)
         {
            §§goto(addr41);
         }
         §§goto(addr160);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr42:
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
      
      private function _MinimizeButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "twistie_up";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "_MinimizeButtonSkin_BriskImageDynaLib1";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr90);
               }
               §§goto(addr84);
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr84);
            }
         }
         addr79:
         this._MinimizeButtonSkin_BriskImageDynaLib1 = _loc1_;
         if(_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"_MinimizeButtonSkin_BriskImageDynaLib1",this._MinimizeButtonSkin_BriskImageDynaLib1);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _MinimizeButtonSkin_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._910381391_MinimizeButtonSkin_BriskImageDynaLib1;
      }
      
      public function set _MinimizeButtonSkin_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._910381391_MinimizeButtonSkin_BriskImageDynaLib1;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._910381391_MinimizeButtonSkin_BriskImageDynaLib1 = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_MinimizeButtonSkin_BriskImageDynaLib1",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : Button
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:Button) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && _loc3_))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

