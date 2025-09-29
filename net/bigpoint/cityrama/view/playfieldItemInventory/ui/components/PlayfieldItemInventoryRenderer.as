package net.bigpoint.cityrama.view.playfieldItemInventory.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryListItemVo;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.events.PlayfieldItemInventoryEvent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.ItemRenderer;
   
   public class PlayfieldItemInventoryRenderer extends ItemRenderer implements IStateClient2
   {
      private var _3533310slot:PlayfieldItemInventorySlotComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:PlayfieldItemInventoryListItemVo;
      
      private var _isDirty:Boolean;
      
      private var _currentState:String = "";
      
      public function PlayfieldItemInventoryRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
                  this.minHeight = 87;
                  if(_loc1_)
                  {
                  }
                  §§goto(addr82);
               }
               addr58:
               this.autoDrawBackground = false;
               if(_loc1_ || _loc1_)
               {
                  this.mxmlContent = [this._PlayfieldItemInventoryRenderer_PlayfieldItemInventorySlotComponent1_i()];
                  if(!_loc2_)
                  {
                     §§goto(addr82);
                  }
                  addr82:
                  this.currentState = "normal";
                  if(_loc1_ || Boolean(this))
                  {
                     addr92:
                     this.addEventListener("rollOver",this.___PlayfieldItemInventoryRenderer_ItemRenderer1_rollOver);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr104);
               }
               §§goto(addr92);
            }
            this.minWidth = 82;
            if(_loc1_ || _loc1_)
            {
               §§goto(addr58);
            }
            addr104:
            this.addEventListener("rollOut",this.___PlayfieldItemInventoryRenderer_ItemRenderer1_rollOut);
            if(_loc1_ || Boolean(this))
            {
            }
            return;
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         }),new State({
            "name":"selected",
            "overrides":[]
         }),new State({
            "name":"overSelected",
            "overrides":[]
         }),new State({
            "name":"over",
            "overrides":[]
         })];
         §§goto(addr82);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr61:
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
            }
            addr115:
            this.slot.data = this._data;
            addr120:
            return;
            addr99:
         }
         §§push(Boolean(this._data));
         if(!_loc1_)
         {
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§pop();
                  if(_loc2_)
                  {
                     §§push(this._isDirty);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr120);
               }
            }
            addr47:
            if(§§pop())
            {
               if(!(_loc1_ && _loc1_))
               {
                  this._isDirty = false;
                  if(!_loc1_)
                  {
                     if(!this.selected)
                     {
                        if(!(_loc1_ && _loc1_))
                        {
                           this._currentState = "normal";
                           if(_loc2_ || _loc2_)
                           {
                              this.setCurrentState("normal");
                              if(!_loc1_)
                              {
                                 §§goto(addr99);
                              }
                              else
                              {
                                 addr110:
                                 this.selected = true;
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     else
                     {
                        this.selected = false;
                        if(!(_loc1_ && _loc2_))
                        {
                           §§goto(addr110);
                        }
                     }
                  }
               }
            }
            §§goto(addr115);
         }
         §§goto(addr47);
         §§push(§§pop());
      }
      
      private function handleRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(this.slot.alpha == 1)
            {
               if(_loc3_)
               {
                  if(!selected)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        this.setCurrentState("over");
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     this.setCurrentState("overSelected");
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr81);
         }
         dispatchEvent(new PlayfieldItemInventoryEvent(PlayfieldItemInventoryEvent.INVENTORY_ITEM_OVER,true,this._data));
         addr81:
      }
      
      private function handleRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this.slot.alpha == 1)
            {
               if(!_loc2_)
               {
                  if(!selected)
                  {
                     if(_loc3_)
                     {
                     }
                     addr67:
                     dispatchEvent(new PlayfieldItemInventoryEvent(PlayfieldItemInventoryEvent.INVENTORY_ITEM_OUT,true,this._data));
                     addr56:
                  }
                  else
                  {
                     this.setCurrentState("selected");
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        §§goto(addr67);
                     }
                  }
               }
            }
            §§goto(addr76);
         }
         this.setCurrentState("normal");
         if(_loc3_ || _loc2_)
         {
            §§goto(addr56);
         }
         addr76:
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._currentState);
            if(_loc2_)
            {
               if(§§pop() != "")
               {
                  if(_loc2_)
                  {
                     return this._currentState;
                  }
               }
            }
         }
         return super.getCurrentRendererState();
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || param1)
         {
            §§push(this._data);
            if(_loc4_)
            {
               if(!§§pop())
               {
                  if(_loc4_ || param1)
                  {
                     return;
                  }
                  addr164:
               }
               else
               {
                  §§push(this._data);
                  if(!_loc3_)
                  {
                     §§push(§§pop().slotState);
                     if(_loc4_)
                     {
                        addr130:
                        §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_FREE);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§push(this._data);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(Boolean(§§pop().itemAtCursor));
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(§§pop());
                                       if(_loc4_ || param1)
                                       {
                                          if(§§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                §§pop();
                                                addr159:
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§push(param1);
                                                   if(_loc4_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc4_)
                                                      {
                                                      }
                                                   }
                                                   addr221:
                                                   §§push(§§pop() == selected);
                                                   if(_loc4_)
                                                   {
                                                      §§push(!§§pop());
                                                      if(_loc3_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                   addr233:
                                                   §§push(§§pop());
                                                }
                                                this._currentState = "overSelected";
                                                if(_loc3_)
                                                {
                                                }
                                                §§goto(addr164);
                                             }
                                             addr146:
                                             if(§§pop())
                                             {
                                                if(_loc4_)
                                                {
                                                   if(currentState == "over")
                                                   {
                                                      if(_loc3_ && Boolean(this))
                                                      {
                                                         addr196:
                                                      }
                                                   }
                                                   else
                                                   {
                                                      this._currentState = "selected";
                                                      if(!(_loc4_ || _loc3_))
                                                      {
                                                         addr186:
                                                         this._currentState = "over";
                                                         if(_loc4_ || _loc2_)
                                                         {
                                                            §§goto(addr196);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr164);
                                                }
                                                §§goto(addr159);
                                             }
                                             else if(currentState == "overSelected")
                                             {
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§goto(addr186);
                                                }
                                                §§goto(addr196);
                                             }
                                             else
                                             {
                                                this._currentState = "normal";
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                dispatchEvent(new PlayfieldItemInventoryEvent(PlayfieldItemInventoryEvent.INVENTORY_ITEM_CLICK,true,this._data));
                                                if(!_loc3_)
                                                {
                                                   return;
                                                }
                                             }
                                          }
                                          addr143:
                                          §§push(param1);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr146);
                                          }
                                       }
                                       addr209:
                                       if(§§pop())
                                       {
                                          if(_loc4_ || param1)
                                          {
                                             addr217:
                                             §§pop();
                                          }
                                       }
                                       §§goto(addr233);
                                    }
                                 }
                              }
                              §§push(param1);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr221);
                           }
                           §§push(this._data);
                        }
                        if(§§pop() != §§pop())
                        {
                           if(!_loc3_)
                           {
                              return;
                           }
                           §§goto(addr164);
                        }
                        else
                        {
                           §§goto(addr143);
                        }
                     }
                     addr128:
                     §§goto(addr130);
                     §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_OCCUPIED);
                  }
               }
               §§goto(addr234);
            }
            §§goto(addr128);
            §§push(§§pop().slotState);
         }
         §§push(param1);
         if(!_loc3_)
         {
            §§push(§§pop());
            if(!_loc3_)
            {
               §§goto(addr209);
               §§push(§§pop());
            }
            addr234:
            var _loc2_:* = §§pop();
            if(!_loc3_)
            {
               super.selected = param1;
               if(_loc4_)
               {
                  if(_loc2_)
                  {
                     if(_loc4_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr282);
               }
               if(this._data == null)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  dispatchEvent(new PlayfieldItemInventoryEvent(PlayfieldItemInventoryEvent.INVENTORY_SELECTION_CHANGED,true,this._data,itemIndex));
               }
               addr282:
               return;
            }
            return;
         }
         §§goto(addr217);
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._currentState = param1;
            if(!(_loc4_ && Boolean(this)))
            {
               super.setCurrentState(param1,param2);
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr48);
            }
         }
         this.slot.setCurrentState(param1,param2);
         addr48:
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.data = param1;
            if(!_loc2_)
            {
               if(!RandomUtilities.isEqual(this._data,param1))
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr58:
                  this._data = param1 as PlayfieldItemInventoryListItemVo;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
            invalidateProperties();
            §§goto(addr67);
         }
         this._isDirty = true;
         if(_loc3_)
         {
            §§goto(addr58);
         }
         addr67:
      }
      
      public function get currentData() : PlayfieldItemInventoryListItemVo
      {
         return this._data;
      }
      
      override public function get measuredWidth() : Number
      {
         return minWidth;
      }
      
      private function _PlayfieldItemInventoryRenderer_PlayfieldItemInventorySlotComponent1_i() : PlayfieldItemInventorySlotComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PlayfieldItemInventorySlotComponent = new PlayfieldItemInventorySlotComponent();
         if(_loc2_)
         {
            _loc1_.id = "slot";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr64);
               }
            }
            _loc1_.document = this;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr58);
         }
         this.slot = _loc1_;
         if(_loc2_)
         {
            addr58:
            BindingManager.executeBindings(this,"slot",this.slot);
            §§goto(addr64);
         }
         addr64:
         return _loc1_;
      }
      
      public function ___PlayfieldItemInventoryRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.handleRollOver(param1);
         }
      }
      
      public function ___PlayfieldItemInventoryRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handleRollOut(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get slot() : PlayfieldItemInventorySlotComponent
      {
         return this._3533310slot;
      }
      
      public function set slot(param1:PlayfieldItemInventorySlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3533310slot;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._3533310slot = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

