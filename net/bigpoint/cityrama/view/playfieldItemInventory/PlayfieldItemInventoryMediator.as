package net.bigpoint.cityrama.view.playfieldItemInventory
{
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerConfigElementCategory;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.baseView.emergency.EmergencyProxy;
   import net.bigpoint.cityrama.model.inventory.PlayfieldItemInventoryViewProxy;
   import net.bigpoint.cityrama.model.inventory.vo.InventoryPlayfieldItemVo;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryListItemVo;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryViewVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.application.ApplicationMediator;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventoryView;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.events.PlayfieldItemInventoryEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PlayfieldItemInventoryMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "PlayfieldItemInventoryMediator";
      
      private static const LINE_ID_0:uint = 0;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "PlayfieldItemInventoryMediator";
         if(!(_loc2_ && _loc2_))
         {
            LINE_ID_0 = 0;
         }
      }
      
      private var _data:PlayfieldItemInventoryViewVo;
      
      private var _pIIVP:PlayfieldItemInventoryViewProxy;
      
      private var _lSP:LocalStorageProxy;
      
      private var _eP:EmergencyProxy;
      
      private var _currentCursorItem:InventoryPlayfieldItemVo;
      
      private var _currentSelectedSlotIndex:int = -1;
      
      public function PlayfieldItemInventoryMediator(param1:PlayfieldItemInventoryView)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.onRegister();
            if(!(_loc2_ && _loc2_))
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr71);
            }
         }
         this.setData();
         if(_loc1_)
         {
            §§goto(addr71);
         }
         addr71:
         this.addListener();
      }
      
      private function setData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._data = this.viewProxy.playfieldItemInventoryViewVo;
            if(_loc1_)
            {
               this._data.preselectedIndex = this._currentSelectedSlotIndex;
               if(_loc1_ || Boolean(this))
               {
               }
            }
            this.component.data = this._data;
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§push(PlayfieldItemInventoryView.EVENT_ALL_DESELECTED);
               if(_loc1_ || _loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.handleAllDeselected);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(this.component);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(PlayfieldItemInventoryView.EVENT_MINIMIZED_CHANGED);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop().addEventListener(§§pop(),this.handleInventoryMinimizedChanged);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.component);
                              if(!_loc2_)
                              {
                                 §§push(PlayfieldItemInventoryEvent.PURCHASE_INVENTORY_SLOT);
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§pop().addEventListener(§§pop(),this.handlePurchaseSlot);
                                    if(!_loc2_)
                                    {
                                       §§push(this.component);
                                       if(!_loc2_)
                                       {
                                          §§push(PlayfieldItemInventoryEvent.DELETE_INVENTORY_ITEM);
                                          if(_loc1_ || _loc2_)
                                          {
                                          }
                                       }
                                    }
                                    addr114:
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                    }
                                    addr179:
                                    §§pop().addEventListener(PlayfieldItemInventoryEvent.INVENTORY_SELECTION_CHANGED,this.handleInventoryItemSelected);
                                    addr177:
                                 }
                                 addr135:
                                 §§pop().addEventListener(§§pop(),this.handleSlotOver);
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(this.component);
                                    if(_loc2_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr177);
                                 }
                              }
                              §§push(PlayfieldItemInventoryEvent.INVENTORY_ITEM_OUT);
                              if(_loc1_)
                              {
                              }
                              §§goto(addr179);
                           }
                           addr175:
                           §§goto(addr179);
                           §§push(this.component);
                        }
                        §§pop().addEventListener(§§pop(),this.handleDeleteItemFromInventory);
                        if(!_loc2_)
                        {
                           §§goto(addr114);
                        }
                        §§goto(addr175);
                     }
                     addr131:
                     §§push(PlayfieldItemInventoryEvent.INVENTORY_ITEM_OVER);
                     if(_loc1_)
                     {
                        §§goto(addr135);
                     }
                     §§goto(addr114);
                  }
               }
               §§pop().addEventListener(§§pop(),this.handleSlotOut);
               if(_loc1_)
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§goto(addr131);
                  }
                  §§goto(addr114);
               }
               §§goto(addr175);
            }
            §§push(PlayfieldItemInventoryEvent.INVENTORY_ITEM_CLICK);
            if(_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.handleSlotClick);
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr175);
               }
            }
            §§goto(addr114);
         }
      }
      
      private function handleInventoryMinimizedChanged(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(_loc2_ || _loc2_)
            {
            }
            addr49:
            this.localStorageProxy.flush();
            addr50:
            return;
            addr47:
         }
         §§push(this.localStorageProxy);
         if(!(_loc3_ && _loc3_))
         {
            §§pop().userdata.inventoryMinimised = this.component.inventoryMinimized;
            if(_loc2_)
            {
               §§goto(addr47);
            }
            §§goto(addr50);
         }
         §§goto(addr49);
      }
      
      private function handleInventoryItemSelected(param1:PlayfieldItemInventoryEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(param1.listItemVo);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  this._currentSelectedSlotIndex = param1.selectedIndex;
                  addr28:
                  if(!(_loc3_ && _loc3_))
                  {
                     this.viewProxy.currentSelectedInventoryItem = param1.listItemVo;
                     if(!(_loc3_ && _loc3_))
                     {
                        this.addItemAtCursorToData(param1.listItemVo.item);
                        if(_loc2_)
                        {
                        }
                     }
                     addr72:
                     sendNotification(ApplicationNotificationConstants.INVENTORY_ITEM_SELECTED_FOR_MOVE,param1.listItemVo.item);
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr24);
         }
         addr24:
         if(§§pop().item)
         {
            if(!_loc3_)
            {
               §§goto(addr28);
            }
            §§goto(addr72);
         }
         addr79:
         param1.listItemVo;
      }
      
      private function addItemAtCursorToData(param1:InventoryPlayfieldItemVo) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PlayfieldItemInventoryListItemVo = null;
         if(!_loc5_)
         {
            this._currentCursorItem = param1;
         }
         for each(_loc2_ in this._data.allListItems)
         {
            if(_loc6_)
            {
               _loc2_.itemAtCursor = param1;
            }
         }
      }
      
      private function handleSlotOver(param1:PlayfieldItemInventoryEvent) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc5_:* = null;
         if(_loc7_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Point = param1.target.localToGlobal(new Point());
         if(_loc7_ || Boolean(this))
         {
            _loc2_.x += param1.target.width / 2;
         }
         var _loc3_:* = "";
         var _loc4_:* = "";
         if(_loc7_)
         {
            §§push(param1.listItemVo);
            if(!_loc6_)
            {
               §§push(§§pop().slotState);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_LOCKED);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§push(LocaUtils);
                           §§push("rcl.playfielditems.name");
                           §§push("rcl.playfielditems.name.");
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(§§pop() + param1.listItemVo.item.itemLocaleId);
                              if(_loc7_)
                              {
                              }
                              addr99:
                              §§push(§§pop().getString(§§pop(),§§pop()));
                              if(_loc7_ || Boolean(param1))
                              {
                                 §§push(§§pop());
                                 if(!_loc6_)
                                 {
                                    _loc3_ = §§pop();
                                    if(!_loc6_)
                                    {
                                       §§push(AbstractUIInfolayerContentVo.HEADER_ICON_ALERT);
                                       if(!_loc6_)
                                       {
                                          §§push(§§pop());
                                          if(!(_loc6_ && Boolean(_loc3_)))
                                          {
                                             _loc5_ = §§pop();
                                             if(_loc7_)
                                             {
                                             }
                                             addr414:
                                             §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.occupied.own"));
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                                §§push(§§pop());
                                                if(_loc7_)
                                                {
                                                   _loc4_ = §§pop();
                                                   if(_loc7_ || Boolean(param1))
                                                   {
                                                      addr503:
                                                      this.showTextInfoLayer(_loc3_,_loc4_,_loc2_,_loc5_);
                                                      if(_loc7_ || Boolean(_loc2_))
                                                      {
                                                         addr553:
                                                         addr516:
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr769:
                                                   }
                                                }
                                                else
                                                {
                                                   addr656:
                                                   §§push(InventoryPlayfieldItemVo.BLOCKED_CONSTRUCTION);
                                                   if(_loc7_)
                                                   {
                                                      addr660:
                                                      if(§§pop() == §§pop())
                                                      {
                                                         if(!(_loc6_ && Boolean(_loc3_)))
                                                         {
                                                            addr668:
                                                            §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.blocked.construction"));
                                                            if(_loc7_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                            addr829:
                                                            _loc3_ = §§pop();
                                                            if(_loc7_)
                                                            {
                                                               addr851:
                                                               §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.freeSlot.select"));
                                                               if(!(_loc6_ && Boolean(param1)))
                                                               {
                                                                  addr850:
                                                                  §§push(§§pop());
                                                               }
                                                               _loc4_ = §§pop();
                                                               if(!_loc6_)
                                                               {
                                                                  addr854:
                                                                  this.showTextInfoLayer(_loc3_,_loc4_,_loc2_,_loc5_);
                                                               }
                                                            }
                                                         }
                                                         addr740:
                                                         §§goto(addr769);
                                                      }
                                                      else
                                                      {
                                                         §§push(param1.listItemVo);
                                                         if(_loc6_ && Boolean(this))
                                                         {
                                                         }
                                                         addr743:
                                                         §§push(§§pop().itemAtCursor.blockedReason);
                                                         if(_loc7_)
                                                         {
                                                            addr747:
                                                            if(§§pop() == InventoryPlayfieldItemVo.BLOCKED_TYPE)
                                                            {
                                                               if(_loc7_)
                                                               {
                                                                  §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.blocked.general"));
                                                                  if(!_loc7_)
                                                                  {
                                                                     addr821:
                                                                     §§push(§§pop());
                                                                     if(!(_loc6_ && Boolean(this)))
                                                                     {
                                                                        §§goto(addr829);
                                                                     }
                                                                     §§goto(addr850);
                                                                  }
                                                               }
                                                               §§goto(addr851);
                                                            }
                                                            §§goto(addr769);
                                                         }
                                                      }
                                                      addr758:
                                                      §§push(§§pop());
                                                      if(!(_loc6_ && Boolean(_loc3_)))
                                                      {
                                                         _loc4_ = §§pop();
                                                         if(!_loc6_)
                                                         {
                                                            §§goto(addr769);
                                                         }
                                                         else
                                                         {
                                                            addr792:
                                                            §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.freeSlot.add"));
                                                            if(_loc7_ || Boolean(param1))
                                                            {
                                                            }
                                                            addr806:
                                                            _loc4_ = §§pop();
                                                            if(_loc6_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr854);
                                                      }
                                                      §§push(§§pop());
                                                      if(_loc7_)
                                                      {
                                                         §§goto(addr806);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr851);
                                                      }
                                                   }
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(_loc7_ || Boolean(_loc2_))
                                                      {
                                                         addr718:
                                                         §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.blocked.emergency"));
                                                         if(_loc6_)
                                                         {
                                                         }
                                                         addr732:
                                                         _loc4_ = §§pop();
                                                         if(!(_loc7_ || Boolean(_loc3_)))
                                                         {
                                                            §§goto(addr851);
                                                         }
                                                      }
                                                      §§goto(addr740);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr743);
                                                      §§push(param1.listItemVo);
                                                   }
                                                   §§goto(addr758);
                                                }
                                             }
                                             else
                                             {
                                                addr784:
                                                _loc3_ = §§pop();
                                                if(_loc7_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr792);
                                                }
                                             }
                                             addr809:
                                             §§goto(addr854);
                                          }
                                          addr724:
                                          §§push(§§pop());
                                          if(!(_loc6_ && Boolean(param1)))
                                          {
                                             §§goto(addr732);
                                          }
                                          else
                                          {
                                             §§goto(addr747);
                                          }
                                       }
                                       addr478:
                                       _loc3_ = §§pop();
                                       if(!_loc6_)
                                       {
                                          §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.occupied"));
                                          if(_loc7_ || Boolean(_loc2_))
                                          {
                                             addr492:
                                             §§push(§§pop());
                                             if(!_loc6_)
                                             {
                                                addr495:
                                                _loc4_ = §§pop();
                                                if(!(_loc6_ && Boolean(param1)))
                                                {
                                                   §§goto(addr503);
                                                }
                                                else
                                                {
                                                   §§goto(addr769);
                                                }
                                             }
                                             else
                                             {
                                                addr776:
                                                §§push(§§pop());
                                                if(_loc7_ || Boolean(this))
                                                {
                                                   §§goto(addr784);
                                                }
                                                else
                                                {
                                                   §§goto(addr821);
                                                }
                                             }
                                          }
                                          §§goto(addr850);
                                       }
                                    }
                                    else
                                    {
                                       addr328:
                                    }
                                    §§goto(addr860);
                                 }
                                 addr158:
                                 _loc4_ = §§pop();
                                 if(!(_loc6_ && Boolean(this)))
                                 {
                                    §§goto(addr184);
                                 }
                                 else
                                 {
                                    addr626:
                                    §§push(AbstractUIInfolayerContentVo.HEADER_ICON_ALERT);
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       addr635:
                                       §§push(§§pop());
                                       if(!_loc6_)
                                       {
                                          addr638:
                                          _loc5_ = §§pop();
                                          if(_loc7_)
                                          {
                                             addr641:
                                             §§push(param1.listItemVo);
                                             if(_loc7_)
                                             {
                                                addr645:
                                                §§push(§§pop().itemAtCursor);
                                                if(_loc7_)
                                                {
                                                   addr648:
                                                   §§push(§§pop().blockedReason);
                                                   if(_loc7_ || Boolean(_loc2_))
                                                   {
                                                      §§goto(addr656);
                                                   }
                                                   §§goto(addr747);
                                                }
                                                §§goto(addr743);
                                             }
                                          }
                                          §§goto(addr851);
                                       }
                                       §§goto(addr821);
                                    }
                                 }
                                 §§goto(addr850);
                              }
                              §§push(§§pop());
                              if(_loc7_)
                              {
                              }
                              §§goto(addr850);
                           }
                           §§goto(addr99);
                           §§push(§§pop() + ".capital");
                        }
                        §§push(param1.listItemVo);
                        if(!_loc6_)
                        {
                           §§push(§§pop().itemAtCursor);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              if(§§pop() == null)
                              {
                                 if(!_loc6_)
                                 {
                                    §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.playfieldRestricted"));
                                    if(_loc7_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                       if(!_loc6_)
                                       {
                                          §§goto(addr158);
                                       }
                                       §§goto(addr99);
                                    }
                                    else
                                    {
                                       addr618:
                                       _loc3_ = §§pop();
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          §§goto(addr626);
                                       }
                                    }
                                    §§goto(addr668);
                                 }
                                 else
                                 {
                                    addr373:
                                    §§push(param1.listItemVo);
                                    if(!_loc6_)
                                    {
                                       §§push(§§pop().itemAtCursor);
                                       if(_loc7_ || Boolean(_loc3_))
                                       {
                                          addr385:
                                          if(§§pop() == param1.listItemVo.item)
                                          {
                                             if(_loc6_)
                                             {
                                             }
                                             §§goto(addr553);
                                          }
                                          else
                                          {
                                             §§push(AbstractUIInfolayerContentVo.HEADER_ICON_ALERT);
                                             if(!_loc6_)
                                             {
                                                §§push(§§pop());
                                                if(_loc7_ || Boolean(_loc2_))
                                                {
                                                   _loc5_ = §§pop();
                                                   if(_loc7_ || Boolean(this))
                                                   {
                                                      §§goto(addr464);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr668);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr850);
                                       }
                                       §§goto(addr648);
                                    }
                                    else
                                    {
                                       addr558:
                                       §§push(§§pop().slotState);
                                       if(_loc7_)
                                       {
                                          §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_FREE);
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr660);
                                       }
                                    }
                                 }
                                 §§goto(addr724);
                              }
                              else
                              {
                                 §§push(LocaUtils.getString("rcl.guiinfolayer.inventory"," rcl.guiinfolayer.inventory.text.occupied"));
                                 if(!_loc6_)
                                 {
                                    §§push(§§pop());
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       _loc4_ = §§pop();
                                       if(_loc7_)
                                       {
                                          addr184:
                                          this.showTextInfoLayer(_loc3_,_loc4_,_loc2_,_loc5_);
                                          if(_loc6_ && Boolean(_loc3_))
                                          {
                                             addr464:
                                             §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.header.occupied.capital"));
                                             if(!_loc6_)
                                             {
                                                §§push(§§pop());
                                                if(_loc7_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr478);
                                                }
                                                else
                                                {
                                                   §§goto(addr758);
                                                }
                                             }
                                             §§goto(addr851);
                                          }
                                          §§goto(addr860);
                                       }
                                       §§goto(addr809);
                                    }
                                    §§goto(addr776);
                                 }
                                 else
                                 {
                                    addr341:
                                    §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_OCCUPIED);
                                    if(!(_loc6_ && Boolean(this)))
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc7_)
                                          {
                                             §§push(param1.listItemVo);
                                             if(_loc7_ || Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr743);
                                          }
                                          §§goto(addr516);
                                       }
                                       else
                                       {
                                          §§push(param1.listItemVo);
                                          if(_loc7_)
                                          {
                                             §§goto(addr558);
                                          }
                                       }
                                       §§goto(addr645);
                                    }
                                 }
                                 §§goto(addr660);
                              }
                           }
                           addr365:
                           if(§§pop())
                           {
                              if(!(_loc6_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr373);
                              }
                              §§goto(addr626);
                           }
                           else
                           {
                              sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                                 "type":ServerConfigElementCategory.PLAYFIELD_ITEM_PERMISSION,
                                 "cid":param1.listItemVo.item.configItem.id,
                                 "lineId":LINE_ID_0,
                                 "pt":_loc2_,
                                 "bDTO":param1.listItemVo.item.buildingDTO,
                                 "dVo":param1.listItemVo.item.decorationVo
                              },NAME);
                              if(_loc7_ || Boolean(_loc2_))
                              {
                                 §§goto(addr553);
                              }
                              §§goto(addr860);
                           }
                           §§goto(addr732);
                        }
                        addr362:
                        §§push(§§pop().itemAtCursor);
                        if(_loc7_)
                        {
                           §§goto(addr365);
                        }
                        §§goto(addr385);
                     }
                     else
                     {
                        §§push(param1.listItemVo);
                        if(_loc7_)
                        {
                           §§push(§§pop().slotState);
                           if(_loc7_)
                           {
                              §§push(PlayfieldItemInventorySlotComponent.STATE_SLOT_PURCHASABLE);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc7_)
                                    {
                                       §§push(param1.listItemVo);
                                       if(!_loc6_)
                                       {
                                          §§push(§§pop().purchaseSlotEnabled);
                                          if(!_loc6_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc6_ && Boolean(_loc2_)))
                                                {
                                                   §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.header.extraSlot"));
                                                   if(_loc7_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc7_ || Boolean(_loc2_))
                                                      {
                                                         _loc3_ = §§pop();
                                                         if(_loc7_)
                                                         {
                                                            §§push(param1.listItemVo);
                                                            if(!(_loc6_ && Boolean(this)))
                                                            {
                                                               if(§§pop().slotPrice > this._data.realCurrencyStock)
                                                               {
                                                                  if(_loc7_)
                                                                  {
                                                                     §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.extraSlot.noRC"));
                                                                     if(!(_loc6_ && Boolean(_loc2_)))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!(_loc6_ && Boolean(_loc3_)))
                                                                        {
                                                                           _loc4_ = §§pop();
                                                                           if(_loc6_ && Boolean(this))
                                                                           {
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr492);
                                                                        }
                                                                        §§goto(addr851);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr618);
                                                                     }
                                                                  }
                                                                  §§goto(addr553);
                                                               }
                                                               else
                                                               {
                                                                  §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.extraSlot.affordable"));
                                                                  if(!_loc6_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!(_loc7_ || Boolean(_loc3_)))
                                                                     {
                                                                        §§goto(addr635);
                                                                     }
                                                                     §§goto(addr821);
                                                                  }
                                                               }
                                                               §§goto(addr638);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr558);
                                                            }
                                                         }
                                                         §§goto(addr365);
                                                      }
                                                      §§goto(addr495);
                                                   }
                                                   §§goto(addr668);
                                                }
                                                §§goto(addr809);
                                             }
                                             §§goto(addr328);
                                          }
                                          addr591:
                                          if(§§pop())
                                          {
                                             if(!(_loc6_ && Boolean(_loc2_)))
                                             {
                                                §§goto(addr365);
                                             }
                                             §§goto(addr792);
                                          }
                                          else
                                          {
                                             §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.header.freeSlot.capital"));
                                             if(!_loc6_)
                                             {
                                                §§goto(addr776);
                                             }
                                          }
                                          §§goto(addr821);
                                       }
                                       else
                                       {
                                          §§goto(addr362);
                                       }
                                    }
                                    §§goto(addr315);
                                 }
                                 else
                                 {
                                    §§push(param1.listItemVo);
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       §§push(§§pop().slotState);
                                       if(_loc7_)
                                       {
                                          §§goto(addr341);
                                       }
                                       §§goto(addr821);
                                    }
                                 }
                                 addr587:
                                 §§push(§§pop().itemAtCursor);
                                 if(!_loc6_)
                                 {
                                    §§goto(addr591);
                                    §§push(§§pop().isBlocked);
                                 }
                                 §§goto(addr743);
                              }
                              §§goto(addr747);
                           }
                           _loc4_ = §§pop();
                           if(_loc7_)
                           {
                              addr315:
                              this.showTextInfoLayer(_loc3_,_loc4_,_loc2_,_loc5_);
                              if(_loc7_ || Boolean(_loc2_))
                              {
                                 §§goto(addr328);
                              }
                              else
                              {
                                 §§goto(addr792);
                              }
                           }
                           else
                           {
                              §§goto(addr414);
                           }
                           §§goto(addr414);
                        }
                     }
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!_loc6_)
                     {
                        §§push(param1.listItemVo);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop().itemAtCursor);
                           if(_loc7_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc6_)
                                 {
                                    §§push(param1.listItemVo);
                                    if(_loc7_)
                                    {
                                       §§goto(addr587);
                                    }
                                 }
                                 §§goto(addr718);
                              }
                              else
                              {
                                 §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.header.freeSlot.capital"));
                                 if(_loc7_ || Boolean(this))
                                 {
                                    §§goto(addr821);
                                 }
                              }
                              §§goto(addr851);
                           }
                        }
                        §§goto(addr743);
                     }
                     §§goto(addr851);
                  }
                  §§goto(addr860);
               }
               _loc4_ = §§pop();
               if(!_loc6_)
               {
                  §§goto(addr769);
               }
               else
               {
                  §§goto(addr718);
               }
            }
            addr695:
            §§push(§§pop().itemAtCursor);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop().blockedReason);
               if(!_loc6_)
               {
                  §§push(InventoryPlayfieldItemVo.BLOCKED_EMERGENCY);
                  if(_loc7_)
                  {
                     §§goto(addr656);
                  }
                  §§goto(addr747);
               }
               §§goto(addr792);
            }
            §§goto(addr743);
         }
         §§push(LocaUtils);
         §§push("rcl.playfielditems.name");
         §§push("rcl.playfielditems.name.");
         if(_loc7_)
         {
            §§push(§§pop() + param1.listItemVo.item.itemLocaleId);
            if(_loc7_)
            {
               §§push(§§pop() + ".capital");
            }
         }
         §§push(§§pop().getString(§§pop(),§§pop()));
         if(_loc7_)
         {
            §§push(§§pop());
            if(_loc7_)
            {
               _loc3_ = §§pop();
               if(!_loc6_)
               {
                  §§goto(addr414);
               }
               else
               {
                  §§goto(addr641);
               }
            }
            §§goto(addr656);
         }
         else
         {
            §§goto(addr638);
         }
      }
      
      private function showTextInfoLayer(param1:String, param2:String, param3:Point, param4:String) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc5_:SimpleTextUiInfolayerContentVo = null;
         if(_loc6_ || Boolean(this))
         {
            §§push(param1);
            if(_loc6_)
            {
               addr63:
               §§push("");
               if(_loc6_)
               {
                  addr83:
                  §§push(§§pop() == §§pop());
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(!§§pop());
                     if(!_loc7_)
                     {
                        §§push(§§pop());
                        if(!_loc7_)
                        {
                           if(§§pop())
                           {
                              §§goto(addr95);
                           }
                        }
                        §§goto(addr75);
                     }
                     addr74:
                     addr75:
                     if(§§pop())
                     {
                        if(_loc6_ || Boolean(this))
                        {
                        }
                     }
                     addr95:
                     if(_loc6_)
                     {
                        §§pop();
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(param2);
                        }
                     }
                     if(!§§pop())
                     {
                     }
                     return;
                     §§push(§§pop());
                  }
                  §§pop();
                  if(_loc6_)
                  {
                     §§goto(addr95);
                     §§push(Boolean(param3));
                  }
               }
               §§push(§§pop() == §§pop());
               if(!_loc7_)
               {
                  §§push(!§§pop());
                  if(_loc6_ || Boolean(this))
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr74);
            }
            §§goto(addr63);
            §§push("");
         }
         _loc5_ = new SimpleTextUiInfolayerContentVo(LINE_ID_0,param3,param2,param1,param4);
         if(!_loc7_)
         {
            sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc5_,this.getMediatorName());
         }
         §§goto(addr95);
      }
      
      private function handleSlotOut(param1:PlayfieldItemInventoryEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function handleSlotClick(param1:PlayfieldItemInventoryEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(param1.listItemVo);
            if(_loc3_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           if(_loc3_ || _loc2_)
                           {
                              §§push(param1.listItemVo);
                              if(_loc3_ || Boolean(this))
                              {
                              }
                              addr69:
                              §§push(§§pop().itemAtCursor);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(§§pop());
                                 if(_loc3_ || Boolean(param1))
                                 {
                                    §§push(§§pop());
                                    if(_loc3_ || Boolean(param1))
                                    {
                                       addr131:
                                       if(§§pop())
                                       {
                                          if(_loc2_ && Boolean(this))
                                          {
                                          }
                                          addr163:
                                          §§push(§§pop());
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                             sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_MOVE_PLAYFIELDITEM_TO_INVENTORY,param1.listItemVo.itemAtCursor.itemId);
                                             if(_loc2_ && Boolean(param1))
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr159:
                                          §§push(param1.listItemVo.itemAtCursor);
                                       }
                                       §§goto(addr182);
                                    }
                                 }
                                 addr167:
                                 §§pop();
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§push(§§pop());
                              if(_loc3_)
                              {
                                 §§goto(addr163);
                              }
                              §§goto(addr174);
                           }
                           addr173:
                           addr174:
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                           }
                           addr182:
                           return;
                           §§push(Boolean(this.viewProxy.currentSelectedInventoryItem));
                        }
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(this.viewProxy);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(§§pop().currentSelectedInventoryItem);
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(!§§pop());
                                 if(_loc3_)
                                 {
                                    §§goto(addr131);
                                 }
                                 §§goto(addr167);
                              }
                           }
                           §§goto(addr173);
                        }
                        §§goto(addr131);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr167);
                     }
                  }
                  §§goto(addr174);
               }
               addr57:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(param1.listItemVo);
                     if(_loc3_ || Boolean(param1))
                     {
                        §§goto(addr69);
                     }
                     §§goto(addr159);
                  }
               }
               §§goto(addr131);
            }
            §§push(§§pop().slotState == PlayfieldItemInventorySlotComponent.STATE_SLOT_FREE);
            if(!_loc2_)
            {
               §§goto(addr57);
            }
            §§goto(addr163);
         }
         sendNotification(ApplicationNotificationConstants.INVENTORY_ITEM_DESELECTED_FOR_MOVE,true);
         §§goto(addr131);
      }
      
      private function handleDeleteItemFromInventory(param1:PlayfieldItemInventoryEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1.listItemVo)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr27);
         }
         sendNotification(MiniLayerConstants.OPEN_MINI_REMOVE_INVENTORY_ITEM,param1.listItemVo);
         addr27:
      }
      
      private function handlePurchaseSlot(param1:PlayfieldItemInventoryEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(_loc2_ || Boolean(param1))
            {
               §§push(param1.listItemVo);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(param1.listItemVo);
                        if(!_loc3_)
                        {
                           §§push(§§pop().slotPrice);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              if(§§pop() <= this._data.realCurrencyStock)
                              {
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                                 addr85:
                                 StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
                                 if(_loc2_)
                                 {
                                 }
                              }
                              else
                              {
                                 sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                              }
                           }
                           addr69:
                           if(§§pop() != -1)
                           {
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr85);
                              }
                              addr128:
                              if(Boolean(this.viewProxy.currentSelectedInventoryItem))
                              {
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    sendNotification(ApplicationNotificationConstants.INVENTORY_ITEM_DESELECTED_FOR_MOVE,false);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                           §§goto(addr85);
                        }
                     }
                     §§push(param1.listItemVo);
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr107:
                     §§push(Boolean(§§pop().itemAtCursor));
                     if(!(_loc3_ && _loc3_))
                     {
                        if(§§pop())
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              §§pop();
                              if(_loc2_)
                              {
                                 §§goto(addr128);
                              }
                           }
                        }
                     }
                     §§goto(addr128);
                  }
                  return;
               }
               §§goto(addr69);
               §§push(§§pop().configBagId);
            }
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_EXPAND_INVENTORY_BAG,param1.listItemVo.configBagId);
         if(_loc2_ || Boolean(param1))
         {
            §§goto(addr107);
            §§push(param1.listItemVo);
         }
         §§goto(addr128);
      }
      
      private function handleAllDeselected(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.resetSelectedIndex();
            if(!(_loc2_ && _loc2_))
            {
               sendNotification(ApplicationNotificationConstants.INVENTORY_ITEM_DESELECTED_FOR_MOVE,true);
               if(_loc3_)
               {
               }
            }
            sendNotification(ApplicationNotificationConstants.FIELD_ITEM_DESELECTED_FOR_MOVE);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_PLAYFIELDITEMS_CHANGED,ApplicationNotificationConstants.INVENTORY_BAGS_CHANGED,ApplicationNotificationConstants.FIELD_ITEM_SELECTED_FOR_MOVE,ApplicationNotificationConstants.ITEM_DESELECTED_FOR_MOVE,ApplicationNotificationConstants.EMERGENCY_RUNNING_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:InventoryPlayfieldItemVo = null;
         var _loc3_:* = param1.getName();
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(ApplicationNotificationConstants.INVENTORY_PLAYFIELDITEMS_CHANGED);
            if(_loc4_ || Boolean(this))
            {
               §§push(_loc3_);
               if(_loc4_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(0);
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                     else
                     {
                        addr271:
                        §§push(3);
                        if(_loc5_)
                        {
                           addr287:
                        }
                     }
                     addr274:
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INVENTORY_BAGS_CHANGED);
                     if(_loc4_ || Boolean(_loc3_))
                     {
                     }
                     addr253:
                     §§push(_loc3_);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        addr261:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                              §§goto(addr271);
                           }
                        }
                        else
                        {
                           addr277:
                           §§push(ApplicationNotificationConstants.EMERGENCY_RUNNING_CHANGED);
                           §§push(_loc3_);
                        }
                        addr279:
                        §§push(4);
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           §§goto(addr287);
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        §§goto(addr279);
                     }
                     else
                     {
                        §§push(5);
                     }
                  }
                  §§goto(addr292);
               }
               §§goto(addr218);
            }
            §§push(_loc3_);
            if(!_loc5_)
            {
               addr218:
               if(§§pop() === §§pop())
               {
                  if(!_loc5_)
                  {
                     §§push(1);
                     if(_loc4_)
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr271);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.FIELD_ITEM_SELECTED_FOR_MOVE);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(_loc3_);
                     if(!_loc5_)
                     {
                        addr237:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ || Boolean(_loc3_)))
                           {
                              §§goto(addr271);
                           }
                           §§goto(addr274);
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.ITEM_DESELECTED_FOR_MOVE);
                           if(!_loc5_)
                           {
                              §§goto(addr253);
                           }
                        }
                     }
                     §§goto(addr261);
                  }
                  §§goto(addr277);
               }
               §§goto(addr292);
            }
            §§goto(addr237);
         }
         §§push(2);
         if(!_loc4_)
         {
            §§goto(addr274);
         }
         addr292:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
               case 1:
                  this.setData();
                  if(!_loc5_)
                  {
                     if(this._currentCursorItem)
                     {
                        if(_loc4_)
                        {
                           this.addItemAtCursorToData(this._currentCursorItem);
                           if(_loc4_ || Boolean(this))
                           {
                           }
                           break loop0;
                        }
                        addr46:
                        this.scrollToUnoccupiedSlot(this._currentCursorItem.sortCategory);
                        if(_loc5_ && Boolean(param1))
                        {
                           addr69:
                           §§push(param1.getBody() is BillboardObject);
                           if(!_loc5_)
                           {
                              if(§§pop())
                              {
                                 if(_loc4_)
                                 {
                                    _loc2_ = this.viewProxy.buildInventoryPlayfieldItemVo(BillboardObject(param1.getBody()));
                                    if(_loc4_)
                                    {
                                    }
                                    addr125:
                                    break loop0;
                                 }
                                 addr97:
                                 _loc2_ = new InventoryPlayfieldItemVo();
                              }
                              else
                              {
                                 §§push(param1.getBody() is IPlaneObject);
                              }
                              addr101:
                              if(_loc2_)
                              {
                                 if(_loc4_ || Boolean(this))
                                 {
                                    this.selectCategoryInInventory(_loc2_);
                                    if(!_loc5_)
                                    {
                                       this.addItemAtCursorToData(_loc2_);
                                       if(!(_loc4_ || Boolean(_loc3_)))
                                       {
                                          this.addItemAtCursorToData(null);
                                          addr136:
                                          if(!(_loc4_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                       }
                                    }
                                    addr153:
                                    break loop0;
                                 }
                                 addr164:
                                 break loop0;
                              }
                              §§goto(addr125);
                           }
                           if(§§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§goto(addr97);
                              }
                              break loop0;
                           }
                           §§goto(addr101);
                        }
                     }
                     addr58:
                     break loop0;
                  }
                  §§push(this._currentSelectedSlotIndex);
                  if(!_loc5_)
                  {
                     if(§§pop() == -1)
                     {
                        if(_loc4_)
                        {
                           §§goto(addr46);
                        }
                        §§goto(addr69);
                     }
                     §§goto(addr58);
                  }
                  continue;
               case 2:
                  this.resetSelectedIndex();
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§goto(addr69);
                  }
                  break loop0;
               case 3:
                  this.resetSelectedIndex();
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§goto(addr136);
                  }
                  §§goto(addr153);
               case 4:
                  this.setEmergencyRunning(this.emergencyProxy.emergencyActivelyRunning);
                  if(_loc4_)
                  {
                     break;
                  }
                  §§goto(addr164);
            }
            this.resetInfrastructureItems();
            §§goto(addr164);
         }
      }
      
      private function resetInfrastructureItems() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._currentCursorItem);
            if(_loc1_ || _loc1_)
            {
               §§push(§§pop());
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(_loc1_)
                        {
                           §§push(this.emergencyProxy.emergencyActivelyRunning);
                           if(_loc1_ || _loc1_)
                           {
                           }
                        }
                        §§goto(addr88);
                     }
                  }
                  §§goto(addr69);
               }
               addr69:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(this._currentCursorItem);
                  }
               }
               addr88:
               return;
               §§push(§§pop());
            }
            if(§§pop().sortCategory == PlayfieldItemInventoryViewProxy.CATEGORY_EMERGENCY_INVENTORY)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr88);
         }
         this.component.resetSelection();
         §§goto(addr88);
      }
      
      private function setEmergencyRunning(param1:Boolean) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PlayfieldItemInventoryListItemVo = null;
         if(_loc6_ || Boolean(_loc2_))
         {
            this._data.emergencyRunning = param1;
         }
         var _loc3_:int = 0;
         for each(_loc2_ in this._data.allListItems)
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               _loc2_.emergencyRunning = param1;
            }
         }
      }
      
      private function selectCategoryInInventory(param1:InventoryPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1.sortCategory != "")
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr50);
         }
         this.component.sortCategory = param1.sortCategory;
         if(!(_loc2_ && _loc3_))
         {
            this.scrollToUnoccupiedSlot(param1.sortCategory);
         }
         addr50:
      }
      
      private function scrollToUnoccupiedSlot(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(this._data)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr44);
         }
         this.component.scrollToIndex(this._data.getFirstUnoccupiedSlotIndexByCat(param1));
         addr44:
      }
      
      private function resetSelectedIndex() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._currentSelectedSlotIndex = -1;
            if(!(_loc2_ && _loc1_))
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr44);
               }
               §§goto(addr41);
            }
         }
         addr41:
         §§pop().preselectedIndex = this._currentSelectedSlotIndex;
         addr44:
         this._data;
      }
      
      override public function onRemove() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ApplicationMediator = null;
         if(_loc2_)
         {
            this.removeListener();
            if(!_loc3_)
            {
               this.viewProxy.currentSelectedInventoryItem = null;
            }
         }
         _loc1_ = facade.retrieveMediator(ApplicationMediator.NAME) as ApplicationMediator;
         if(!_loc3_)
         {
            _loc1_.component.mainView.inventoryTopBarView.removeElement(this.component);
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         super.onRemove();
         addr61:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§push(PlayfieldItemInventoryView.EVENT_ALL_DESELECTED);
               if(_loc1_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleAllDeselected);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this.component);
                     if(!_loc2_)
                     {
                        addr64:
                        §§push(PlayfieldItemInventoryView.EVENT_MINIMIZED_CHANGED);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§pop().removeEventListener(§§pop(),this.handleInventoryMinimizedChanged);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.component);
                              if(_loc2_)
                              {
                              }
                              addr78:
                              §§push(PlayfieldItemInventoryEvent.DELETE_INVENTORY_ITEM);
                              if(_loc1_ || _loc2_)
                              {
                              }
                              addr122:
                              §§pop().removeEventListener(§§pop(),this.handleSlotOut);
                              if(_loc2_ && _loc2_)
                              {
                              }
                              addr150:
                              §§push(this.component);
                              if(_loc1_ || _loc2_)
                              {
                                 addr159:
                                 §§push(PlayfieldItemInventoryEvent.INVENTORY_ITEM_CLICK);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§pop().removeEventListener(§§pop(),this.handleSlotClick);
                                    §§goto(addr192);
                                 }
                                 §§goto(addr189);
                              }
                              addr189:
                              §§pop().removeEventListener(§§pop(),this.handleInventoryItemSelected);
                              addr192:
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(this.component);
                              }
                              return;
                              §§push(PlayfieldItemInventoryEvent.INVENTORY_SELECTION_CHANGED);
                           }
                        }
                        §§pop().removeEventListener(§§pop(),this.handlePurchaseSlot);
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(this.component);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr78);
                        }
                     }
                     addr141:
                     §§push(PlayfieldItemInventoryEvent.INVENTORY_ITEM_OVER);
                     if(!_loc2_)
                     {
                        §§pop().removeEventListener(§§pop(),this.handleSlotOver);
                        if(!_loc2_)
                        {
                           §§goto(addr150);
                        }
                        §§goto(addr192);
                     }
                     §§goto(addr189);
                  }
                  addr104:
                  §§push(this.component);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(PlayfieldItemInventoryEvent.INVENTORY_ITEM_OUT);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§goto(addr122);
                     }
                     §§goto(addr189);
                  }
                  §§goto(addr159);
               }
               addr94:
               §§pop().removeEventListener(§§pop(),this.handleDeleteItemFromInventory);
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr104);
               }
               §§goto(addr78);
            }
            §§push(PlayfieldItemInventoryEvent.PURCHASE_INVENTORY_SLOT);
            if(_loc1_)
            {
               §§goto(addr64);
            }
            §§goto(addr94);
         }
         §§push(this.component);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr141);
         }
         §§goto(addr159);
      }
      
      public function get component() : PlayfieldItemInventoryView
      {
         return super.getViewComponent() as PlayfieldItemInventoryView;
      }
      
      private function get viewProxy() : PlayfieldItemInventoryViewProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._pIIVP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._pIIVP = facade.retrieveProxy(PlayfieldItemInventoryViewProxy.NAME) as PlayfieldItemInventoryViewProxy;
                  }
               }
            }
            §§goto(addr44);
         }
         addr44:
         this._pIIVP;
         return §§pop();
      }
      
      private function get localStorageProxy() : LocalStorageProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._lSP);
            if(_loc2_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr60:
               §§push(this._lSP);
            }
            return §§pop();
         }
         this._lSP = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
         §§goto(addr60);
      }
      
      private function get emergencyProxy() : EmergencyProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._eP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr38:
               §§push(this._eP);
            }
            return §§pop();
         }
         this._eP = facade.retrieveProxy(EmergencyProxy.NAME) as EmergencyProxy;
         §§goto(addr38);
      }
   }
}

