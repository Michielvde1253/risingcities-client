package net.bigpoint.cityrama.model.inventory
{
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.baseView.emergency.EmergencyProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.inventory.vo.InventoryItemBagVo;
   import net.bigpoint.cityrama.model.inventory.vo.InventoryPlayfieldItemVo;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryBagVo;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryListItemVo;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryViewVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemImprovementSlotDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemPlayfieldRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryItemDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PlayfieldItemInventoryViewProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "PlayfieldItemInventoryViewProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "PlayfieldItemInventoryViewProxy";
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr41);
      }
      
      public static const CATEGORY_EMERGENCY_INVENTORY:String = "EMERGENCY";
      
      addr41:
      
      private var _currentSelectedInventoryItem:PlayfieldItemInventoryListItemVo;
      
      private var _iP:InventoryProxy;
      
      private var _resP:PlayerResourceProxy;
      
      private var _confP:GameConfigProxy;
      
      private var _impP:ImprovementProxy;
      
      private var _pfP:PlayfieldProxy;
      
      private var _lSP:LocalStorageProxy;
      
      private var _fP:FeatureProxy;
      
      private var _eP:EmergencyProxy;
      
      public function PlayfieldItemInventoryViewProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super(NAME);
         }
      }
      
      public function get playfieldItemInventoryViewVo() : PlayfieldItemInventoryViewVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PlayfieldItemInventoryViewVo = new PlayfieldItemInventoryViewVo();
         if(!_loc2_)
         {
            _loc1_.bags = this.getInventoryBags();
            if(!_loc2_)
            {
               _loc1_.realCurrencyStock = this.resourceProxy.realCurrency;
               if(_loc2_)
               {
               }
               addr60:
               _loc1_.emergencyRunning = this.emergencyProxy.emergencyActivelyRunning;
            }
            §§goto(addr65);
         }
         _loc1_.minimized = this.localStorageProxy.userdata.inventoryMinimised;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr60);
         }
         addr65:
         return _loc1_;
      }
      
      public function buildInventoryPlayfieldItemVo(param1:BillboardObject) : InventoryPlayfieldItemVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:InventoryPlayfieldItemVo = new InventoryPlayfieldItemVo();
         if(!_loc3_)
         {
            if(param1 is DecorationFieldObject)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr52:
            }
            else
            {
               _loc2_.buildingDTO = param1.billboardObjectVo.buildingDTO;
               if(_loc4_ || Boolean(_loc2_))
               {
                  addr72:
                  _loc2_.improvementVector = this.getImprovementGfxVector(_loc2_.buildingDTO);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr87);
               }
            }
            _loc2_.canBePlacedOnCurrentPlayfield = this.itemAllowedOnPlayfield(param1.billboardObjectVo.configPlayfieldItemVo);
            addr87:
            return _loc2_;
         }
         _loc2_.decorationVo = DecorationFieldObject(param1).decorationFieldObjectVo.decorationVo;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr52);
         }
         else
         {
            §§goto(addr72);
         }
      }
      
      public function get currentSelectedInventoryItem() : PlayfieldItemInventoryListItemVo
      {
         return this._currentSelectedInventoryItem;
      }
      
      public function set currentSelectedInventoryItem(param1:PlayfieldItemInventoryListItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._currentSelectedInventoryItem = param1;
         }
      }
      
      private function getInventoryBags() : Vector.<PlayfieldItemInventoryBagVo>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:PlayfieldItemInventoryBagVo = null;
         var _loc3_:InventoryItemBagVo = null;
         var _loc1_:Vector.<PlayfieldItemInventoryBagVo> = new Vector.<PlayfieldItemInventoryBagVo>();
         for each(_loc3_ in this.inventoryProxy.getInventoryBagsByType(InventoryProxy.INVENTORY_BAG_TYPE_PLAYFIELDITEM))
         {
            _loc2_ = new PlayfieldItemInventoryBagVo();
            if(_loc7_)
            {
               _loc2_.source = _loc3_;
               if(_loc7_ || Boolean(_loc3_))
               {
                  _loc2_.category = this.getBagCategory(_loc3_);
                  if(_loc6_)
                  {
                     continue;
                  }
               }
               _loc2_.inventoryItems = this.getInventoryItems(_loc3_);
               if(_loc7_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         return _loc1_;
      }
      
      private function getInventoryItems(param1:InventoryItemBagVo) : Vector.<InventoryPlayfieldItemVo>
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:InventoryPlayfieldItemVo = null;
         var _loc4_:InventoryItemDTO = null;
         var _loc2_:Vector.<InventoryPlayfieldItemVo> = new Vector.<InventoryPlayfieldItemVo>();
         for each(_loc4_ in param1.bagItems)
         {
            _loc3_ = new InventoryPlayfieldItemVo();
            if(_loc8_ || Boolean(this))
            {
               if(_loc4_.buildingDTO)
               {
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     _loc3_.buildingDTO = _loc4_.buildingDTO;
                     if(_loc8_ || Boolean(this))
                     {
                        _loc3_.improvementVector = this.getImprovementGfxVector(_loc4_.buildingDTO);
                        if(!_loc8_)
                        {
                           addr104:
                           _loc3_.decorationVo = _loc4_.decorationVo;
                           if(_loc7_)
                           {
                           }
                        }
                        addr118:
                        _loc2_.push(_loc3_);
                     }
                  }
                  continue;
               }
               if(_loc4_.decorationVo)
               {
                  if(!(_loc8_ || Boolean(this)))
                  {
                     continue;
                  }
                  §§goto(addr104);
               }
               addr110:
               _loc3_.canBePlacedOnCurrentPlayfield = this.itemAllowedOnPlayfield(_loc3_.configItem);
               if(!_loc8_)
               {
                  continue;
               }
               §§goto(addr118);
            }
            §§goto(addr110);
         }
         return _loc2_;
      }
      
      private function itemAllowedOnPlayfield(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigPlayfieldItemPlayfieldRestrictionDTO = null;
         for each(_loc2_ in param1.playfieldRestrictions)
         {
            if(!_loc6_)
            {
               if(_loc2_.configPlayfieldId == this.playfieldProxy.config.id)
               {
                  if(_loc5_)
                  {
                     return false;
                  }
               }
            }
         }
         return true;
      }
      
      private function getImprovementGfxVector(param1:BuildingDTO) : Vector.<BriskDynaVo>
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc2_:Vector.<BriskDynaVo> = null;
         var _loc3_:BriskDynaVo = null;
         var _loc4_:int = 0;
         var _loc5_:ImprovementVo = null;
         var _loc6_:* = 0;
         var _loc7_:* = false;
         var _loc8_:ImprovementDTO = null;
         var _loc9_:ConfigPlayfieldItemImprovementSlotDTO = null;
         if(_loc15_ || Boolean(_loc2_))
         {
            §§push(param1.improvementSlotIds.length > 0);
            if(!(_loc14_ && Boolean(param1)))
            {
               if(§§pop())
               {
                  if(_loc15_)
                  {
                     §§pop();
                     if(!_loc14_)
                     {
                        §§push(param1.config.tags.indexOf(ServerTagConstants.RESIDENTIAL) == -1);
                        if(_loc15_)
                        {
                        }
                     }
                  }
               }
               addr72:
               if(!§§pop())
               {
                  return null;
               }
            }
            §§goto(addr72);
            §§push(!§§pop());
         }
         _loc2_ = new Vector.<BriskDynaVo>();
         _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_locked");
         if(_loc15_)
         {
            _loc2_.push(_loc3_);
            if(!_loc14_)
            {
               _loc2_.push(_loc3_);
               if(_loc15_ || Boolean(this))
               {
                  _loc2_.push(_loc3_);
                  if(!_loc14_)
                  {
                     if(this.featureProxy.improvementFeatureUnlocked)
                     {
                     }
                     §§goto(addr518);
                  }
               }
            }
         }
         _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_free");
         if(_loc15_)
         {
            _loc4_ = 0;
         }
         while(true)
         {
            §§push(_loc4_);
            if(_loc15_)
            {
               if(§§pop() >= param1.improvementSlotIds.length)
               {
                  if(!_loc14_)
                  {
                     if(param1.improvements.length > 0)
                     {
                        if(_loc15_ || Boolean(_loc2_))
                        {
                        }
                     }
                     §§goto(addr518);
                  }
               }
               else
               {
                  _loc2_[_loc4_] = _loc3_;
                  if(!_loc15_)
                  {
                     continue;
                  }
                  _loc4_++;
                  if(_loc15_ || Boolean(param1))
                  {
                     continue;
                  }
               }
               §§push(0);
            }
            break;
         }
         var _loc10_:* = §§pop();
         if(_loc15_)
         {
            for each(_loc8_ in param1.improvements)
            {
               _loc5_ = this.improvementProxy.buildImprovementVo(_loc8_);
               if(!_loc14_)
               {
                  §§push(false);
                  if(_loc15_ || Boolean(this))
                  {
                     _loc7_ = §§pop();
                     if(_loc15_ || Boolean(this))
                     {
                        §§push(0);
                        if(!_loc14_)
                        {
                           _loc6_ = §§pop();
                           if(!(_loc14_ && Boolean(_loc3_)))
                           {
                              if(_loc5_.expirationTime <= param1.lastUpdatedTimeStamp)
                              {
                                 if(_loc15_)
                                 {
                                    §§push(true);
                                    if(_loc15_ || Boolean(this))
                                    {
                                    }
                                    addr234:
                                    if(§§pop())
                                    {
                                       if(_loc15_ || Boolean(param1))
                                       {
                                       }
                                       addr445:
                                       var _loc12_:* = 0;
                                       if(!_loc14_)
                                       {
                                          for each(_loc9_ in param1.config.improvementSlots)
                                          {
                                             §§push(_loc9_.id);
                                             if(!(_loc14_ && Boolean(param1)))
                                             {
                                                if(§§pop() == _loc5_.currentSlotId)
                                                {
                                                   if(_loc15_ || Boolean(this))
                                                   {
                                                      addr498:
                                                      §§push(_loc9_.orderId);
                                                      if(!(_loc14_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(§§pop() - 1);
                                                      }
                                                      _loc6_ = §§pop();
                                                   }
                                                }
                                                continue;
                                             }
                                             §§goto(addr498);
                                             §§push(§§pop());
                                          }
                                       }
                                       if(!(_loc14_ && Boolean(_loc2_)))
                                       {
                                          addr510:
                                          _loc2_[_loc6_] = _loc3_;
                                       }
                                       continue;
                                    }
                                    _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_common");
                                    §§goto(addr445);
                                 }
                              }
                              _loc12_ = _loc5_.quality;
                              if(!_loc14_)
                              {
                                 §§push(ServerImprovementConstants.QUALITY_COMMON);
                                 if(_loc15_)
                                 {
                                    §§push(_loc12_);
                                    if(_loc15_ || Boolean(_loc2_))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc14_ && Boolean(param1)))
                                          {
                                             §§push(0);
                                             if(_loc15_ || Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          else
                                          {
                                             addr388:
                                             §§push(1);
                                             if(_loc15_ || Boolean(param1))
                                             {
                                             }
                                          }
                                          addr438:
                                       }
                                       else
                                       {
                                          §§push(ServerImprovementConstants.QUALITY_RARE);
                                          if(_loc15_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr406:
                                          §§push(_loc12_);
                                          if(!(_loc14_ && Boolean(param1)))
                                          {
                                             addr414:
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc15_ || Boolean(param1))
                                                {
                                                }
                                             }
                                             else
                                             {
                                                addr433:
                                                §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                                §§push(_loc12_);
                                             }
                                             addr435:
                                             §§push(3);
                                             if(_loc15_)
                                             {
                                                §§goto(addr438);
                                             }
                                          }
                                       }
                                       addr443:
                                    }
                                    if(§§pop() === §§pop())
                                    {
                                       §§goto(addr435);
                                    }
                                    else
                                    {
                                       §§push(4);
                                    }
                                    §§goto(addr443);
                                 }
                                 §§push(_loc12_);
                                 if(!_loc14_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc15_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr388);
                                       }
                                       §§goto(addr443);
                                    }
                                    else
                                    {
                                       §§push(ServerImprovementConstants.QUALITY_EPIC);
                                       if(!(_loc14_ && Boolean(_loc3_)))
                                       {
                                          §§goto(addr406);
                                       }
                                       §§goto(addr433);
                                    }
                                 }
                                 §§goto(addr414);
                              }
                              §§push(2);
                              if(_loc14_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr443);
                              addr231:
                           }
                        }
                        switch(§§pop())
                        {
                           case 0:
                              §§goto(addr234);
                              §§push(_loc7_);
                           case 1:
                              if(_loc7_)
                              {
                                 if(_loc15_ || Boolean(param1))
                                 {
                                    _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_rare_exp");
                                    if(!_loc15_)
                                    {
                                       addr299:
                                       _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_epic_exp");
                                       if(!_loc15_)
                                       {
                                          addr318:
                                          _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_legendary_exp");
                                       }
                                       else
                                       {
                                          addr314:
                                       }
                                    }
                                    §§goto(addr445);
                                 }
                                 break;
                              }
                              _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_rare");
                              §§goto(addr445);
                           case 2:
                              if(_loc7_)
                              {
                                 §§goto(addr299);
                              }
                              else
                              {
                                 _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_epic");
                              }
                              §§goto(addr314);
                           case 3:
                              if(_loc7_)
                              {
                                 §§goto(addr318);
                              }
                              else
                              {
                                 _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_legendary");
                              }
                              §§goto(addr318);
                           default:
                              §§goto(addr445);
                        }
                        §§goto(addr510);
                     }
                  }
                  _loc7_ = §§pop();
                  if(_loc15_ || Boolean(_loc2_))
                  {
                     §§goto(addr231);
                  }
               }
               _loc3_ = new BriskDynaVo("gui_ui_inventory","hip_common_exp");
               if(_loc14_ && Boolean(this))
               {
                  continue;
               }
               §§goto(addr234);
            }
         }
         addr518:
         return _loc2_;
      }
      
      private function getBagCategory(param1:InventoryItemBagVo) : String
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:ConfigPlayfieldItemDTO = null;
         var _loc3_:* = null;
         for each(_loc2_ in this.configProxy.config.items)
         {
            if(_loc9_)
            {
               §§push(_loc2_.configInventoryBagId);
               if(!_loc8_)
               {
                  if(§§pop() != param1.config.id)
                  {
                     continue;
                  }
                  if(!_loc9_)
                  {
                     continue;
                  }
                  §§push(0);
               }
               var _loc6_:* = §§pop();
               if(!_loc8_)
               {
                  var _loc7_:* = _loc2_.tags;
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     loop1:
                     while(true)
                     {
                        if(§§hasnext(_loc7_,_loc6_))
                        {
                           §§push(§§nextvalue(_loc6_,_loc7_));
                           if(!_loc8_)
                           {
                              _loc3_ = §§pop();
                              if(_loc9_ || Boolean(param1))
                              {
                                 §§push(_loc3_);
                                 if(_loc9_)
                                 {
                                    §§push(ServerTagConstants.RESIDENTIAL);
                                    if(_loc9_)
                                    {
                                       addr289:
                                       §§push(§§pop() == §§pop());
                                       if(_loc9_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop());
                                          if(_loc9_ || Boolean(_loc2_))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                   §§pop();
                                                   if(!_loc8_)
                                                   {
                                                      §§push(_loc3_);
                                                      if(_loc9_)
                                                      {
                                                         §§push(ServerTagConstants.SHOP);
                                                         if(_loc9_ || Boolean(_loc2_))
                                                         {
                                                            addr250:
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc9_)
                                                            {
                                                            }
                                                            while(true)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc9_ || Boolean(_loc3_))
                                                               {
                                                                  while(true)
                                                                  {
                                                                     if(!§§pop())
                                                                     {
                                                                        if(_loc9_ || Boolean(this))
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§pop();
                                                                              if(_loc9_)
                                                                              {
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(_loc3_);
                                                                                    if(_loc8_ && Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    addr311:
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(ServerTagConstants.SECURITY_DEVICE);
                                                                                    }
                                                                                 }
                                                                                 addr269:
                                                                              }
                                                                              addr301:
                                                                              while(true)
                                                                              {
                                                                                 §§push(_loc3_);
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    §§goto(addr311);
                                                                                 }
                                                                                 §§goto(addr323);
                                                                              }
                                                                           }
                                                                           addr266:
                                                                        }
                                                                     }
                                                                  }
                                                                  addr258:
                                                               }
                                                               addr290:
                                                               while(true)
                                                               {
                                                                  if(!§§pop())
                                                                  {
                                                                     if(_loc8_ && Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr314:
                                                                  while(true)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc8_ && Boolean(param1)))
                                                                        {
                                                                           break loop1;
                                                                        }
                                                                     }
                                                                     continue loop1;
                                                                  }
                                                               }
                                                            }
                                                            addr250:
                                                         }
                                                         addr153:
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc9_)
                                                         {
                                                            addr163:
                                                            if(§§pop())
                                                            {
                                                               if(!_loc9_)
                                                               {
                                                                  continue;
                                                               }
                                                               §§push(_loc3_);
                                                               if(_loc9_)
                                                               {
                                                                  return §§pop();
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc3_);
                                                               if(!(_loc8_ && Boolean(_loc2_)))
                                                               {
                                                                  addr180:
                                                                  §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                                                  if(!_loc8_)
                                                                  {
                                                                     §§push(§§pop() == §§pop());
                                                                     if(!(_loc8_ && Boolean(this)))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!_loc8_)
                                                                        {
                                                                           if(!§§pop())
                                                                           {
                                                                              if(_loc9_)
                                                                              {
                                                                                 addr198:
                                                                                 §§pop();
                                                                                 if(!(_loc8_ && Boolean(param1)))
                                                                                 {
                                                                                    §§push(_loc3_);
                                                                                    if(_loc8_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr323);
                                                                                 }
                                                                                 break;
                                                                              }
                                                                           }
                                                                           addr221:
                                                                           §§push(§§pop());
                                                                           if(_loc9_)
                                                                           {
                                                                           }
                                                                           §§goto(addr258);
                                                                        }
                                                                        addr224:
                                                                        if(!§§pop())
                                                                        {
                                                                           if(_loc9_ || Boolean(_loc3_))
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr250);
                                                                     }
                                                                     §§pop();
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                     §§goto(addr301);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr311);
                                                         }
                                                         §§goto(addr314);
                                                      }
                                                   }
                                                   break;
                                                }
                                                while(true)
                                                {
                                                   §§pop();
                                                   if(_loc9_)
                                                   {
                                                      §§goto(addr301);
                                                   }
                                                   break loop1;
                                                }
                                             }
                                             §§push(§§pop());
                                             if(_loc9_ || Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr224);
                                          }
                                          if(!§§pop())
                                          {
                                             if(!_loc8_)
                                             {
                                                §§pop();
                                                if(_loc8_ && Boolean(this))
                                                {
                                                }
                                                §§goto(addr269);
                                             }
                                             §§goto(addr198);
                                          }
                                          §§goto(addr163);
                                       }
                                       while(true)
                                       {
                                          §§goto(addr290);
                                       }
                                       addr289:
                                    }
                                    while(true)
                                    {
                                       §§goto(addr314);
                                    }
                                    addr313:
                                 }
                                 addr247:
                                 §§push(ServerTagConstants.HOSPITAL);
                                 if(_loc9_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc8_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr221);
                                    }
                                    §§goto(addr266);
                                 }
                                 while(true)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!_loc8_)
                                    {
                                       §§goto(addr250);
                                    }
                                    §§goto(addr289);
                                 }
                                 addr247:
                              }
                              §§push(_loc3_);
                              if(_loc9_)
                              {
                                 §§push(ServerTagConstants.DECORATION);
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr153);
                                 }
                                 §§goto(addr247);
                              }
                              §§goto(addr180);
                           }
                           while(true)
                           {
                              §§push(ServerTagConstants.SCHOOL);
                              if(_loc9_ || Boolean(this))
                              {
                                 while(true)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc9_)
                                    {
                                       §§goto(addr289);
                                    }
                                    §§goto(addr314);
                                 }
                                 addr286:
                              }
                              §§goto(addr313);
                           }
                        }
                     }
                     addr323:
                     return §§pop();
                     §§push(CATEGORY_EMERGENCY_INVENTORY);
                  }
                  while(true)
                  {
                     §§push(_loc3_);
                     if(_loc9_)
                     {
                        §§push(ServerTagConstants.POLICE_DEPARTMENT);
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§goto(addr247);
                        }
                        §§goto(addr286);
                     }
                     §§goto(addr323);
                  }
               }
            }
         }
         return "";
      }
      
      private function get inventoryProxy() : InventoryProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._iP);
            if(_loc1_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._iP = facade.retrieveProxy(InventoryProxy.NAME) as InventoryProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._iP;
         return §§pop();
      }
      
      private function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._resP);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr37:
               §§push(this._resP);
            }
            return §§pop();
         }
         this._resP = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr37);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._confP);
            if(_loc1_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._confP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._confP;
         return §§pop();
      }
      
      private function get improvementProxy() : ImprovementProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._impP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr43:
               §§push(this._impP);
            }
            return §§pop();
         }
         this._impP = facade.retrieveProxy(ImprovementProxy.NAME) as ImprovementProxy;
         §§goto(addr43);
      }
      
      private function get playfieldProxy() : PlayfieldProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._pfP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     this._pfP = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
                  }
               }
            }
            §§goto(addr44);
         }
         addr44:
         this._pfP;
         return §§pop();
      }
      
      private function get localStorageProxy() : LocalStorageProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._lSP);
            if(!(_loc1_ && _loc1_))
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc1_)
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
      
      private function get featureProxy() : FeatureProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._fP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr37:
               §§push(this._fP);
            }
            return §§pop();
         }
         this._fP = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         §§goto(addr37);
      }
      
      private function get emergencyProxy() : EmergencyProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._eP);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this._eP = facade.retrieveProxy(EmergencyProxy.NAME) as EmergencyProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._eP;
         return §§pop();
      }
   }
}

