package net.bigpoint.cityrama.model.inventory.vo
{
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   
   public class PlayfieldItemInventoryListItemVo
   {
      private var _configBagId:Number;
      
      private var _item:InventoryPlayfieldItemVo;
      
      private var _slotPrice:Number = -1;
      
      private var _currentRCStock:Number = 0;
      
      private var _disabledAlpha:Number;
      
      private var _itemAtCursor:InventoryPlayfieldItemVo;
      
      private var _emergencyRunning:Boolean;
      
      public function PlayfieldItemInventoryListItemVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      public function set item(param1:InventoryPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._item = param1;
         }
      }
      
      public function set disabledAlpha(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._disabledAlpha = param1;
         }
      }
      
      public function set slotPrice(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._slotPrice = param1;
         }
      }
      
      public function get slotPrice() : Number
      {
         return this._slotPrice;
      }
      
      public function get disabledAlpha() : Number
      {
         return this._disabledAlpha;
      }
      
      public function get item() : InventoryPlayfieldItemVo
      {
         return this._item;
      }
      
      public function get slotState() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.isEmpty);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     addr70:
                     §§push(this.isOccupied);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr108);
                  }
                  §§goto(addr113);
               }
               else
               {
                  §§push(this.isPurchaseSlot);
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               if(§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_OCCUPIED);
                     if(!(_loc2_ && _loc1_))
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr113);
               }
               else
               {
                  addr106:
                  addr108:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        addr111:
                        §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_LOCKED);
                     }
                  }
                  return "";
                  §§push(this.isLocked);
               }
               §§goto(addr111);
            }
            if(§§pop())
            {
               if(_loc1_)
               {
                  §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_PURCHASABLE);
                  if(_loc1_ || _loc2_)
                  {
                     return §§pop();
                  }
               }
               else
               {
                  §§goto(addr106);
               }
               §§goto(addr113);
            }
            else
            {
               §§goto(addr70);
            }
         }
         §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_FREE);
         if(!_loc2_)
         {
            return §§pop();
         }
         addr113:
         return §§pop();
      }
      
      public function get purchaseSlotEnabled() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.slotState == PlayfieldItemInventorySlotComponent.STATE_SLOT_PURCHASABLE);
            if(_loc1_ || _loc2_)
            {
               if(§§pop())
               {
                  §§goto(addr77);
               }
               addr64:
               if(§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(true);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
               §§goto(addr76);
            }
            return §§pop();
         }
         §§push(this.disabledAlpha == 1);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr64);
         }
         addr77:
         if(_loc1_)
         {
            §§pop();
            if(_loc2_ && Boolean(this))
            {
            }
            addr76:
            §§push(false);
         }
         return §§pop();
      }
      
      public function get configBagId() : Number
      {
         return this._configBagId;
      }
      
      public function set configBagId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._configBagId = param1;
         }
      }
      
      public function get currentRCStock() : Number
      {
         return this._currentRCStock;
      }
      
      public function set currentRCStock(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._currentRCStock = param1;
         }
      }
      
      private function get isOccupied() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(Boolean(this._item));
            if(_loc1_ || _loc1_)
            {
               if(§§pop())
               {
                  §§goto(addr76);
               }
               addr58:
               if(§§pop())
               {
                  if(_loc1_ || _loc2_)
                  {
                     §§push(true);
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr76);
               }
               §§goto(addr75);
            }
            §§goto(addr74);
         }
         §§push(this.isLocked);
         if(!_loc2_)
         {
            §§push(!§§pop());
            if(_loc1_ || _loc1_)
            {
               §§goto(addr58);
            }
            addr76:
            if(_loc1_)
            {
               §§pop();
               if(_loc2_)
               {
               }
               addr75:
               §§push(false);
            }
            return §§pop();
         }
         addr74:
         return §§pop();
      }
      
      private function get isLocked() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            addr31:
            §§push(this._item);
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr39);
               }
               addr39:
               return §§pop();
               §§push(false);
            }
            §§push(§§pop().canBePlacedOnCurrentPlayfield);
            if(!_loc2_)
            {
               §§push(!§§pop());
               if(!_loc2_)
               {
                  return §§pop();
               }
            }
            §§goto(addr39);
         }
         §§goto(addr31);
         §§push(this._item);
      }
      
      private function get isPurchaseSlot() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._slotPrice == -1);
         if(_loc2_ || _loc1_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      private function get isEmpty() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.isLocked);
            if(_loc1_)
            {
               §§push(!§§pop());
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this.isOccupied);
                              if(_loc1_)
                              {
                                 §§push(!§§pop());
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_ && _loc1_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
               §§pop();
            }
            addr76:
            addr77:
            return §§pop();
            §§push(!§§pop());
         }
         §§push(this.isPurchaseSlot);
         if(_loc1_ || _loc2_)
         {
            §§goto(addr76);
         }
         §§goto(addr77);
      }
      
      public function get itemAtCursor() : InventoryPlayfieldItemVo
      {
         return this._itemAtCursor;
      }
      
      public function set itemAtCursor(param1:InventoryPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._itemAtCursor = param1;
         }
      }
      
      public function get emergencyRunning() : Boolean
      {
         return this._emergencyRunning;
      }
      
      public function set emergencyRunning(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._emergencyRunning = param1;
         }
      }
   }
}

