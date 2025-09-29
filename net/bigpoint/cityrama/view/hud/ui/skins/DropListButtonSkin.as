package net.bigpoint.cityrama.view.hud.ui.skins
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
   
   public class DropListButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _2135445627_DropListButtonSkin_BriskImageDynaLib4:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:Button;
      
      public function DropListButtonSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr135);
            }
            states = [new State({
               "name":"up",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_DropListButtonSkin_BriskImageDynaLib4",
                  "name":"rotation",
                  "value":180
               })]
            }),new State({
               "name":"over",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_DropListButtonSkin_BriskImageDynaLib4",
                  "name":"dynaBmpSourceName",
                  "value":"mainhud_bar_arrow_mouseover"
               }),new SetProperty().initializeFromObject({
                  "target":"_DropListButtonSkin_BriskImageDynaLib4",
                  "name":"rotation",
                  "value":180
               })]
            }),new State({
               "name":"down",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr67);
         }
         this.mxmlContent = [this._DropListButtonSkin_HGroup1_c(),this._DropListButtonSkin_BriskImageDynaLib3_c(),this._DropListButtonSkin_BriskImageDynaLib4_i()];
         if(_loc2_ || _loc2_)
         {
            this.currentState = "up";
            if(_loc2_)
            {
               addr67:
               §§goto(addr135);
            }
         }
         addr135:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr44);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr44:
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
      
      private function _DropListButtonSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.width = 25;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 25;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr63);
            }
            §§goto(addr72);
         }
         addr63:
         _loc1_.mxmlContent = [this._DropListButtonSkin_BriskImageDynaLib1_c(),this._DropListButtonSkin_BriskImageDynaLib2_c()];
         if(_loc2_)
         {
            addr72:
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
      
      private function _DropListButtonSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbar_middle";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _DropListButtonSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_right";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _DropListButtonSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_divider";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.verticalCenter = -1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr77);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr77);
            }
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _DropListButtonSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = -1;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = -1;
               if(!_loc3_)
               {
                  _loc1_.dynaLibName = "gui_main_hud";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               addr83:
               this._DropListButtonSkin_BriskImageDynaLib4 = _loc1_;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr93:
                  BindingManager.executeBindings(this,"_DropListButtonSkin_BriskImageDynaLib4",this._DropListButtonSkin_BriskImageDynaLib4);
               }
            }
            §§goto(addr99);
         }
         _loc1_.dynaBmpSourceName = "mainhud_bar_arrow_normal";
         if(!_loc3_)
         {
            _loc1_.rotation = 0;
            if(!_loc3_)
            {
               _loc1_.id = "_DropListButtonSkin_BriskImageDynaLib4";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
                  §§goto(addr83);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr83);
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      [Bindable(event="propertyChange")]
      public function get _DropListButtonSkin_BriskImageDynaLib4() : BriskImageDynaLib
      {
         return this._2135445627_DropListButtonSkin_BriskImageDynaLib4;
      }
      
      public function set _DropListButtonSkin_BriskImageDynaLib4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2135445627_DropListButtonSkin_BriskImageDynaLib4;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2135445627_DropListButtonSkin_BriskImageDynaLib4 = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_DropListButtonSkin_BriskImageDynaLib4",_loc2_,param1));
         addr72:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr63:
      }
   }
}

