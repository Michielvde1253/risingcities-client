package net.bigpoint.cityrama.view.assistants.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   public class RentCollectorOffersSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function RentCollectorOffersSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.mxmlContent = [this._RentCollectorOffersSkin_DataGroup1_i()];
                  if(!_loc1_)
                  {
                     this.currentState = "normal";
                     if(_loc1_ && _loc2_)
                     {
                     }
                  }
               }
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr48);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc3_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr48:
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
      
      private function _RentCollectorOffersSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.focusEnabled = false;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.layout = this._RentCollectorOffersSkin_HorizontalLayout1_c();
                  if(!_loc2_)
                  {
                     _loc1_.id = "dataGroup";
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr96);
                  }
               }
               §§goto(addr80);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr80:
            this.dataGroup = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr90:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            addr96:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _RentCollectorOffersSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.useVirtualLayout = true;
            if(_loc2_)
            {
               _loc1_.requestedColumnCount = 4;
               if(!_loc3_)
               {
                  _loc1_.requestedMaxColumnCount = 4;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr63:
                  _loc1_.clipAndEnableScrolling = false;
               }
               §§goto(addr66);
            }
         }
         _loc1_.gap = 4;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr66:
         return _loc1_;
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_ && _loc3_)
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._213507019hostComponent = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
   }
}

