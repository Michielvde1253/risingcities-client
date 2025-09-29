package net.bigpoint.cityrama.view.playfieldItemInventory.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryListItemVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.events.PlayfieldItemInventoryEvent;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins.PlayfieldItemInventoryFreeSlotSkin;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins.PlayfieldItemInventoryLockedSlotSkin;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins.PlayfieldItemInventoryOccupiedSlotSkin;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins.PlayfieldItemInventoryPurchaseSlotSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class PlayfieldItemInventorySlotComponent extends SkinnableComponent
   {
      public static const STATE_SLOT_OCCUPIED:String = "STATE_SLOT_OCCUPIED";
      
      public static const STATE_SLOT_PURCHASABLE:String = "STATE_SLOT_PURCHASABLE";
      
      public static const STATE_SLOT_FREE:String = "STATE_SLOT_FREE";
      
      public static const STATE_SLOT_LOCKED:String = "STATE_SLOT_LOCKED";
      
      private static const MEASURED_WIDTH:uint = 82;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         STATE_SLOT_OCCUPIED = "STATE_SLOT_OCCUPIED";
         if(_loc2_)
         {
            STATE_SLOT_PURCHASABLE = "STATE_SLOT_PURCHASABLE";
            if(_loc2_ || PlayfieldItemInventorySlotComponent)
            {
               STATE_SLOT_FREE = "STATE_SLOT_FREE";
               if(!(_loc1_ && _loc1_))
               {
                  STATE_SLOT_LOCKED = "STATE_SLOT_LOCKED";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr102);
            }
         }
         _skinParts = {
            "residentIcon":false,
            "itemGfx":false,
            "purchaseBtn":false,
            "amountGroup":false,
            "improvementGroup":false,
            "departmentIcon":false,
            "improvementSlot2":false,
            "improvementSlot3":false,
            "itemBackground":false,
            "improvementSlot1":false,
            "removeBtn":false,
            "residentIconGroup":false
         };
         §§goto(addr68);
      }
      
      public static const REMOVE_BTN_ID:String = "removeBtn";
      
      if(_loc2_)
      {
         MEASURED_WIDTH = 82;
         if(!(_loc1_ && PlayfieldItemInventorySlotComponent))
         {
            addr68:
            §§goto(addr102);
         }
      }
      addr102:
      
      public var itemBackground:BriskImageDynaLib;
      
      public var itemGfx:BriskImageDynaLib;
      
      public var improvementGroup:HGroup;
      
      public var amountGroup:HGroup;
      
      public var improvementSlot1:BriskImageDynaLib;
      
      public var improvementSlot2:BriskImageDynaLib;
      
      public var improvementSlot3:BriskImageDynaLib;
      
      public var residentIcon:BriskImageDynaLib;
      
      public var residentIconGroup:HGroup;
      
      public var purchaseBtn:PurchaseSlotButton;
      
      public var removeBtn:DynamicImageButton;
      
      public var departmentIcon:BriskImageDynaLib;
      
      private var _data:PlayfieldItemInventoryListItemVo;
      
      private var _isDirty:Boolean;
      
      public function PlayfieldItemInventorySlotComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.commitProperties();
            if(!_loc3_)
            {
               §§push(this._data);
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(_loc2_ || _loc1_)
                           {
                              §§pop();
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(this._isDirty);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(§§pop());
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    addr295:
                                    §§push(§§pop());
                                    if(!_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§pop();
                                             if(_loc2_)
                                             {
                                                §§push(this._data);
                                                if(_loc2_)
                                                {
                                                   §§push(§§pop().item);
                                                   if(_loc2_ || _loc3_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      addr701:
                                                      §§push(§§pop());
                                                      if(!_loc3_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc2_)
                                                            {
                                                               addr707:
                                                               §§pop();
                                                               if(_loc2_ || _loc1_)
                                                               {
                                                                  addr715:
                                                                  §§push(Boolean(this.improvementGroup));
                                                                  if(_loc2_)
                                                                  {
                                                                  }
                                                                  addr744:
                                                                  if(§§pop())
                                                                  {
                                                                     if(!(_loc3_ && Boolean(this)))
                                                                     {
                                                                        addr752:
                                                                        this.amountGroup.visible = !this.improvementGroup.visible;
                                                                        if(_loc2_ || _loc3_)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr911:
                                                                     §§push(this._data);
                                                                     if(_loc3_ && _loc2_)
                                                                     {
                                                                     }
                                                                     addr1010:
                                                                     addr1013:
                                                                     addr1012:
                                                                     addr1011:
                                                                     if(§§pop().disabledAlpha < 1)
                                                                     {
                                                                        if(_loc2_)
                                                                        {
                                                                           addr1016:
                                                                           this.alpha = this._data.disabledAlpha;
                                                                        }
                                                                     }
                                                                     §§goto(addr1021);
                                                                  }
                                                                  addr766:
                                                                  §§push(this.residentIcon);
                                                                  if(!(_loc3_ && _loc1_))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc2_ || Boolean(this))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!_loc3_)
                                                                        {
                                                                           addr787:
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc2_)
                                                                              {
                                                                              }
                                                                           }
                                                                           addr799:
                                                                           §§push(§§pop());
                                                                           if(!(_loc3_ && Boolean(this)))
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc3_ && _loc3_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr890:
                                                                              if(§§pop())
                                                                              {
                                                                                 addr881:
                                                                                 if(!(_loc3_ && _loc2_))
                                                                                 {
                                                                                    addr841:
                                                                                    var _loc1_:*;
                                                                                    this.residentIconGroup.includeInLayout = _loc1_ = this._data.item.residentGfx != null;
                                                                                    this.residentIconGroup.visible = _loc1_;
                                                                                    addr1008:
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       addr860:
                                                                                       §§push(this._data);
                                                                                       if(_loc2_ || _loc1_)
                                                                                       {
                                                                                          addr869:
                                                                                          §§push(§§pop().item);
                                                                                          if(_loc3_ && _loc3_)
                                                                                          {
                                                                                          }
                                                                                          addr923:
                                                                                          §§push(§§pop());
                                                                                          if(_loc2_)
                                                                                          {
                                                                                             addr926:
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(_loc2_)
                                                                                                {
                                                                                                   §§goto(addr973);
                                                                                                }
                                                                                                §§goto(addr1016);
                                                                                             }
                                                                                          }
                                                                                          addr1005:
                                                                                          §§pop();
                                                                                          if(_loc3_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr1016);
                                                                                       }
                                                                                       if(§§pop().item.departmentGfx)
                                                                                       {
                                                                                          if(!_loc3_)
                                                                                          {
                                                                                             addr973:
                                                                                             §§push(this.departmentIcon);
                                                                                             if(_loc2_ || _loc3_)
                                                                                             {
                                                                                                addr938:
                                                                                                §§push(this.departmentIcon);
                                                                                                §§push(this._data.item.departmentGfx == null);
                                                                                                if(_loc2_ || _loc3_)
                                                                                                {
                                                                                                   §§push(!§§pop());
                                                                                                }
                                                                                                §§pop().visible = §§pop().includeInLayout = §§pop();
                                                                                                if(_loc2_)
                                                                                                {
                                                                                                   addr962:
                                                                                                   §§push(this._data);
                                                                                                   if(_loc2_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr984:
                                                                                                   §§push(§§pop().slotState == STATE_SLOT_FREE);
                                                                                                   if(_loc2_)
                                                                                                   {
                                                                                                      addr989:
                                                                                                      §§push(§§pop());
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                             §§pop().briskDynaVo = this._data.item.departmentGfx;
                                                                                             if(_loc2_)
                                                                                             {
                                                                                             }
                                                                                             addr1021:
                                                                                             return;
                                                                                             §§push(this.departmentIcon);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr1010);
                                                                                    §§push(this._data);
                                                                                 }
                                                                                 §§push(this.residentIcon);
                                                                              }
                                                                              §§push(this.departmentIcon);
                                                                              if(_loc2_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc2_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr926);
                                                                              }
                                                                              §§goto(addr938);
                                                                           }
                                                                        }
                                                                        addr990:
                                                                        if(§§pop())
                                                                        {
                                                                           if(!(_loc3_ && _loc2_))
                                                                           {
                                                                              §§goto(addr1005);
                                                                           }
                                                                        }
                                                                        §§goto(addr1013);
                                                                     }
                                                                     addr815:
                                                                     §§pop();
                                                                     if(!_loc3_)
                                                                     {
                                                                        §§push(this._data);
                                                                        if(_loc2_ || _loc1_)
                                                                        {
                                                                        }
                                                                        §§goto(addr984);
                                                                     }
                                                                     §§goto(addr860);
                                                                  }
                                                                  §§pop().briskDynaVo = this._data.item.residentGfx;
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§goto(addr890);
                                                                  }
                                                                  §§goto(addr1016);
                                                               }
                                                               addr980:
                                                               §§push(this._data);
                                                               if(!_loc3_)
                                                               {
                                                                  §§goto(addr984);
                                                               }
                                                               §§goto(addr1010);
                                                            }
                                                            §§pop();
                                                            if(!_loc3_)
                                                            {
                                                               addr793:
                                                               §§push(this.residentIconGroup);
                                                               if(_loc2_)
                                                               {
                                                                  §§goto(addr799);
                                                               }
                                                               §§pop();
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               §§goto(addr980);
                                                            }
                                                            §§goto(addr911);
                                                         }
                                                         §§push(§§pop());
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         §§goto(addr990);
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(!_loc3_)
                                                         {
                                                            §§pop();
                                                            if(_loc2_)
                                                            {
                                                               addr729:
                                                               §§push(this._data);
                                                               if(!_loc3_)
                                                               {
                                                                  §§push(§§pop().item);
                                                                  if(_loc2_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc2_ || Boolean(this))
                                                                     {
                                                                     }
                                                                     §§goto(addr815);
                                                                  }
                                                                  §§goto(addr923);
                                                               }
                                                            }
                                                            §§goto(addr793);
                                                         }
                                                      }
                                                      §§goto(addr744);
                                                   }
                                                   addr877:
                                                   if(§§pop().residentGfx)
                                                   {
                                                      if(!_loc3_)
                                                      {
                                                         §§goto(addr881);
                                                      }
                                                      §§goto(addr1016);
                                                   }
                                                   §§goto(addr890);
                                                }
                                                addr920:
                                                §§push(§§pop().item);
                                                if(!_loc3_)
                                                {
                                                   §§goto(addr923);
                                                }
                                                §§goto(addr860);
                                             }
                                             addr575:
                                             §§push(this._data);
                                             if(!_loc3_)
                                             {
                                                §§push(§§pop().item);
                                                if(!_loc3_)
                                                {
                                                   if(§§pop().improvementGfx)
                                                   {
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         addr591:
                                                         §§push(this.improvementSlot1);
                                                         if(_loc2_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                            }
                                                            §§goto(addr911);
                                                         }
                                                         addr660:
                                                         §§pop().briskDynaVo = this._data.item.improvementGfx[0];
                                                         if(!_loc3_)
                                                         {
                                                            addr671:
                                                            this.improvementSlot2.briskDynaVo = this._data.item.improvementGfx[1];
                                                            addr669:
                                                            if(_loc2_)
                                                            {
                                                               addr682:
                                                               this.improvementSlot3.briskDynaVo = this._data.item.improvementGfx[2];
                                                               if(_loc3_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr715);
                                                         }
                                                         §§goto(addr766);
                                                      }
                                                      §§goto(addr860);
                                                   }
                                                   addr691:
                                                   §§push(Boolean(this.amountGroup));
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      §§goto(addr701);
                                                   }
                                                   §§goto(addr715);
                                                }
                                                §§goto(addr877);
                                             }
                                             §§goto(addr860);
                                          }
                                          addr635:
                                          §§pop();
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr715);
                                       }
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             addr332:
                                             this.mouseChildren = true;
                                             if(!_loc3_)
                                             {
                                                §§push(this.removeBtn);
                                                if(!(_loc3_ && _loc1_))
                                                {
                                                   addr346:
                                                   §§pop().removeEventListener(MouseEvent.CLICK,this.handleRemoveInventoryItem);
                                                   if(!_loc3_)
                                                   {
                                                      addr353:
                                                      §§push(this.removeBtn);
                                                      if(!_loc3_)
                                                      {
                                                         §§pop().addEventListener(MouseEvent.CLICK,this.handleRemoveInventoryItem);
                                                         addr441:
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            addr369:
                                                            §§push(this.removeBtn);
                                                         }
                                                         §§push(this.itemGfx);
                                                         if(_loc2_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc2_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               §§goto(addr787);
                                                            }
                                                         }
                                                         §§pop().briskDynaVo = this._data.item.playfieldItemGfxVo;
                                                         addr497:
                                                         if(_loc2_)
                                                         {
                                                            addr511:
                                                            §§push(Boolean(this.improvementGroup));
                                                            if(_loc2_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc2_ || _loc2_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc2_)
                                                                     {
                                                                        addr527:
                                                                        §§pop();
                                                                        if(_loc2_ || _loc1_)
                                                                        {
                                                                           §§push(this._data);
                                                                           if(!_loc3_)
                                                                           {
                                                                              §§push(§§pop().item);
                                                                              if(_loc2_ || Boolean(this))
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc2_ || _loc3_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§goto(addr877);
                                                                           }
                                                                           §§goto(addr860);
                                                                        }
                                                                     }
                                                                  }
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc3_ && _loc1_)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr691);
                                                               }
                                                               addr632:
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§goto(addr635);
                                                                  }
                                                               }
                                                               addr655:
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§goto(addr660);
                                                                     §§push(this.improvementSlot1);
                                                                  }
                                                                  §§goto(addr860);
                                                               }
                                                               §§goto(addr691);
                                                            }
                                                            §§goto(addr911);
                                                         }
                                                         this.improvementGroup.visible = this._data.item.improvementGfx != null;
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         §§goto(addr669);
                                                      }
                                                   }
                                                   §§goto(addr575);
                                                }
                                                §§pop().toolTip = LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.remove");
                                                if(_loc2_ || _loc1_)
                                                {
                                                }
                                                §§goto(addr729);
                                             }
                                             §§goto(addr715);
                                          }
                                          addr467:
                                          §§push(this._data);
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             §§push(§§pop().item);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§push(§§pop());
                                                if(_loc2_ || _loc2_)
                                                {
                                                   addr492:
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_)
                                                      {
                                                         addr495:
                                                         §§goto(addr497);
                                                         §§push(this.itemGfx);
                                                      }
                                                      §§goto(addr1008);
                                                   }
                                                   §§goto(addr511);
                                                }
                                                §§goto(addr655);
                                             }
                                             §§goto(addr877);
                                          }
                                          §§goto(addr920);
                                       }
                                       §§push(this.itemBackground);
                                       if(_loc2_)
                                       {
                                          §§push(§§pop());
                                          if(_loc2_)
                                          {
                                             §§push(§§pop());
                                             if(_loc2_ || Boolean(this))
                                             {
                                                if(§§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop();
                                                      if(_loc2_)
                                                      {
                                                         §§push(this._data);
                                                         if(_loc2_ || Boolean(this))
                                                         {
                                                            §§push(§§pop().item);
                                                            if(_loc2_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc2_ || _loc3_)
                                                               {
                                                               }
                                                               §§goto(addr890);
                                                            }
                                                            §§goto(addr877);
                                                         }
                                                         §§goto(addr869);
                                                      }
                                                      addr617:
                                                      §§push(this.improvementSlot2);
                                                      if(_loc2_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc3_)
                                                         {
                                                            addr624:
                                                            §§push(§§pop());
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§goto(addr632);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr671);
                                                   }
                                                   §§goto(addr701);
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr729);
                                                }
                                                §§goto(addr441);
                                             }
                                          }
                                          §§goto(addr989);
                                       }
                                       addr434:
                                       §§pop().briskDynaVo = this._data.item.bgGfxVo;
                                       if(!_loc3_)
                                       {
                                          §§goto(addr441);
                                       }
                                       §§goto(addr591);
                                    }
                                    addr905:
                                    if(§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§goto(addr793);
                                       }
                                       §§goto(addr869);
                                    }
                                    §§goto(addr926);
                                 }
                                 §§push(§§pop());
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr905);
                                 }
                                 §§goto(addr990);
                              }
                              addr283:
                              §§push(this.removeBtn);
                              if(!_loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§goto(addr295);
                                 }
                                 §§goto(addr707);
                              }
                              §§goto(addr346);
                           }
                           addr459:
                           §§pop();
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr467);
                           }
                           §§goto(addr841);
                        }
                        if(§§pop())
                        {
                           if(!(_loc3_ && _loc1_))
                           {
                              this._isDirty = false;
                              if(!(_loc3_ && _loc2_))
                              {
                                 this.alpha = 1;
                                 if(_loc2_ || _loc2_)
                                 {
                                    this.mouseChildren = false;
                                    if(!_loc3_)
                                    {
                                       §§push(this.purchaseBtn);
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§push(this.purchaseBtn);
                                                if(_loc3_ && _loc2_)
                                                {
                                                }
                                                addr198:
                                                §§push(this._data);
                                                if(_loc2_)
                                                {
                                                   §§push(§§pop().disabledAlpha);
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      §§push(§§pop() == 1);
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§pop().enabled = §§pop();
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            addr256:
                                                            §§push(this.purchaseBtn);
                                                            if(_loc2_)
                                                            {
                                                               §§push(this._data);
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               addr272:
                                                               §§push(§§pop().slotPrice);
                                                            }
                                                            §§pop().showPlus = Boolean(this.purchaseBtn.enabled);
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               addr270:
                                                               §§goto(addr272);
                                                               §§push(this.purchaseBtn);
                                                               §§push(this._data);
                                                            }
                                                            §§goto(addr332);
                                                         }
                                                         §§goto(addr752);
                                                      }
                                                      addr244:
                                                      if(§§pop())
                                                      {
                                                         if(_loc2_ || _loc1_)
                                                         {
                                                            §§pop();
                                                            if(!_loc3_)
                                                            {
                                                               §§goto(addr256);
                                                            }
                                                            §§goto(addr270);
                                                         }
                                                      }
                                                      §§goto(addr256);
                                                   }
                                                   addr273:
                                                   §§pop().price = §§pop();
                                                   if(!_loc3_)
                                                   {
                                                      this.alpha = this._data.disabledAlpha;
                                                      if(_loc2_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr962);
                                                }
                                                §§push(§§pop().slotPrice);
                                                if(_loc2_)
                                                {
                                                   §§push(§§pop() > this._data.currentRCStock);
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr244);
                                                   }
                                                   §§goto(addr256);
                                                }
                                                §§goto(addr273);
                                             }
                                             §§goto(addr353);
                                          }
                                          §§goto(addr283);
                                       }
                                       §§push(PurchaseSlotButton.PURCHASE_BTN_CLICKED);
                                       if(_loc2_)
                                       {
                                          §§pop().removeEventListener(§§pop(),this.handlePurchaseSlot);
                                          if(_loc2_)
                                          {
                                             §§push(this._data);
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§push(§§pop().slotPrice);
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   §§push(-1);
                                                   if(!_loc3_)
                                                   {
                                                      if(§§pop() != §§pop())
                                                      {
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            this.mouseChildren = true;
                                                            if(_loc2_)
                                                            {
                                                               §§push(this.purchaseBtn);
                                                               if(!(_loc3_ && Boolean(this)))
                                                               {
                                                                  §§push(PurchaseSlotButton.PURCHASE_BTN_CLICKED);
                                                               }
                                                               §§goto(addr198);
                                                            }
                                                            §§goto(addr973);
                                                         }
                                                         §§goto(addr495);
                                                      }
                                                      §§goto(addr283);
                                                   }
                                                   §§goto(addr1012);
                                                }
                                                §§goto(addr1011);
                                             }
                                             §§goto(addr860);
                                          }
                                          §§goto(addr353);
                                       }
                                       §§pop().addEventListener(§§pop(),this.handlePurchaseSlot);
                                       if(!_loc3_)
                                       {
                                          §§push(this.purchaseBtn);
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             §§goto(addr198);
                                          }
                                          §§goto(addr256);
                                       }
                                       §§goto(addr369);
                                    }
                                    §§goto(addr841);
                                 }
                              }
                              §§goto(addr881);
                           }
                        }
                        §§goto(addr911);
                     }
                     if(§§pop())
                     {
                        if(_loc2_ || _loc1_)
                        {
                           §§goto(addr459);
                        }
                        §§goto(addr527);
                     }
                     §§goto(addr492);
                  }
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              §§goto(addr617);
                           }
                           §§goto(addr841);
                        }
                        §§goto(addr632);
                     }
                     §§goto(addr624);
                  }
                  §§goto(addr632);
               }
               §§push(§§pop().item);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§goto(addr890);
                  }
                  §§goto(addr989);
               }
               §§goto(addr860);
            }
            §§goto(addr434);
            §§push(this.itemBackground);
         }
         §§push(this.improvementSlot3);
         if(_loc2_ || _loc1_)
         {
            §§push(§§pop());
            if(_loc2_ || _loc2_)
            {
               §§goto(addr632);
            }
            §§goto(addr890);
         }
         §§goto(addr682);
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(param1);
            if(!_loc4_)
            {
               §§push("over");
               if(_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc3_ || Boolean(this))
                     {
                        addr52:
                        if(!§§pop())
                        {
                           if(_loc4_)
                           {
                           }
                           addr70:
                           §§pop();
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(param1);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr86:
                                 §§push("normal");
                                 if(!_loc4_)
                                 {
                                    addr89:
                                    §§push(§§pop() == §§pop());
                                    if(_loc3_)
                                    {
                                       §§goto(addr93);
                                    }
                                    addr96:
                                    §§pop();
                                    if(_loc3_ || param2)
                                    {
                                       §§push(param1);
                                    }
                                 }
                              }
                           }
                        }
                        §§push(§§pop());
                        if(_loc4_)
                        {
                        }
                        addr93:
                        §§goto(addr92);
                     }
                     if(!§§pop())
                     {
                        if(_loc3_ || param2)
                        {
                           §§goto(addr70);
                        }
                     }
                     addr92:
                     if(!§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr114);
                  }
                  §§pop();
                  if(!_loc4_)
                  {
                     §§push(param1);
                     if(_loc3_)
                     {
                        §§push("selected");
                        if(!_loc4_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc3_ || Boolean(this))
                           {
                              §§goto(addr52);
                           }
                           §§goto(addr96);
                        }
                        §§goto(addr89);
                     }
                     §§goto(addr86);
                  }
                  §§goto(addr122);
               }
               addr113:
               addr114:
               if(§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr122:
                     if(this.skin)
                     {
                        if(_loc3_ || param2)
                        {
                        }
                     }
                  }
               }
               return;
               §§push(§§pop() == §§pop());
            }
            §§goto(addr113);
            §§push("overSelected");
         }
         this.skin.setCurrentState(param1);
         §§goto(addr93);
      }
      
      private function handleRemoveInventoryItem(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(_loc3_)
            {
               dispatchEvent(new PlayfieldItemInventoryEvent(PlayfieldItemInventoryEvent.DELETE_INVENTORY_ITEM,true,this._data));
            }
         }
      }
      
      private function handlePurchaseSlot(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            param1.stopPropagation();
            if(!_loc2_)
            {
               §§push(this.purchaseBtn);
               if(_loc3_ || _loc2_)
               {
                  if(§§pop())
                  {
                     addr70:
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(this.purchaseBtn);
                     }
                     dispatchEvent(new PlayfieldItemInventoryEvent(PlayfieldItemInventoryEvent.PURCHASE_INVENTORY_SLOT,true,this._data));
                  }
               }
               §§pop().removeEventListener(PurchaseSlotButton.PURCHASE_BTN_CLICKED,this.handlePurchaseSlot);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr70);
               }
            }
         }
      }
      
      public function set data(param1:PlayfieldItemInventoryListItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc2_)
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                     this._isDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
                  this.determineSkin();
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         invalidateProperties();
         addr63:
      }
      
      private function determineSkin() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this._data.slotState;
         if(!_loc2_)
         {
            §§push(STATE_SLOT_FREE);
            if(!(_loc2_ && _loc3_))
            {
               §§push(_loc1_);
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ || _loc2_))
                     {
                        addr161:
                        §§push(2);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(STATE_SLOT_OCCUPIED);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(_loc1_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc2_)
                              {
                                 §§push(1);
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§goto(addr161);
                              }
                           }
                           else
                           {
                              §§push(STATE_SLOT_PURCHASABLE);
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                        addr146:
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr161);
                           }
                        }
                        else
                        {
                           §§push(STATE_SLOT_LOCKED);
                        }
                        addr168:
                        §§push(3);
                        if(_loc3_)
                        {
                        }
                     }
                     §§push(_loc1_);
                  }
                  §§goto(addr176);
               }
               §§goto(addr167);
            }
            §§push(_loc1_);
            if(!_loc2_)
            {
               §§goto(addr146);
            }
            addr167:
            if(§§pop() === §§pop())
            {
               §§goto(addr168);
            }
            else
            {
               §§push(4);
            }
            §§goto(addr176);
         }
         §§push(0);
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         addr176:
         switch(§§pop())
         {
            case 0:
               setStyle("skinClass",PlayfieldItemInventoryFreeSlotSkin);
               if(_loc2_ && _loc3_)
               {
               }
               break;
            case 1:
               setStyle("skinClass",PlayfieldItemInventoryOccupiedSlotSkin);
               if(_loc2_)
               {
               }
               break;
            case 2:
               setStyle("skinClass",PlayfieldItemInventoryPurchaseSlotSkin);
               if(!_loc2_)
               {
                  break;
               }
               addr51:
               break;
            case 3:
               setStyle("skinClass",PlayfieldItemInventoryLockedSlotSkin);
               if(!_loc2_)
               {
                  §§goto(addr51);
               }
               break;
            default:
               setStyle("skinClass",PlayfieldItemInventoryFreeSlotSkin);
               if(_loc3_ || Boolean(this))
               {
                  break;
               }
         }
      }
      
      public function get data() : PlayfieldItemInventoryListItemVo
      {
         return this._data;
      }
      
      override public function get measuredWidth() : Number
      {
         return MEASURED_WIDTH;
      }
   }
}

