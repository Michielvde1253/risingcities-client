package net.bigpoint.cityrama.model.inventory.vo
{
   import net.bigpoint.cityrama.model.inventory.InventoryProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.server.vo.server.GoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.InventoryItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldItemPermissionDTO;
   
   public class InventoryItemVo
   {
      private var _dto:InventoryItemDTO;
      
      private var _bagType:String;
      
      public function InventoryItemVo(param1:InventoryItemDTO, param2:String)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super();
            if(!_loc3_)
            {
               this._dto = param1;
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr40);
         }
         this._bagType = param2;
         addr40:
      }
      
      public function get bagType() : String
      {
         return this._bagType;
      }
      
      public function get amount() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.bagType);
            if(!_loc1_)
            {
               §§push(InventoryProxy.INVENTORY_BAG_TYPE_GOOD);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(!_loc1_)
                           {
                              §§pop();
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(this.goodDTO);
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§push(§§pop());
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 addr73:
                                 §§push(§§pop().amount);
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    return §§pop();
                                 }
                                 §§goto(addr149);
                              }
                              addr168:
                              §§push(0);
                              if(!(_loc1_ && _loc2_))
                              {
                                 return §§pop();
                              }
                              §§goto(addr215);
                           }
                           addr117:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc2_ || _loc1_)
                           {
                              §§goto(addr73);
                              §§push(this.goodDTO);
                           }
                        }
                        else
                        {
                           §§push(this.bagType);
                           if(_loc2_)
                           {
                           }
                           addr156:
                           §§push(InventoryProxy.INVENTORY_BAG_TYPE_PLAYFIELDITEM);
                           if(_loc2_)
                           {
                              addr160:
                              if(§§pop() == §§pop())
                              {
                                 addr184:
                                 if(_loc2_)
                                 {
                                    §§push(this.deleteMe);
                                 }
                                 §§push(1);
                                 if(_loc2_)
                                 {
                                    return §§pop();
                                 }
                                 §§goto(addr215);
                              }
                              else
                              {
                                 addr200:
                                 §§push(this.bagType);
                                 §§push(InventoryProxy.INVENTORY_BAG_TYPE_IMPROVEMENT);
                              }
                              addr214:
                              addr215:
                              return §§pop();
                              §§push(0);
                           }
                           if(§§pop() == §§pop())
                           {
                              if(_loc2_ || Boolean(this))
                              {
                              }
                           }
                           §§goto(addr214);
                        }
                        §§goto(addr213);
                     }
                     if(§§pop())
                     {
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc1_)
                           {
                           }
                           §§goto(addr214);
                        }
                     }
                     §§goto(addr141);
                  }
                  addr165:
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§goto(addr168);
                     }
                     else
                     {
                        §§goto(addr214);
                     }
                  }
                  else
                  {
                     §§goto(addr184);
                  }
                  §§goto(addr215);
               }
               §§goto(addr109);
            }
            §§push(InventoryProxy.INVENTORY_BAG_TYPE_PERMISSION);
            if(!(_loc1_ && _loc2_))
            {
               addr109:
               §§push(§§pop() == §§pop());
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr117);
               }
               §§goto(addr141);
            }
            §§goto(addr160);
         }
         §§push(this.permissionDTO);
         if(_loc2_ || Boolean(this))
         {
            §§push(§§pop());
            if(_loc2_)
            {
               addr141:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     addr146:
                     §§push(this.permissionDTO.permissionsLeft);
                     if(_loc2_)
                     {
                        addr149:
                        return §§pop();
                     }
                  }
                  §§goto(addr213);
               }
               else
               {
                  §§push(this.bagType);
                  if(!_loc1_)
                  {
                     §§goto(addr156);
                  }
                  §§goto(addr200);
               }
               return this._dto.amount;
            }
            §§goto(addr165);
         }
         §§goto(addr146);
      }
      
      public function get buildingDTO() : BuildingDTO
      {
         return this._dto.buildingDTO;
      }
      
      public function get decorationVo() : DecorationVo
      {
         return this._dto.decorationVo;
      }
      
      public function get goodDTO() : GoodDTO
      {
         return this._dto.goodDTO;
      }
      
      public function get permissionDTO() : PlayfieldItemPermissionDTO
      {
         return this._dto.permissionDTO;
      }
      
      public function get improvementDTO() : ImprovementDTO
      {
         return this._dto.improvementDTO;
      }
      
      public function get itemId() : Number
      {
         return this._dto.itemId;
      }
      
      public function get deleteMe() : Boolean
      {
         return this._dto.shouldBeRemoved;
      }
      
      public function get dto() : InventoryItemDTO
      {
         return this._dto;
      }
   }
}

