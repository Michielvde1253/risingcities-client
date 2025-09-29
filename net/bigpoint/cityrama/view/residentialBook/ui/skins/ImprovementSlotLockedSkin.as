package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class ImprovementSlotLockedSkin extends SparkSkin implements IStateClient2
   {
      private var _591130263slotTextLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ImprovementSlotComponent;
      
      public function ImprovementSlotLockedSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.mxmlContent = [this._ImprovementSlotLockedSkin_Group1_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr116);
         }
         this.currentState = "normal";
         if(!(_loc2_ && _loc2_))
         {
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            }),new State({
               "name":"highlight",
               "overrides":[]
            }),new State({
               "name":"highlightOver",
               "overrides":[]
            }),new State({
               "name":"down",
               "overrides":[]
            }),new State({
               "name":"over",
               "overrides":[]
            }),new State({
               "name":"up",
               "overrides":[]
            })];
         }
         addr116:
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
            }
            §§goto(addr38);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr38:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function _ImprovementSlotLockedSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 138;
            if(_loc2_)
            {
               _loc1_.height = 138;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovementSlotLockedSkin_BriskImageDynaLib1_c(),this._ImprovementSlotLockedSkin_BriskImageDynaLib2_c(),this._ImprovementSlotLockedSkin_HGroup1_c()];
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr69);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovementSlotLockedSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "slot_locked";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotLockedSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_slot_locked";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr77);
            }
            _loc1_.bottom = 45;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = 43;
               if(_loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _ImprovementSlotLockedSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.height = 45;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr63:
               _loc1_.mxmlContent = [this._ImprovementSlotLockedSkin_LocaLabel1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr70);
         }
         _loc1_.bottom = 0;
         if(!_loc3_)
         {
            §§goto(addr63);
         }
         addr70:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               addr80:
               _loc1_.document = this;
               §§goto(addr83);
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _ImprovementSlotLockedSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 90;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.styleName = "featureBubbleHead";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "slotTextLabel";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               this.slotTextLabel = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"slotTextLabel",this.slotTextLabel);
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get slotTextLabel() : LocaLabel
      {
         return this._591130263slotTextLabel;
      }
      
      public function set slotTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._591130263slotTextLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._591130263slotTextLabel = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slotTextLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ImprovementSlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr68:
      }
   }
}

