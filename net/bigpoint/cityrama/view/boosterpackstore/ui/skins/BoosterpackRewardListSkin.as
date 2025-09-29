package net.bigpoint.cityrama.view.boosterpackstore.ui.skins
{
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   public class BoosterpackRewardListSkin extends SparkSkin implements IStateClient2
   {
      public static const LOCKED:String = "Locked";
      
      public static const UNLOCKED:String = "UnLocked";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         LOCKED = "Locked";
         if(!_loc1_)
         {
            UNLOCKED = "UnLocked";
         }
      }
      
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _scrollPosDirty:Boolean;
      
      private var _213507019hostComponent:List;
      
      public function BoosterpackRewardListSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
                  this.mxmlContent = [this._BoosterpackRewardListSkin_HGroup1_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               this.currentState = "normal";
               if(_loc2_)
               {
               }
               §§goto(addr98);
            }
            §§goto(addr81);
         }
         this.addEventListener("creationComplete",this.___BoosterpackRewardListSkin_SparkSkin1_creationComplete);
         if(!_loc2_)
         {
            addr81:
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            §§goto(addr98);
         }
         addr98:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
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
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            super.updateDisplayList(param1,param2);
            if(!(_loc3_ && Boolean(param2)))
            {
               if(this._scrollPosDirty)
               {
                  if(_loc4_ || Boolean(param2))
                  {
                     this._scrollPosDirty = false;
                     if(_loc3_)
                     {
                     }
                  }
                  dispatchEvent(new Event(UNLOCKED,true));
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            this.dataGroup.mouseChildren = true;
         }
      }
      
      private function checkScroll() : void
      {
      }
      
      private function onCreationComplete(param1:FlexEvent) : void
      {
      }
      
      private function _BoosterpackRewardListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr93);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._BoosterpackRewardListSkin_DataGroup1_i()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr93:
         return _loc1_;
      }
      
      private function _BoosterpackRewardListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr102:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            §§goto(addr108);
         }
         _loc1_.layout = this._BoosterpackRewardListSkin_HorizontalLayout1_c();
         if(!_loc2_)
         {
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(_loc3_)
            {
               _loc1_.id = "dataGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr108);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr102);
         }
         this.dataGroup = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr102);
         }
         addr108:
         return _loc1_;
      }
      
      private function _BoosterpackRewardListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 10;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            §§goto(addr53);
         }
         addr53:
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc3_)
         {
            _loc1_.clipAndEnableScrolling = true;
         }
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.checkScroll();
         }
      }
      
      public function ___BoosterpackRewardListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.onCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
                  addr43:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr43);
            }
         }
         addr51:
      }
   }
}

