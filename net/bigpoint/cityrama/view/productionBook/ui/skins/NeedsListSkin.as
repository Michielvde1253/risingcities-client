package net.bigpoint.cityrama.view.productionBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import spark.components.DataGrid;
   import spark.components.DataGroup;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   public class NeedsListSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:DataGrid;
      
      public function NeedsListSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
               }
               addr58:
               this.currentState = "normal";
               if(_loc2_ || _loc2_)
               {
                  this.addEventListener("creationComplete",this.___NeedsListSkin_SparkSkin1_creationComplete);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr107);
               }
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[new SetProperty().initializeFromObject({
                  "name":"alpha",
                  "value":0.5
               })]
            })];
            §§goto(addr107);
         }
         this.mxmlContent = [this._NeedsListSkin_DataGroup1_i()];
         if(_loc2_ || _loc2_)
         {
            §§goto(addr58);
         }
         addr107:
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
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
      }
      
      private function _NeedsListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.height = 150;
            if(_loc2_)
            {
               _loc1_.focusEnabled = false;
               if(_loc3_ && _loc2_)
               {
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                  }
                  §§goto(addr95);
               }
            }
            _loc1_.layout = this._NeedsListSkin_HorizontalLayout1_c();
            if(_loc2_)
            {
               _loc1_.id = "dataGroup";
               if(_loc2_)
               {
                  §§goto(addr57);
               }
               §§goto(addr89);
            }
         }
         this.dataGroup = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _NeedsListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc3_)
         {
            _loc1_.useVirtualLayout = false;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.gap = 2;
               if(_loc3_)
               {
               }
            }
            _loc1_.columnWidth = 72;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         _loc1_.clipAndEnableScrolling = false;
         addr62:
         return _loc1_;
      }
      
      public function ___NeedsListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : DataGrid
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DataGrid) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr62:
      }
   }
}

