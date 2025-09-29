package net.bigpoint.cityrama.view.mysteryBuilding.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.constants.ServerConfigElementCategory;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import spark.components.supportClasses.ItemRenderer;
   
   public class MysteryOutcomeRenderer extends ItemRenderer implements IStateClient2
   {
      private var _1332194002background:BriskImageDynaLib;
      
      private var _989375879playfieldItem:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ConfigPlayfieldItemDTO;
      
      private var _isDirty:Boolean;
      
      public function MysteryOutcomeRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc1_))
               {
                  this.autoDrawBackground = false;
                  if(_loc1_)
                  {
                     this.height = 118;
                     if(!(_loc2_ && _loc1_))
                     {
                        this.width = 118;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr96:
                  this.addEventListener("rollOut",this.___MysteryOutcomeRenderer_ItemRenderer1_rollOut);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr134);
               }
               addr79:
               this.currentState = "normal";
               if(!_loc2_)
               {
                  this.addEventListener("rollOver",this.___MysteryOutcomeRenderer_ItemRenderer1_rollOver);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr134:
                  return;
               }
               §§goto(addr96);
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"hovered",
               "overrides":[]
            }),new State({
               "name":"selected",
               "overrides":[]
            })];
            addr103:
            §§goto(addr96);
         }
         this.mxmlContent = [this._MysteryOutcomeRenderer_BriskImageDynaLib1_i(),this._MysteryOutcomeRenderer_BriskImageDynaLib2_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr79);
         }
         §§goto(addr103);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.data = param1;
            if(!_loc2_)
            {
               if(param1 is ConfigPlayfieldItemDTO)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr65);
            }
            addr63:
            invalidateProperties();
            §§goto(addr65);
         }
         this._data = ConfigPlayfieldItemDTO(param1);
         if(!(_loc2_ && _loc2_))
         {
            this._isDirty = true;
            if(_loc2_ && _loc2_)
            {
            }
            addr65:
            return;
         }
         §§goto(addr63);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskDynaVo = null;
         if(_loc3_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._isDirty);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr104);
                     }
                     addr44:
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                        addr101:
                        addr104:
                        if(§§pop())
                        {
                           _loc1_ = new BriskDynaVo("gui_popups_paperPopup","architect_goldprint_small");
                           addr105:
                           if(_loc2_ && _loc2_)
                           {
                           }
                           §§goto(addr136);
                        }
                        else
                        {
                           _loc1_ = new BriskDynaVo("gui_popups_paperPopup","architect_blueprint1_small");
                        }
                        this.background.briskDynaVo = _loc1_;
                        addr136:
                        return;
                        §§push(this._data.specialHighlighting);
                     }
                     §§goto(addr136);
                  }
               }
               §§pop();
               if(_loc2_)
               {
               }
               addr69:
               §§push(this.playfieldItem);
               §§push(§§findproperty(BriskDynaVo));
               §§push(ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(this._data));
               §§push("FieldItem_");
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop() + this._data.gfxId);
                  if(_loc2_)
                  {
                  }
                  addr92:
                  §§pop().briskDynaVo = new §§pop().BriskDynaVo(§§pop(),§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr101);
                  }
                  §§goto(addr105);
               }
               §§goto(addr92);
               §§push(§§pop() + "_small");
            }
            this._isDirty = false;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr69);
            }
            §§goto(addr105);
         }
         §§push(this._data);
         if(!_loc2_)
         {
            §§push(§§pop());
            if(!_loc2_)
            {
               §§goto(addr44);
            }
            §§goto(addr104);
         }
         §§goto(addr101);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this._data)
            {
               if(!(_loc2_ && _loc3_))
               {
                  dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,ServerConfigElementCategory.PLAYFIELD_ITEM_PERMISSION,this._data.id));
               }
            }
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function _MysteryOutcomeRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 118;
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.height = 118;
         if(!_loc3_)
         {
            addr44:
            _loc1_.id = "background";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr82);
               }
               §§goto(addr71);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr71:
               this.background = _loc1_;
               if(!_loc3_)
               {
                  BindingManager.executeBindings(this,"background",this.background);
               }
               §§goto(addr82);
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _MysteryOutcomeRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            addr73:
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr78:
               this.playfieldItem = _loc1_;
               if(!(_loc3_ && _loc2_))
               {
                  BindingManager.executeBindings(this,"playfieldItem",this.playfieldItem);
               }
            }
            §§goto(addr94);
         }
         _loc1_.id = "playfieldItem";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr94:
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr73);
      }
      
      public function ___MysteryOutcomeRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___MysteryOutcomeRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get background() : BriskImageDynaLib
      {
         return this._1332194002background;
      }
      
      public function set background(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1332194002background;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1332194002background = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldItem() : BriskImageDynaLib
      {
         return this._989375879playfieldItem;
      }
      
      public function set playfieldItem(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._989375879playfieldItem;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._989375879playfieldItem = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldItem",_loc2_,param1));
            }
         }
         addr62:
      }
   }
}

