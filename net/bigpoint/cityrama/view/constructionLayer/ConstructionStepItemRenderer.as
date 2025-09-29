package net.bigpoint.cityrama.view.constructionLayer
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.construction.ConstructionLayerStepVo;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ConstructionStepItemRenderer extends ItemRenderer
   {
      private var _2024730540detailComponent:ConstructionStepDetailComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ConstructionLayerStepVo;
      
      private var _dataDirty:Boolean;
      
      public function ConstructionStepItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.percentWidth = 100;
                  if(!(_loc1_ && _loc2_))
                  {
                     this.percentHeight = 100;
                     if(_loc2_)
                     {
                        this.minHeight = 75;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr100);
                     }
                     addr95:
                     this.addEventListener("creationComplete",this.___ConstructionStepItemRenderer_ItemRenderer1_creationComplete);
                     §§goto(addr100);
                  }
               }
               this.autoDrawBackground = false;
               if(_loc1_)
               {
               }
               §§goto(addr100);
            }
         }
         this.mxmlContent = [this._ConstructionStepItemRenderer_ConstructionStepDetailComponent1_i()];
         if(_loc2_)
         {
            §§goto(addr95);
         }
         addr100:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.data = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr51);
         }
         if(param1 is ConstructionLayerStepVo)
         {
            if(!_loc2_)
            {
               §§goto(addr51);
            }
            §§goto(addr68);
         }
         addr51:
         this._data = param1 as ConstructionLayerStepVo;
         if(!_loc2_)
         {
            this._dataDirty = true;
            if(_loc3_ || _loc3_)
            {
               addr68:
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               if(this._dataDirty)
               {
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr52);
            }
            this._dataDirty = false;
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr52);
         }
         this.detailComponent.data = this._data;
         addr52:
      }
      
      private function _ConstructionStepItemRenderer_ConstructionStepDetailComponent1_i() : ConstructionStepDetailComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ConstructionStepDetailComponent = new ConstructionStepDetailComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = 1;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr108);
               }
               §§goto(addr66);
            }
            _loc1_.left = 2;
            if(!_loc3_)
            {
               _loc1_.right = 2;
               if(_loc3_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.bottom = 1;
            if(!_loc3_)
            {
               addr66:
               _loc1_.id = "detailComponent";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        addr93:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr108);
                     }
                  }
               }
               §§goto(addr108);
            }
            §§goto(addr93);
         }
         this.detailComponent = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr108);
         }
         addr108:
         BindingManager.executeBindings(this,"detailComponent",this.detailComponent);
         return _loc1_;
      }
      
      public function ___ConstructionStepItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get detailComponent() : ConstructionStepDetailComponent
      {
         return this._2024730540detailComponent;
      }
      
      public function set detailComponent(param1:ConstructionStepDetailComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2024730540detailComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2024730540detailComponent = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"detailComponent",_loc2_,param1));
               }
            }
         }
      }
   }
}

