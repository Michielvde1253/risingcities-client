package net.bigpoint.cityrama.view.newsscreen.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.supportClasses.ItemRenderer;
   
   public class BubblePagingItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _711999985indicator:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function BubblePagingItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
            }
            states = [new State({
               "name":"normal",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"indicator",
                  "name":"dynaBmpSourceName",
                  "value":"paging_dot_grey"
               })]
            }),new State({
               "name":"selected",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"indicator",
                  "name":"dynaBmpSourceName",
                  "value":"paging_dot_white"
               })]
            })];
            addr137:
            return;
            addr93:
         }
         this.width = 14;
         if(_loc2_)
         {
            this.height = 14;
            if(_loc2_)
            {
               this.autoDrawBackground = false;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            this.focusEnabled = false;
            if(_loc2_)
            {
               this.mxmlContent = [this._BubblePagingItemRenderer_BriskImageDynaLib1_i()];
               if(_loc2_ || _loc1_)
               {
                  this.currentState = "normal";
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr93);
         }
         §§goto(addr137);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(this))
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
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function _BubblePagingItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_newsScreenPopup";
            if(_loc2_)
            {
               _loc1_.id = "indicator";
               if(_loc3_)
               {
               }
            }
            §§goto(addr53);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr53:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr58:
                  this.indicator = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"indicator",this.indicator);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr58);
      }
      
      [Bindable(event="propertyChange")]
      public function get indicator() : BriskImageDynaLib
      {
         return this._711999985indicator;
      }
      
      public function set indicator(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._711999985indicator;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._711999985indicator = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"indicator",_loc2_,param1));
               }
            }
         }
         addr68:
      }
   }
}

