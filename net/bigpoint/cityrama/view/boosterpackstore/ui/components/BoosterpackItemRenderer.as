package net.bigpoint.cityrama.view.boosterpackstore.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.ItemClickEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.ItemRenderer;
   
   public class BoosterpackItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _951530617content:GridItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BoosterpackVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function BoosterpackItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.autoDrawBackground = false;
                  if(!(_loc1_ && _loc2_))
                  {
                     this.width = 120;
                     if(!_loc1_)
                     {
                        this.height = 150;
                        if(!_loc1_)
                        {
                           this.mxmlContent = [this._BoosterpackItemRenderer_GridItemComponent1_i()];
                           if(_loc1_ && Boolean(this))
                           {
                           }
                        }
                        addr78:
                        this.addEventListener("rollOut",this.___BoosterpackItemRenderer_ItemRenderer1_rollOut);
                        if(_loc1_)
                        {
                        }
                     }
                  }
                  addr116:
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
                  §§goto(addr133);
               }
               this.addEventListener("rollOver",this.___BoosterpackItemRenderer_ItemRenderer1_rollOver);
               if(_loc1_ && _loc2_)
               {
               }
               addr133:
               return;
            }
            this.currentState = "normal";
            if(!_loc1_)
            {
               §§goto(addr78);
            }
            §§goto(addr116);
         }
         this.addEventListener("click",this.___BoosterpackItemRenderer_ItemRenderer1_click);
         if(_loc2_ || _loc1_)
         {
         }
         §§goto(addr116);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(param1 is BoosterpackVo);
            if(_loc3_ || _loc2_)
            {
               §§goto(addr75);
            }
            if(!§§pop())
            {
               if(!_loc2_)
               {
                  super.data = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         this._data = param1 as BoosterpackVo;
         if(!_loc2_)
         {
            this._dataIsDirty = true;
            if(_loc3_)
            {
            }
            §§goto(addr75);
         }
         invalidateProperties();
         addr75:
         if(§§pop())
         {
            if(_loc3_)
            {
               §§push(RandomUtilities.isEqual(param1,this._data));
            }
         }
      }
      
      protected function clickHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ItemClickEvent = new ItemClickEvent(ItemClickEvent.ITEM_CLICK,true);
         if(_loc3_ || Boolean(_loc2_))
         {
            _loc2_.item = this._data;
            if(_loc3_ || _loc3_)
            {
               _loc2_.index = itemIndex;
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  dispatchEvent(_loc2_);
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._dataIsDirty)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this._dataIsDirty = false;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
            §§push(this.content);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().data = this._data;
               if(_loc1_)
               {
               }
               §§goto(addr72);
            }
            §§goto(addr70);
         }
         addr70:
         §§pop().itemIndex = itemIndex;
         addr72:
         this.content;
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,UIInfolayerDispatcherEvent.CALLER_TYPE_BOOSTER,this._data.config.id));
         }
      }
      
      private function _BoosterpackItemRenderer_GridItemComponent1_i() : GridItemComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GridItemComponent = new GridItemComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr100);
            }
            §§goto(addr84);
         }
         _loc1_.id = "content";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr94);
               }
            }
         }
         addr84:
         this.content = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            addr94:
            BindingManager.executeBindings(this,"content",this.content);
         }
         addr100:
         return _loc1_;
      }
      
      public function ___BoosterpackItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      public function ___BoosterpackItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___BoosterpackItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.clickHandler(param1);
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
               if(_loc3_ || _loc3_)
               {
                  this._951530617content = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"content",_loc2_,param1));
         addr67:
      }
   }
}

