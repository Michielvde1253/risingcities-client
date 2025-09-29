package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoComponentSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr62);
            }
            §§goto(addr57);
         }
         this.mxmlContent = [this._FieldInfoComponentSkin_VGroup1_c(),this._FieldInfoComponentSkin_VGroup2_c()];
         if(!_loc1_)
         {
            addr57:
            this.currentState = "normal";
            if(_loc1_)
            {
            }
            §§goto(addr62);
         }
         addr62:
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(this))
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
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function _FieldInfoComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FieldInfoComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoComponentSkin_BriskImageDynaLib3_c()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr75);
                  }
               }
            }
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc2_)
               {
               }
               addr54:
               _loc1_.height = 12;
               if(_loc3_)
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
            §§goto(addr67);
         }
         _loc1_.width = 227;
         if(!_loc2_)
         {
            §§goto(addr54);
         }
         addr67:
         return _loc1_;
      }
      
      private function _FieldInfoComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr95);
         }
         _loc1_.width = 227;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr92);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr92:
               _loc1_.document = this;
               §§goto(addr95);
            }
         }
         addr95:
         return _loc1_;
      }
      
      private function _FieldInfoComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr64:
               _loc1_.height = 27;
               if(_loc3_)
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
            §§goto(addr77);
         }
         _loc1_.width = 227;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr64);
         }
         addr77:
         return _loc1_;
      }
      
      private function _FieldInfoComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.top = 12;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 226;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            addr106:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr119);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "top";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr119);
            }
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.bottom = 27;
               if(_loc2_)
               {
               }
            }
            addr119:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._FieldInfoComponentSkin_InfoLayerHeaderComponent1_i()];
         if(_loc2_)
         {
         }
         §§goto(addr106);
      }
      
      private function _FieldInfoComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "headerComponent";
            if(_loc2_)
            {
            }
            §§goto(addr54);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr54:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr59:
                  this.headerComponent = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr75);
               }
               BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
               §§goto(addr75);
            }
            addr75:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : InfoLayerHeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:InfoLayerHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1449269008headerComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1449269008headerComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FieldInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FieldInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

