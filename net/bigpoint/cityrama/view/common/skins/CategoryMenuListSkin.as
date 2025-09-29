package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   
   public class CategoryMenuListSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function CategoryMenuListSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.percentHeight = 100;
                  if(!_loc1_)
                  {
                     this.percentWidth = 100;
                     if(!(_loc1_ && _loc1_))
                     {
                        this.blendMode = "normal";
                        if(!_loc1_)
                        {
                           this.mxmlContent = [this._CategoryMenuListSkin_DataGroup1_i()];
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr85:
                     states = [new State({
                        "name":"normal",
                        "overrides":[]
                     }),new State({
                        "name":"disabled",
                        "overrides":[]
                     })];
                  }
               }
            }
            §§goto(addr102);
         }
         this.currentState = "normal";
         if(_loc2_)
         {
            §§goto(addr85);
         }
         addr102:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr58);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         addr58:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function _CategoryMenuListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.focusEnabled = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.layout = this._CategoryMenuListSkin_VerticalLayout1_c();
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "dataGroup";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr85);
               }
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr85:
            this.dataGroup = _loc1_;
            if(!_loc2_)
            {
               addr90:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _CategoryMenuListSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(!_loc2_)
         {
            _loc1_.useVirtualLayout = true;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.variableRowHeight = true;
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr67);
         }
         _loc1_.gap = 2;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.clipAndEnableScrolling = false;
         }
         addr67:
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._385593099dataGroup = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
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
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

