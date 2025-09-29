package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   
   public class ImprovementIcon extends Group implements IStateClient2
   {
      private var _1034821651_ImprovementIcon_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function ImprovementIcon()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            §§goto(addr41);
         }
         this.mxmlContent = [this._ImprovementIcon_BriskImageDynaLib1_i()];
         if(_loc2_)
         {
            addr41:
            this.currentState = "empty";
            if(!_loc1_)
            {
               states = [new State({
                  "name":"empty",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_empty"
                  })]
               }),new State({
                  "name":"locked",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_locked"
                  })]
               }),new State({
                  "name":"common",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_green"
                  })]
               }),new State({
                  "name":"commonExpired",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_green_expired"
                  })]
               }),new State({
                  "name":"rare",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_blue"
                  })]
               }),new State({
                  "name":"rareExpired",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_blue_expired"
                  })]
               }),new State({
                  "name":"epic",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_purple"
                  })]
               }),new State({
                  "name":"epicExpired",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_purple_expired"
                  })]
               }),new State({
                  "name":"legendary",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_ImprovementIcon_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"infolayer_hipstate_orange"
                  })]
               })];
               addr46:
            }
            return;
         }
         §§goto(addr46);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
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
      
      private function _ImprovementIcon_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 24;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr81);
            }
            §§goto(addr61);
         }
         _loc1_.height = 24;
         if(!(_loc3_ && _loc2_))
         {
            addr61:
            _loc1_.id = "_ImprovementIcon_BriskImageDynaLib1";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr108);
               }
               §§goto(addr98);
            }
            §§goto(addr81);
         }
         addr81:
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            addr98:
            this._ImprovementIcon_BriskImageDynaLib1 = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               addr108:
               BindingManager.executeBindings(this,"_ImprovementIcon_BriskImageDynaLib1",this._ImprovementIcon_BriskImageDynaLib1);
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementIcon_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._1034821651_ImprovementIcon_BriskImageDynaLib1;
      }
      
      public function set _ImprovementIcon_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1034821651_ImprovementIcon_BriskImageDynaLib1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1034821651_ImprovementIcon_BriskImageDynaLib1 = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementIcon_BriskImageDynaLib1",_loc2_,param1));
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
   }
}

