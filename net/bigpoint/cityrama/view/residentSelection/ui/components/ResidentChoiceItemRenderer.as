package net.bigpoint.cityrama.view.residentSelection.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentDetailVo;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ResidentChoiceItemRenderer extends ItemRenderer
   {
      private var _951530617content:ResidentChoiceDetailComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _residentData:ResidentDetailVo;
      
      private var _isDirty:Boolean;
      
      public function ResidentChoiceItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         mx_internal::_document = this;
         if(!_loc1_)
         {
            this.autoDrawBackground = false;
            if(_loc2_)
            {
               this.width = 222;
               if(_loc1_ && _loc2_)
               {
               }
            }
            this.height = 320;
            if(_loc2_ || Boolean(this))
            {
               this.mxmlContent = [this._ResidentChoiceItemRenderer_ResidentChoiceDetailComponent1_i()];
            }
         }
         addr73:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     return;
                  }
               }
               §§goto(addr49);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 is ResidentDetailVo)
            {
               if(_loc2_ || Boolean(this))
               {
                  if(param1 != this._residentData)
                  {
                     if(!_loc3_)
                     {
                        super.data = param1;
                        if(_loc2_)
                        {
                           this._residentData = param1 as ResidentDetailVo;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                     addr73:
                     invalidateProperties();
                  }
               }
               this._isDirty = true;
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr73);
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc1_ || Boolean(this))
            {
               §§push(Boolean(this._residentData));
               if(_loc1_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        §§pop();
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(this._isDirty);
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        addr78:
                        this.content.data = this._residentData;
                     }
                  }
                  addr70:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        this._isDirty = false;
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr78);
                  }
               }
               §§goto(addr70);
               §§push(§§pop());
            }
         }
      }
      
      private function _ResidentChoiceItemRenderer_ResidentChoiceDetailComponent1_i() : ResidentChoiceDetailComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentChoiceDetailComponent = new ResidentChoiceDetailComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 222;
            if(_loc3_)
            {
            }
            addr74:
            this.content = _loc1_;
            if(_loc3_)
            {
               addr79:
               BindingManager.executeBindings(this,"content",this.content);
            }
            §§goto(addr85);
         }
         _loc1_.height = 320;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "content";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr85:
                     return _loc1_;
                  }
               }
            }
            §§goto(addr79);
         }
         §§goto(addr74);
      }
      
      [Bindable(event="propertyChange")]
      public function get content() : ResidentChoiceDetailComponent
      {
         return this._951530617content;
      }
      
      public function set content(param1:ResidentChoiceDetailComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._951530617content;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._951530617content = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"content",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
   }
}

