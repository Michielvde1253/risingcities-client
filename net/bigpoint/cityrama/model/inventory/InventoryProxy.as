package net.bigpoint.cityrama.model.inventory
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.inventory.vo.InventoryItemBagVo;
   import net.bigpoint.cityrama.model.inventory.vo.InventoryItemVo;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigInventoryBagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigInventoryDTO;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryDTO;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryItemBagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryItemDTO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class InventoryProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "InventoryProxy";
      
      public static const INVENTORY_BAG_TYPE_GOOD:String = "GOOD";
      
      public static const INVENTORY_BAG_TYPE_IMPROVEMENT:String = "PLAYFIELDITEM_IMPROVEMENT";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "InventoryProxy";
         if(_loc2_)
         {
            INVENTORY_BAG_TYPE_GOOD = "GOOD";
            if(_loc1_ && _loc1_)
            {
            }
         }
         §§goto(addr63);
      }
      
      public static const INVENTORY_BAG_TYPE_PERMISSION:String = "PLAYFIELDITEM_PERMISSION";
      
      if(!_loc1_)
      {
         INVENTORY_BAG_TYPE_IMPROVEMENT = "PLAYFIELDITEM_IMPROVEMENT";
         if(_loc2_ || _loc1_)
         {
         }
         §§goto(addr63);
      }
      
      public static const INVENTORY_BAG_TYPE_PLAYFIELDITEM:String = "PLAYFIELDITEM";
      
      addr63:
      
      private var _inventoryBags:Vector.<InventoryItemBagVo>;
      
      private var _inventoryGoods:Dictionary;
      
      private var _inventoryPermissions:Dictionary;
      
      private var _inventoryImprovements:Dictionary;
      
      private var _inventoryPlayfieldItems:Dictionary;
      
      private var _inventoryDataBuilt:Boolean;
      
      private var _plaP:PlayerProxy;
      
      private var _coP:GameConfigProxy;
      
      public function InventoryProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super(NAME);
         }
      }
      
      private static function getItemBagTypeByDTO(param1:InventoryItemDTO) : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(Boolean(param1.buildingDTO));
            if(!(_loc3_ && InventoryProxy))
            {
               if(!§§pop())
               {
                  if(!_loc3_)
                  {
                     §§pop();
                     addr48:
                     if(_loc2_)
                     {
                        §§push(Boolean(param1.decorationVo));
                     }
                     §§push(INVENTORY_BAG_TYPE_PLAYFIELDITEM);
                     if(_loc2_ || InventoryProxy)
                     {
                        return §§pop();
                     }
                     §§goto(addr116);
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr48);
               }
               §§goto(addr116);
            }
            if(param1.goodDTO)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§push(INVENTORY_BAG_TYPE_GOOD);
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
                  §§goto(addr116);
               }
            }
            else
            {
               if(param1.permissionDTO)
               {
                  if(_loc2_ || _loc3_)
                  {
                     §§push(INVENTORY_BAG_TYPE_PERMISSION);
                     if(!(_loc3_ && _loc3_))
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr116);
               }
               if(param1.improvementDTO)
               {
                  if(!_loc3_)
                  {
                     addr116:
                     return §§pop();
                     §§push(INVENTORY_BAG_TYPE_IMPROVEMENT);
                  }
               }
            }
         }
         return "";
      }
      
      public function buildInventoryData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.buildInventoryBags();
            if(_loc1_ || _loc2_)
            {
               this.buildInventoryItems(INVENTORY_BAG_TYPE_GOOD);
               if(_loc1_)
               {
                  this.buildInventoryItems(INVENTORY_BAG_TYPE_PERMISSION);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this.buildInventoryItems(INVENTORY_BAG_TYPE_IMPROVEMENT);
                     if(_loc1_)
                     {
                     }
                  }
                  this.buildInventoryItems(INVENTORY_BAG_TYPE_PLAYFIELDITEM);
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!this._inventoryDataBuilt)
                     {
                        if(_loc1_)
                        {
                           sendNotification(ApplicationNotificationConstants.SEND_GOODTOOLTIPS_TO_PHP);
                           if(_loc1_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr92);
         }
         this._inventoryDataBuilt = true;
         addr92:
      }
      
      public function updateInventoryItem(param1:InventoryItemDTO) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:InventoryItemVo = new InventoryItemVo(param1,getItemBagTypeByDTO(param1));
         if(_loc4_)
         {
            this.updateSpecificInventoryItem(_loc2_);
         }
      }
      
      public function updateInventoryBagSlotCount(param1:Number, param2:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:InventoryItemBagVo = this.getInventoryBagByConfigId(param1);
         if(!_loc4_)
         {
            if(_loc3_)
            {
               if(!(_loc4_ && Boolean(param2)))
               {
                  _loc3_.dto.slots = param2;
                  if(_loc5_)
                  {
                  }
               }
               sendNotification(ApplicationNotificationConstants.INVENTORY_BAGS_CHANGED);
            }
         }
      }
      
      public function get inventoryGoods() : Dictionary
      {
         return this._inventoryGoods;
      }
      
      public function get inventoryPermissions() : Dictionary
      {
         return this._inventoryPermissions;
      }
      
      public function get inventoryImprovements() : Dictionary
      {
         return this._inventoryImprovements;
      }
      
      public function get inventoryPlayfieldItems() : Dictionary
      {
         return this._inventoryPlayfieldItems;
      }
      
      public function getInventoryBagsByType(param1:String) : Vector.<InventoryItemBagVo>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:InventoryItemBagVo = null;
         var _loc2_:Vector.<InventoryItemBagVo> = new Vector.<InventoryItemBagVo>();
         for each(_loc3_ in this.inventoryBags)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               if(_loc3_.bagType == param1)
               {
                  if(!_loc6_)
                  {
                     _loc2_.push(_loc3_);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      private function buildInventoryBags() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:ConfigInventoryBagDTO = null;
         var _loc2_:InventoryItemBagDTO = null;
         if(_loc5_)
         {
            this._inventoryBags = new Vector.<InventoryItemBagVo>();
         }
         for each(_loc2_ in this.inventory.bags)
         {
            _loc1_ = this.getBagConfig(_loc2_.configId);
            if(_loc5_ || Boolean(_loc1_))
            {
               if(_loc1_.initialSlots <= 0)
               {
                  continue;
               }
               if(_loc6_ && Boolean(_loc2_))
               {
                  continue;
               }
            }
            this._inventoryBags.push(new InventoryItemBagVo(_loc2_,_loc1_));
         }
      }
      
      private function buildInventoryItems(param1:String) : void
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc2_:Dictionary = null;
         var _loc5_:InventoryItemVo = null;
         var _loc6_:InventoryItemBagVo = null;
         var _loc7_:InventoryItemVo = null;
         var _loc8_:InventoryItemDTO = null;
         var _loc3_:Vector.<InventoryItemVo> = new Vector.<InventoryItemVo>();
         var _loc9_:* = param1;
         if(!_loc13_)
         {
            §§push(INVENTORY_BAG_TYPE_GOOD);
            if(_loc14_ || Boolean(_loc2_))
            {
               §§push(_loc9_);
               if(_loc14_ || Boolean(_loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc13_)
                     {
                        §§push(0);
                        if(!(_loc14_ || Boolean(_loc3_)))
                        {
                           addr192:
                        }
                     }
                     else
                     {
                        addr157:
                        §§push(1);
                        if(_loc13_)
                        {
                           addr185:
                        }
                     }
                  }
                  else
                  {
                     §§push(INVENTORY_BAG_TYPE_IMPROVEMENT);
                     if(!(_loc13_ && Boolean(_loc3_)))
                     {
                        §§push(_loc9_);
                        if(_loc14_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc13_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr157);
                              }
                              §§goto(addr185);
                           }
                           else
                           {
                              §§push(INVENTORY_BAG_TYPE_PERMISSION);
                              if(_loc13_)
                              {
                              }
                              addr187:
                              §§push(_loc9_);
                           }
                        }
                        addr174:
                        if(§§pop() === §§pop())
                        {
                           if(_loc13_)
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr187);
                           §§push(INVENTORY_BAG_TYPE_PLAYFIELDITEM);
                        }
                        addr189:
                        §§push(3);
                        if(!_loc13_)
                        {
                           §§goto(addr192);
                        }
                     }
                  }
                  §§goto(addr197);
               }
               §§goto(addr188);
            }
            §§push(_loc9_);
            if(_loc14_)
            {
               §§goto(addr174);
            }
            addr188:
            if(§§pop() === §§pop())
            {
               §§goto(addr189);
            }
            else
            {
               §§push(4);
            }
            §§goto(addr197);
         }
         §§push(2);
         if(_loc14_ || Boolean(_loc2_))
         {
            §§goto(addr185);
         }
         else
         {
            §§goto(addr192);
         }
         if(!_loc13_)
         {
            §§push(0);
            if(_loc14_ || Boolean(_loc2_))
            {
               _loc9_ = §§pop();
               if(!_loc13_)
               {
                  var _loc10_:* = _loc4_;
                  while(true)
                  {
                     §§push(§§hasnext(_loc10_,_loc9_));
                     if(!_loc13_)
                     {
                        if(§§pop())
                        {
                           _loc6_ = §§nextvalue(_loc9_,_loc10_);
                           if(!(_loc13_ && Boolean(param1)))
                           {
                              var _loc11_:int = 0;
                              if(!_loc13_)
                              {
                                 for each(_loc8_ in _loc6_.bagItems)
                                 {
                                    _loc5_ = new InventoryItemVo(_loc8_,_loc6_.bagType);
                                    if(_loc14_ || Boolean(this))
                                    {
                                       if(!_loc8_.shouldBeRemoved)
                                       {
                                          if(!_loc13_)
                                          {
                                             _loc2_[_loc5_.itemId] = _loc5_;
                                             if(_loc13_ && Boolean(_loc2_))
                                             {
                                                continue;
                                             }
                                          }
                                       }
                                       else
                                       {
                                          _loc3_.push(_loc5_);
                                       }
                                    }
                                 }
                              }
                           }
                           continue;
                        }
                        if(_loc14_ || Boolean(_loc2_))
                        {
                           if(_loc14_ || Boolean(_loc2_))
                           {
                           }
                           addr345:
                        }
                        §§goto(addr345);
                     }
                     break;
                  }
                  loop2:
                  while(§§pop())
                  {
                     _loc7_ = §§nextvalue(_loc9_,_loc10_);
                     if(!(_loc13_ && Boolean(this)))
                     {
                        this.deleteItemFromModel(_loc7_,param1);
                     }
                     while(true)
                     {
                        continue loop2;
                     }
                  }
                  §§goto(addr344);
               }
               if(!_loc13_)
               {
                  §§push(0);
               }
            }
            _loc9_ = §§pop();
            if(!_loc13_)
            {
               _loc10_ = _loc3_;
               §§goto(addr342);
            }
            §§goto(addr345);
         }
      }
      
      private function get inventoryBags() : Vector.<InventoryItemBagVo>
      {
         return this._inventoryBags;
      }
      
      private function getInventoryBagByConfigId(param1:Number) : InventoryItemBagVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:InventoryItemBagVo = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this.inventoryBags)
         {
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               if(_loc2_.config.id == param1)
               {
                  if(_loc6_)
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      private function get inventory() : InventoryDTO
      {
         return this.playerProxy.player.inventory;
      }
      
      private function getBagConfig(param1:Number) : ConfigInventoryBagDTO
      {
         return this.inventoryConfig.configInventoryBags[param1];
      }
      
      private function get inventoryConfig() : ConfigInventoryDTO
      {
         return this.configProxy.config.inventories[this.inventory.configId];
      }
      
      private function updateSpecificInventoryItem(param1:InventoryItemVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:Object = null;
         var _loc4_:Dictionary = null;
         §§push(param1.bagType);
         loop0:
         while(true)
         {
            var _loc5_:* = §§pop();
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(INVENTORY_BAG_TYPE_GOOD);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(_loc5_);
                  if(_loc7_ || Boolean(this))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc6_)
                        {
                           §§push(0);
                           if(!(_loc7_ || Boolean(this)))
                           {
                              addr197:
                           }
                        }
                        else
                        {
                           addr171:
                           §§push(1);
                           if(_loc6_ && Boolean(_loc3_))
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(INVENTORY_BAG_TYPE_IMPROVEMENT);
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§push(_loc5_);
                           if(_loc7_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc6_)
                                 {
                                    §§goto(addr171);
                                 }
                              }
                              else
                              {
                                 §§push(INVENTORY_BAG_TYPE_PERMISSION);
                                 if(_loc6_)
                                 {
                                 }
                              }
                           }
                        }
                        §§push(_loc5_);
                        if(_loc6_)
                        {
                        }
                        addr200:
                        if(§§pop() === §§pop())
                        {
                           addr201:
                           §§push(3);
                           if(_loc7_)
                           {
                           }
                        }
                        else
                        {
                           §§push(4);
                        }
                     }
                     addr209:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              §§push(§§pop());
                              if(!_loc7_)
                              {
                                 continue;
                              }
                           }
                           _loc2_ = §§pop();
                           if(!(_loc6_ && Boolean(this)))
                           {
                              _loc4_ = this.inventoryGoods;
                              if(!_loc6_)
                              {
                                 break;
                              }
                              addr291:
                              if(_loc2_)
                              {
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    addr299:
                                    sendNotification(_loc2_,_loc3_);
                                 }
                              }
                              break loop0;
                           }
                           break;
                        case 1:
                           §§push(ApplicationNotificationConstants.INVENTORY_IMPROVEMENTS_CHANGED);
                           if(!_loc6_)
                           {
                              §§push(§§pop());
                              if(_loc6_ && Boolean(this))
                              {
                              }
                              §§goto(addr291);
                           }
                           _loc2_ = §§pop();
                           if(!(_loc6_ && Boolean(this)))
                           {
                              _loc4_ = this.inventoryImprovements;
                              if(!_loc6_)
                              {
                                 break;
                              }
                              addr87:
                              _loc3_ = param1.permissionDTO;
                              _loc4_ = this.inventoryPermissions;
                              if(_loc7_)
                              {
                                 break;
                              }
                              addr105:
                              _loc4_ = this.inventoryPlayfieldItems;
                              break;
                           }
                           addr263:
                           §§goto(addr291);
                        case 2:
                           §§push(ApplicationNotificationConstants.INVENTORY_PERMISSIONS_CHANGED);
                           if(!_loc6_)
                           {
                              §§push(§§pop());
                           }
                           _loc2_ = §§pop();
                           §§goto(addr87);
                        case 3:
                           §§push(ApplicationNotificationConstants.INVENTORY_PLAYFIELDITEMS_CHANGED);
                           if(!_loc6_)
                           {
                              §§push(§§pop());
                           }
                           _loc2_ = §§pop();
                           §§goto(addr105);
                     }
                     if(_loc4_)
                     {
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           §§push(param1.deleteMe);
                           if(!(_loc6_ && Boolean(_loc2_)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    addr251:
                                    if(_loc4_[param1.itemId])
                                    {
                                       if(!_loc6_)
                                       {
                                          §§push(delete _loc4_[param1.itemId]);
                                       }
                                    }
                                    this.deleteItemFromModel(param1,param1.bagType);
                                    if(!(_loc6_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr263);
                                    }
                                    break;
                                 }
                              }
                              else
                              {
                                 _loc4_[param1.itemId] = param1;
                                 if(_loc7_)
                                 {
                                    this.updateItemInModel(param1,param1.bagType);
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                           }
                           §§pop();
                           if(!_loc6_)
                           {
                              §§goto(addr251);
                           }
                           §§goto(addr263);
                        }
                        §§goto(addr299);
                     }
                     §§goto(addr291);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc6_ && Boolean(this))
                     {
                     }
                     §§goto(addr209);
                  }
                  else
                  {
                     §§push(INVENTORY_BAG_TYPE_PLAYFIELDITEM);
                  }
                  §§goto(addr201);
               }
               §§goto(addr200);
               §§push(_loc5_);
            }
            §§push(2);
            if(!_loc6_)
            {
               §§goto(addr197);
            }
            §§goto(addr209);
         }
      }
      
      private function deleteItemFromModel(param1:InventoryItemVo, param2:String) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc3_:InventoryItemBagVo = null;
         var _loc4_:InventoryItemDTO = null;
         var _loc5_:* = 0;
         for each(_loc3_ in this.getInventoryBagsByType(param2))
         {
            if(_loc10_)
            {
               if(_loc3_.config.id != param1.dto.id)
               {
                  continue;
               }
            }
            for each(_loc4_ in _loc3_.bagItems)
            {
               if(_loc4_.itemId != param1.itemId)
               {
                  continue;
               }
               if(!(_loc11_ && Boolean(param2)))
               {
                  §§push(int(_loc3_.bagItems.indexOf(_loc4_)));
                  if(_loc10_)
                  {
                     §§push(§§pop());
                     if(_loc10_)
                     {
                        _loc5_ = §§pop();
                     }
                     addr95:
                     if(§§pop() != §§pop())
                     {
                        if(_loc11_ && Boolean(_loc3_))
                        {
                        }
                        addr108:
                        break;
                     }
                     continue;
                  }
                  §§goto(addr95);
                  §§push(-1);
               }
               _loc3_.bagItems.splice(_loc5_,1);
               §§goto(addr108);
            }
         }
      }
      
      private function updateItemInModel(param1:InventoryItemVo, param2:String) : void
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc4_:InventoryItemBagVo = null;
         var _loc5_:InventoryItemDTO = null;
         var _loc6_:* = 0;
         var _loc3_:Boolean = false;
         for each(_loc4_ in this.getInventoryBagsByType(param2))
         {
            if(_loc4_.config.id == param1.dto.id)
            {
               for each(_loc5_ in _loc4_.bagItems)
               {
                  if(_loc5_.itemId != param1.itemId)
                  {
                     continue;
                  }
                  if(_loc11_)
                  {
                     §§push(int(_loc4_.bagItems.indexOf(_loc5_)));
                     if(_loc11_)
                     {
                        §§push(§§pop());
                        if(_loc11_ || Boolean(param1))
                        {
                           _loc6_ = §§pop();
                        }
                        addr88:
                        if(§§pop() == §§pop())
                        {
                           continue;
                        }
                        if(!(_loc12_ && Boolean(param1)))
                        {
                           _loc4_.bagItems[_loc6_] = param1.dto;
                           if(_loc12_ && Boolean(param2))
                           {
                           }
                           addr118:
                           break;
                        }
                     }
                     §§goto(addr88);
                     §§push(-1);
                  }
                  _loc3_ = true;
                  §§goto(addr118);
               }
               if(!_loc12_)
               {
                  if(!_loc3_)
                  {
                     if(_loc11_)
                     {
                        _loc4_.bagItems.push(param1.dto);
                     }
                  }
               }
               break;
            }
         }
      }
      
      private function get playerProxy() : PlayerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._plaP);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr42:
               §§push(this._plaP);
            }
            return §§pop();
         }
         this._plaP = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         §§goto(addr42);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._coP);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     this._coP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._coP;
         return §§pop();
      }
   }
}

