package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.VScrollThumbButton;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class VScrollSlimThumbButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _282843249bottomImageContainer:BriskImageDynaLib;
      
      private var _1174468891centerImageContainer:BriskImageDynaLib;
      
      private var _863972891topImageContainer:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:VScrollThumbButton;
      
      public function VScrollSlimThumbButtonSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.mxmlContent = [this._VScrollSlimThumbButtonSkin_VGroup1_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr96);
            }
         }
         this.currentState = "up";
         if(!_loc1_)
         {
            states = [new State({
               "name":"up",
               "overrides":[]
            }),new State({
               "name":"over",
               "overrides":[]
            }),new State({
               "name":"down",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
         }
         addr96:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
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
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr44:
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
      
      private function _VScrollSlimThumbButtonSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.gap = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 2;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr87);
            }
            addr84:
            _loc1_.document = this;
            §§goto(addr87);
         }
         _loc1_.bottom = 2;
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._VScrollSlimThumbButtonSkin_BriskImageDynaLib1_i(),this._VScrollSlimThumbButtonSkin_BriskImageDynaLib2_i(),this._VScrollSlimThumbButtonSkin_BriskImageDynaLib3_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            addr87:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _VScrollSlimThumbButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "vScrollBar_top";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.width = 4;
                  if(!_loc2_)
                  {
                     _loc1_.id = "topImageContainer";
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr87);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr87);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr87:
            this.topImageContainer = _loc1_;
            if(!_loc2_)
            {
               addr92:
               BindingManager.executeBindings(this,"topImageContainer",this.topImageContainer);
            }
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      private function _VScrollSlimThumbButtonSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "vScrollBar_middle";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr98);
            }
            _loc1_.width = 4;
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "centerImageContainer";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr98);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr98);
         }
         this.centerImageContainer = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr98);
         }
         addr98:
         BindingManager.executeBindings(this,"centerImageContainer",this.centerImageContainer);
         return _loc1_;
      }
      
      private function _VScrollSlimThumbButtonSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "vScrollBar_bottom";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.width = 4;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "bottomImageContainer";
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr93);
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
                     addr87:
                     BindingManager.executeBindings(this,"bottomImageContainer",this.bottomImageContainer);
                  }
                  §§goto(addr93);
               }
            }
         }
         this.bottomImageContainer = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr87);
         }
         addr93:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomImageContainer() : BriskImageDynaLib
      {
         return this._282843249bottomImageContainer;
      }
      
      public function set bottomImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._282843249bottomImageContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._282843249bottomImageContainer = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomImageContainer",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get centerImageContainer() : BriskImageDynaLib
      {
         return this._1174468891centerImageContainer;
      }
      
      public function set centerImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1174468891centerImageContainer;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1174468891centerImageContainer = param1;
                  if(_loc3_ || _loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerImageContainer",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get topImageContainer() : BriskImageDynaLib
      {
         return this._863972891topImageContainer;
      }
      
      public function set topImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._863972891topImageContainer;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._863972891topImageContainer = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topImageContainer",_loc2_,param1));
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
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : VScrollThumbButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:VScrollThumbButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._213507019hostComponent = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr53);
         }
         addr72:
      }
   }
}

