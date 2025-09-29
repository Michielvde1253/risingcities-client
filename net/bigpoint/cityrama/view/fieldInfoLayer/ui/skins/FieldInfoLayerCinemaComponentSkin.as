package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.ModifierValueComponent;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoLayerCinemaComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _235160899modifierValueComponent:ModifierValueComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerCinemaComponentSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.mxmlContent = [this._FieldInfoLayerCinemaComponentSkin_VGroup1_c(),this._FieldInfoLayerCinemaComponentSkin_VGroup2_c()];
                  if(_loc2_)
                  {
                     this.currentState = "normal";
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr84:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr55);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr55:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
               }
               addr65:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib3_c()];
         if(_loc3_)
         {
            §§goto(addr65);
         }
         addr75:
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.width = 227;
                  if(!_loc3_)
                  {
                     _loc1_.height = 12;
                     if(_loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 227;
                  if(_loc3_)
                  {
                  }
               }
               addr81:
               _loc1_.document = this;
               §§goto(addr84);
            }
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc3_ && _loc3_)
               {
               }
            }
            _loc1_.width = 227;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 27;
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr91);
               }
            }
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.top = 12;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 226;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.gap = 10;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc2_ || _loc3_)
                        {
                        }
                        addr107:
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
                  addr112:
                  _loc1_.document = this;
               }
            }
            _loc1_.bottom = 27;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._FieldInfoLayerCinemaComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerCinemaComponentSkin_VGroup3_c()];
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr107);
               }
               §§goto(addr112);
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(!_loc2_)
         {
            _loc1_.id = "headerComponent";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  addr54:
                  BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
               }
            }
            this.headerComponent = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr54);
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "top";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && _loc3_)
               {
               }
               addr46:
               _loc1_.gap = 2;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._FieldInfoLayerCinemaComponentSkin_LocaLabel1_i(),this._FieldInfoLayerCinemaComponentSkin_Group1_c(),this._FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib4_c(),this._FieldInfoLayerCinemaComponentSkin_ModifierValueComponent1_i()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  addr81:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         _loc1_.width = 226;
         if(!_loc3_)
         {
            §§goto(addr46);
         }
         §§goto(addr81);
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.styleName = "infoLabel";
            if(_loc2_)
            {
            }
            addr74:
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr79:
               this.infoLabel = _loc1_;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr89);
         }
         _loc1_.percentWidth = 80;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 8;
            if(_loc3_)
            {
               _loc1_.id = "infoLabel";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
                     §§goto(addr95);
                  }
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr79);
         }
         §§goto(addr74);
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.height = 3;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerCinemaComponentSkin_ModifierValueComponent1_i() : ModifierValueComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ModifierValueComponent = new ModifierValueComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "modifierValueComponent";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr79);
            }
            addr68:
            this.modifierValueComponent = _loc1_;
            if(_loc2_)
            {
               BindingManager.executeBindings(this,"modifierValueComponent",this.modifierValueComponent);
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr79:
               return _loc1_;
            }
         }
         §§goto(addr68);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : InfoLayerHeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:InfoLayerHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1449269008headerComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1449269008headerComponent = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1213523686infoLabel = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get modifierValueComponent() : ModifierValueComponent
      {
         return this._235160899modifierValueComponent;
      }
      
      public function set modifierValueComponent(param1:ModifierValueComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._235160899modifierValueComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._235160899modifierValueComponent = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modifierValueComponent",_loc2_,param1));
                  }
               }
            }
         }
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

