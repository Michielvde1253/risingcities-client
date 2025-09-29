package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.GridItemComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class GridItemEmptySkin extends SparkSkin implements IStateClient2
   {
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemEmptySkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
            }
            this.width = 120;
            if(_loc1_ || _loc2_)
            {
               this.height = 150;
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr122);
            }
            this.mxmlContent = [this._GridItemEmptySkin_HGroup1_c()];
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr122);
         }
         this.currentState = "up";
         if(_loc1_ || _loc1_)
         {
            states = [new State({
               "name":"up",
               "overrides":[]
            }),new State({
               "name":"normal",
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
         addr122:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc3_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function _GridItemEmptySkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.top = 6;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.mxmlContent = [this._GridItemEmptySkin_BriskImageDynaLib1_c()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _GridItemEmptySkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "emptySlot_bg";
               if(_loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : GridItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:GridItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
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
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr62:
      }
   }
}

