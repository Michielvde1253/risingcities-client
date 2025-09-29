package net.bigpoint.cityrama.view.productionBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionNeedVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.NeedItemComponent;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ProductionNeedItemRendered extends ItemRenderer
   {
      private var _1399907075component:NeedItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function ProductionNeedItemRendered()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr95);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && _loc2_))
         {
            this.autoDrawBackground = false;
            if(!_loc1_)
            {
               this.mouseChildren = false;
               if(_loc2_ || Boolean(this))
               {
                  this.mouseEnabled = true;
                  if(_loc2_)
                  {
                  }
               }
               this.mxmlContent = [this._ProductionNeedItemRendered_NeedItemComponent1_i()];
               if(!(_loc1_ && _loc2_))
               {
                  this.addEventListener("creationComplete",this.___ProductionNeedItemRendered_ItemRenderer1_creationComplete);
               }
            }
         }
         addr95:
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
            §§goto(addr46);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr46);
         }
         addr46:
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.data = param1;
            if(_loc3_ || Boolean(this))
            {
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProductionNeedVo = data as ProductionNeedVo;
         if(_loc2_)
         {
            if(_loc1_.available)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§push(this.component);
                  if(!_loc3_)
                  {
                     §§push("active");
                     if(_loc2_)
                     {
                        §§pop().styleName = §§pop();
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     else
                     {
                        addr70:
                        §§pop().styleName = §§pop();
                        if(_loc2_ || _loc2_)
                        {
                           addr78:
                           §§push(this.component);
                        }
                     }
                     addr89:
                     this.setToolTips(_loc1_);
                  }
               }
               §§goto(addr78);
            }
            else
            {
               §§push(this.component);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr70);
                  §§push("inActive");
               }
            }
            §§pop().data = _loc1_;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr89);
            }
         }
      }
      
      private function setToolTips(param1:ProductionNeedVo) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.goodName);
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         §§push(param1.stockAmount);
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(!(_loc5_ && Boolean(this)))
         {
            if(param1.available)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(param1.requiredAmount);
                  if(_loc4_)
                  {
                     §§push(§§pop());
                  }
                  _loc3_ = §§pop();
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§push(this);
            §§push(_loc3_ + "/");
            if(_loc4_ || Boolean(param1))
            {
               §§push(§§pop() + param1.requiredAmount);
               if(_loc4_)
               {
                  §§push(§§pop() + " ");
                  if(_loc5_)
                  {
                  }
               }
               addr91:
               §§pop().toolTip = §§pop();
            }
            §§goto(addr91);
            §§push(§§pop() + _loc2_);
         }
      }
      
      private function _ProductionNeedItemRendered_NeedItemComponent1_i() : NeedItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:NeedItemComponent = new NeedItemComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "component";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.component = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"component",this.component);
         return _loc1_;
      }
      
      public function ___ProductionNeedItemRendered_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get component() : NeedItemComponent
      {
         return this._1399907075component;
      }
      
      public function set component(param1:NeedItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1399907075component;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1399907075component = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"component",_loc2_,param1));
         addr63:
      }
   }
}

