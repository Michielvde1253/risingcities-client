package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   public class NeedsListSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function NeedsListSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc1_))
               {
                  this.percentWidth = 100;
                  if(_loc1_ || _loc2_)
                  {
                     this.blendMode = "normal";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr72:
               this.currentState = "normal";
               if(_loc1_)
               {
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
                  addr77:
               }
            }
            this.mxmlContent = [this._NeedsListSkin_DataGroup1_i()];
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr72);
            }
            §§goto(addr77);
         }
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
            }
            §§goto(addr28);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr28);
         }
         addr28:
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
      
      private function _NeedsListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.focusEnabled = false;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.layout = this._NeedsListSkin_HorizontalLayout1_c();
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  _loc1_.id = "dataGroup";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr77);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               addr77:
               _loc1_.document = this;
               if(!(_loc3_ && _loc2_))
               {
                  addr94:
                  this.dataGroup = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                     BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr94);
      }
      
      private function _NeedsListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.useVirtualLayout = false;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            addr53:
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               addr63:
               _loc1_.gap = 10;
               if(_loc2_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.clipAndEnableScrolling = false;
            addr71:
            return _loc1_;
         }
         §§goto(addr63);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
   }
}

