package net.bigpoint.cityrama.view.emergencyBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Button;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class EmergencySuccessBarButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _1365827148_EmergencySuccessBarButtonSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:Button;
      
      public function EmergencySuccessBarButtonSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               states = [new State({
                  "name":"up",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_EmergencySuccessBarButtonSkin_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":"max_mouseover"
                  })]
               }),new State({
                  "name":"down",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
               addr116:
               return;
               addr68:
            }
            addr58:
            this.currentState = "up";
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr68);
            }
            §§goto(addr116);
         }
         this.mxmlContent = [this._EmergencySuccessBarButtonSkin_HGroup1_c()];
         if(_loc2_ || _loc1_)
         {
            §§goto(addr58);
         }
         §§goto(addr116);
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
            §§goto(addr46);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(this))
            {
               return;
            }
         }
         addr46:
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
      
      private function _EmergencySuccessBarButtonSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.width = 45;
            if(!_loc3_)
            {
               _loc1_.height = 45;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                     }
                     addr60:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
                  _loc1_.mxmlContent = [this._EmergencySuccessBarButtonSkin_BriskImageDynaLib1_i()];
                  if(_loc2_)
                  {
                     §§goto(addr60);
                  }
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaLibName = "gui_popups_emergencyBook";
                  if(_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "max_normal";
                     if(!_loc3_)
                     {
                        _loc1_.id = "_EmergencySuccessBarButtonSkin_BriskImageDynaLib1";
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     addr73:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     BindingManager.executeBindings(this,"_EmergencySuccessBarButtonSkin_BriskImageDynaLib1",this._EmergencySuccessBarButtonSkin_BriskImageDynaLib1);
                  }
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr73);
               }
               §§goto(addr89);
            }
         }
         this._EmergencySuccessBarButtonSkin_BriskImageDynaLib1 = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         addr89:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _EmergencySuccessBarButtonSkin_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._1365827148_EmergencySuccessBarButtonSkin_BriskImageDynaLib1;
      }
      
      public function set _EmergencySuccessBarButtonSkin_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1365827148_EmergencySuccessBarButtonSkin_BriskImageDynaLib1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1365827148_EmergencySuccessBarButtonSkin_BriskImageDynaLib1 = param1;
                  if(_loc4_)
                  {
                  }
                  addr43:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_EmergencySuccessBarButtonSkin_BriskImageDynaLib1",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr43);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : Button
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

