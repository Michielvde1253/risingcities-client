package net.bigpoint.cityrama.view.common.components
{
   import flash.events.MouseEvent;
   import mx.core.IVisualElement;
   import mx.core.mx_internal;
   import net.bigpoint.cityrama.model.inventory.PlayfieldItemInventoryViewProxy;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.ImprovementInventoryItemRenderer;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventoryRenderer;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   import spark.components.IItemRenderer;
   import spark.components.List;
   
   use namespace mx_internal;
   
   public class StandardInventoryList extends List
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         _skinParts = {
            "dataGroup":false,
            "scroller":false,
            "dropIndicator":false
         };
      }
      
      public function StandardInventoryList()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function item_mouseDownHandler(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:PlayfieldItemInventoryRenderer = null;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            §§push(param1.currentTarget is IItemRenderer);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(int(IItemRenderer(param1.currentTarget).itemIndex));
                     if(!_loc4_)
                     {
                        _loc2_ = §§pop();
                        if(_loc5_ || Boolean(_loc3_))
                        {
                        }
                        addr65:
                        §§push((param1.currentTarget as ImprovementInventoryItemRenderer).isEmpty);
                        if(_loc5_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 return;
                              }
                           }
                        }
                        if(selectedIndex == _loc2_)
                        {
                           if(_loc5_)
                           {
                              mx_internal::setSelectedIndex(NO_SELECTION,true);
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        else
                        {
                           super.item_mouseDownHandler(param1);
                        }
                        addr474:
                     }
                     §§goto(addr512);
                  }
                  §§push(param1.currentTarget is ImprovementInventoryItemRenderer);
                  if(_loc5_)
                  {
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                           §§goto(addr65);
                        }
                        §§goto(addr96);
                     }
                     else
                     {
                        §§push(param1.currentTarget is PlayfieldItemInventoryRenderer);
                     }
                  }
               }
               else
               {
                  §§push(int(dataGroup.getElementIndex(param1.currentTarget as IVisualElement)));
               }
               _loc2_ = §§pop();
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr65);
               }
               §§goto(addr512);
            }
            if(§§pop())
            {
               if(_loc5_ || Boolean(_loc3_))
               {
                  addr96:
                  _loc3_ = param1.currentTarget as PlayfieldItemInventoryRenderer;
                  if(_loc5_)
                  {
                     §§push(param1.target is DynamicImageButton);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§push(§§pop());
                        if(_loc5_ || Boolean(this))
                        {
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop();
                                 addr196:
                                 if(_loc5_)
                                 {
                                    §§push(param1.target.id == PlayfieldItemInventorySlotComponent.REMOVE_BTN_ID);
                                    if(_loc5_ || Boolean(this))
                                    {
                                    }
                                    addr341:
                                    §§push(§§pop());
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                    }
                                 }
                                 §§push(_loc3_.currentData);
                                 if(_loc5_)
                                 {
                                    §§push(§§pop().slotState);
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_PURCHASABLE);
                                       if(!_loc4_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!_loc4_)
                                          {
                                             addr215:
                                             if(§§pop())
                                             {
                                                if(!(_loc4_ && Boolean(_loc3_)))
                                                {
                                                   return;
                                                }
                                                §§goto(addr280);
                                             }
                                             else
                                             {
                                                addr231:
                                                §§push(_loc3_.currentData);
                                                if(!_loc4_)
                                                {
                                                   §§push(§§pop().slotState);
                                                   if(!(_loc4_ && Boolean(this)))
                                                   {
                                                      §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_OCCUPIED);
                                                      if(_loc5_ || Boolean(this))
                                                      {
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(_loc5_)
                                                            {
                                                               §§push(int(_loc3_.itemIndex));
                                                               if(_loc5_ || Boolean(param1))
                                                               {
                                                                  _loc2_ = §§pop();
                                                                  if(_loc5_ || Boolean(this))
                                                                  {
                                                                     addr280:
                                                                     §§push(_loc3_.currentData);
                                                                     if(_loc5_)
                                                                     {
                                                                        addr284:
                                                                        §§push(§§pop().itemAtCursor);
                                                                        if(!_loc4_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc5_ || Boolean(param1))
                                                                              {
                                                                                 §§push(_loc3_.currentData);
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    §§push(§§pop().itemAtCursor);
                                                                                    if(!_loc4_)
                                                                                    {
                                                                                       if(§§pop() != _loc3_.currentData.item)
                                                                                       {
                                                                                          if(!_loc5_)
                                                                                          {
                                                                                             addr461:
                                                                                             §§push(_loc3_.currentData.itemAtCursor.isBlocked);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr458:
                                                                                          §§push(int(selectedIndex));
                                                                                          if(_loc5_)
                                                                                          {
                                                                                             _loc2_ = §§pop();
                                                                                             if(_loc4_ && Boolean(param1))
                                                                                             {
                                                                                                addr455:
                                                                                                §§push(int(_loc3_.itemIndex));
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                addr323:
                                                                                             }
                                                                                          }
                                                                                          _loc2_ = §§pop();
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             §§goto(addr461);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr474);
                                                                              }
                                                                              addr413:
                                                                              §§push(_loc3_.currentData);
                                                                              if(_loc4_)
                                                                              {
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc3_.currentData);
                                                                              if(_loc5_ || Boolean(_loc3_))
                                                                              {
                                                                                 §§push(§§pop().emergencyRunning);
                                                                                 if(!(_loc4_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    §§goto(addr341);
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr407:
                                                                           if(§§pop().slotState == PlayfieldItemInventorySlotComponent.STATE_SLOT_FREE)
                                                                           {
                                                                              if(!_loc4_)
                                                                              {
                                                                                 §§goto(addr413);
                                                                              }
                                                                              §§goto(addr461);
                                                                           }
                                                                           §§goto(addr65);
                                                                        }
                                                                        addr452:
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc5_)
                                                                           {
                                                                              §§goto(addr455);
                                                                           }
                                                                        }
                                                                        §§goto(addr65);
                                                                     }
                                                                     §§goto(addr417);
                                                                  }
                                                                  §§goto(addr455);
                                                               }
                                                               §§goto(addr458);
                                                            }
                                                            §§goto(addr323);
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc3_.currentData);
                                                            if(!(_loc4_ && Boolean(this)))
                                                            {
                                                               §§goto(addr407);
                                                            }
                                                         }
                                                         addr417:
                                                         if(§§pop().disabledAlpha < 1)
                                                         {
                                                            if(!(_loc4_ && Boolean(param1)))
                                                            {
                                                               §§goto(addr427);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc3_.currentData);
                                                            if(_loc4_ && Boolean(_loc2_))
                                                            {
                                                            }
                                                            §§goto(addr461);
                                                         }
                                                         return;
                                                      }
                                                   }
                                                }
                                             }
                                             §§push(§§pop().itemAtCursor);
                                             if(_loc5_ || Boolean(this))
                                             {
                                                §§goto(addr452);
                                             }
                                             §§goto(addr461);
                                          }
                                       }
                                       addr378:
                                       §§push(§§pop() == §§pop());
                                       if(_loc5_)
                                       {
                                       }
                                       §§goto(addr65);
                                    }
                                    addr374:
                                    §§push(PlayfieldItemInventoryViewProxy.CATEGORY_EMERGENCY_INVENTORY);
                                    if(!_loc4_)
                                    {
                                       §§goto(addr378);
                                    }
                                    else
                                    {
                                       §§goto(addr407);
                                    }
                                 }
                                 §§push(§§pop().item.sortCategory);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr374);
                                 }
                                 else
                                 {
                                    §§goto(addr407);
                                 }
                              }
                              addr465:
                              if(§§pop())
                              {
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr280);
                                 }
                              }
                              §§goto(addr65);
                           }
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 return;
                              }
                           }
                           §§push(_loc3_.currentData);
                           if(!_loc4_)
                           {
                              §§push(§§pop().slotState);
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_LOCKED);
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop());
                                       if(!(_loc4_ && Boolean(_loc3_)))
                                       {
                                          if(!§§pop())
                                          {
                                             if(!_loc4_)
                                             {
                                                §§pop();
                                                if(_loc5_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr196);
                                                }
                                                §§goto(addr231);
                                             }
                                          }
                                          §§goto(addr215);
                                       }
                                    }
                                    §§goto(addr465);
                                 }
                                 §§goto(addr407);
                              }
                              §§goto(addr374);
                           }
                           §§goto(addr284);
                        }
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§pop();
                              if(!_loc4_)
                              {
                                 §§push(_loc3_.currentData);
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr196);
                                 }
                                 else
                                 {
                                    §§goto(addr407);
                                 }
                              }
                              §§goto(addr413);
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           return;
                        }
                        addr427:
                        return;
                     }
                     §§goto(addr323);
                  }
                  return;
               }
            }
            §§goto(addr65);
         }
         addr512:
      }
   }
}

