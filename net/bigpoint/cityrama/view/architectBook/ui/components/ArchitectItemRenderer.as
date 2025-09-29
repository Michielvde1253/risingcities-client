package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.ItemClickEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ArchitectItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _951530617content:GridItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _blueprintVo:BlueprintVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function ArchitectItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr84:
               this.addEventListener("rollOut",this.___ArchitectItemRenderer_ItemRenderer1_rollOut);
               if(!_loc2_)
               {
                  addr91:
                  this.addEventListener("rollOver",this.___ArchitectItemRenderer_ItemRenderer1_rollOver);
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr127);
               }
            }
            §§goto(addr110);
         }
         this.autoDrawBackground = false;
         if(_loc1_)
         {
            this.width = 120;
            if(_loc1_ || _loc2_)
            {
               this.height = 150;
               if(_loc1_)
               {
                  this.mxmlContent = [this._ArchitectItemRenderer_GridItemComponent1_i()];
                  if(!_loc2_)
                  {
                     this.currentState = "normal";
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.addEventListener("click",this.___ArchitectItemRenderer_ItemRenderer1_click);
            if(!_loc2_)
            {
               §§goto(addr84);
            }
            §§goto(addr91);
         }
         addr110:
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr127:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr50);
         }
         addr50:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(param1 is BlueprintVo);
            if(_loc2_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(!§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        addr47:
                        if(!_loc3_)
                        {
                           §§push(param1 == null);
                           if(_loc3_ && _loc2_)
                           {
                           }
                           addr69:
                           §§push(§§pop());
                        }
                        §§push(RandomUtilities.isEqual(param1,this._blueprintVo));
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(!§§pop());
                           if(!_loc3_)
                           {
                              §§goto(addr69);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§goto(addr47);
                     }
                     addr109:
                     this._blueprintVo = param1 as BlueprintVo;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr123);
               }
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(param1 == null);
                     }
                     §§goto(addr123);
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  super.data = param1;
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr109);
                  }
               }
            }
            §§goto(addr123);
         }
         this._dataIsDirty = true;
         if(!_loc3_)
         {
            invalidateProperties();
         }
         addr123:
      }
      
      protected function clickHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ItemClickEvent = new ItemClickEvent(ItemClickEvent.ITEM_CLICK,true);
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            _loc2_.item = data;
            if(_loc3_)
            {
               _loc2_.index = itemIndex;
               if(_loc3_ || _loc3_)
               {
                  this.updateVisibilityNewIconInGridItemComponent(false);
                  if(_loc4_)
                  {
                  }
               }
               dispatchEvent(_loc2_);
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_ || Boolean(this))
            {
            }
            addr70:
            this.content.itemIndex = itemIndex;
            return;
            addr68:
         }
         if(this._dataIsDirty)
         {
            if(_loc2_)
            {
               this._dataIsDirty = false;
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§push(this.content);
            if(_loc2_)
            {
               §§pop().data = this._blueprintVo;
               if(!(_loc1_ && Boolean(this)))
               {
                  §§goto(addr68);
               }
            }
         }
         §§goto(addr70);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this._blueprintVo);
            if(_loc2_ || _loc3_)
            {
               §§push(§§pop() == null);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(!§§pop());
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr75:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc3_)
                        {
                           addr83:
                           dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,UIInfolayerDispatcherEvent.CALLER_TYPE_PFI,this._blueprintVo.configObj.id));
                        }
                     }
                  }
                  §§pop();
                  if(!_loc3_)
                  {
                     §§push(this._blueprintVo);
                  }
                  §§goto(addr83);
               }
               addr74:
               §§goto(addr75);
               §§push(!§§pop());
            }
            §§push(§§pop().configObj == null);
            if(!_loc3_)
            {
               §§goto(addr74);
            }
            §§goto(addr75);
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§push(this._blueprintVo);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop() == null);
               if(_loc2_ || Boolean(param1))
               {
                  §§push(!§§pop());
                  if(_loc2_)
                  {
                     addr80:
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(param1))
                        {
                        }
                        addr79:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr94);
                  }
               }
               §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  §§push(this._blueprintVo);
               }
               addr94:
               return;
            }
            §§push(§§pop().configObj == null);
            if(_loc2_)
            {
               §§goto(addr79);
            }
            §§goto(addr80);
         }
         dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,"",this._blueprintVo.configObj.id));
         §§goto(addr80);
      }
      
      public function updateVisibilityNewIconInGridItemComponent(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.content.showNewIcon = param1;
         }
      }
      
      private function _ArchitectItemRenderer_GridItemComponent1_i() : GridItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GridItemComponent = new GridItemComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "content";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  addr78:
                  BindingManager.executeBindings(this,"content",this.content);
               }
            }
            this.content = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      public function ___ArchitectItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.clickHandler(param1);
         }
      }
      
      public function ___ArchitectItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      public function ___ArchitectItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.rollOverHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get content() : GridItemComponent
      {
         return this._951530617content;
      }
      
      public function set content(param1:GridItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._951530617content;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"content",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._951530617content = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         addr67:
      }
   }
}

