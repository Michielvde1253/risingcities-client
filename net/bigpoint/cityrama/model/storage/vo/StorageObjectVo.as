package net.bigpoint.cityrama.model.storage.vo
{
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.InventoryImprovementVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class StorageObjectVo
   {
      private var _goodObjectVo:GoodObjectVo;
      
      private var _inventoryImprovementVo:InventoryImprovementVo;
      
      private var _eventGfxId:Number;
      
      private var _eventLocaleId:String;
      
      public function StorageObjectVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      public function showEmptySlot() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(!this._goodObjectVo);
            if(_loc2_ || _loc1_)
            {
               if(§§pop())
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§pop();
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         !this._inventoryImprovementVo;
         return §§pop();
      }
      
      public function showBadge() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._inventoryImprovementVo == null);
         if(!(_loc1_ && _loc1_))
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function showPlus() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            addr101:
            §§push(this._goodObjectVo);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§push(this._goodObjectVo);
                     if(_loc2_)
                     {
                        §§push(§§pop().config);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(§§pop().isSpecialGood);
                           if(_loc2_)
                           {
                              §§push(§§pop());
                              if(_loc2_)
                              {
                                 §§push(§§pop());
                                 if(!_loc1_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc1_)
                                       {
                                          §§pop();
                                          if(_loc2_)
                                          {
                                          }
                                       }
                                    }
                                    addr87:
                                    §§push(§§pop());
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                       §§pop();
                                       §§goto(addr110);
                                    }
                                 }
                              }
                              addr105:
                              §§push(!§§pop());
                              if(!_loc2_)
                              {
                                 §§goto(addr110);
                              }
                           }
                           §§goto(addr108);
                        }
                        §§goto(addr74);
                     }
                     addr71:
                     §§push(§§pop().config);
                     if(!_loc1_)
                     {
                        addr74:
                        §§push(§§pop().isMedal);
                        if(_loc2_)
                        {
                           §§push(!§§pop());
                           if(!_loc1_)
                           {
                              §§goto(addr87);
                           }
                           §§goto(addr105);
                        }
                        §§goto(addr108);
                     }
                     §§goto(addr102);
                  }
               }
               addr110:
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this._goodObjectVo);
               }
               return §§pop();
               §§push(false);
            }
            addr102:
            §§push(§§pop().isEventGood);
            if(!_loc1_)
            {
               §§goto(addr105);
            }
            addr108:
            return §§pop();
            §§push(§§pop().config);
         }
         §§push(this._goodObjectVo);
         if(_loc2_ || _loc2_)
         {
            §§goto(addr71);
         }
         §§goto(addr101);
      }
      
      public function get currentStock() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._goodObjectVo);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  §§goto(addr76);
               }
               §§push(this._inventoryImprovementVo);
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     §§goto(addr78);
                  }
               }
               §§push(§§pop().stockAmount);
               if(!_loc2_)
               {
                  §§goto(addr76);
               }
               else
               {
                  §§goto(addr78);
               }
            }
            §§push(§§pop().playerStock);
            if(_loc1_ || _loc1_)
            {
               return §§pop();
            }
            addr76:
            if(_loc1_ || _loc1_)
            {
               return this._goodObjectVo;
            }
         }
         addr78:
         if(_loc1_ || Boolean(this))
         {
            §§push(this._inventoryImprovementVo);
         }
         0;
         return §§pop();
      }
      
      public function get imageAlpha() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._goodObjectVo);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this._goodObjectVo);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr98);
                  }
                  addr139:
                  §§push(1);
                  if(_loc2_)
                  {
                     §§goto(addr142);
                  }
                  else
                  {
                     §§goto(addr144);
                  }
               }
               else if(this._inventoryImprovementVo)
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr139);
                  }
                  §§goto(addr144);
               }
               addr143:
               addr144:
               return §§pop();
               §§push(1);
            }
            §§push(§§pop().playerStock);
            if(_loc2_)
            {
               if(§§pop() < 1)
               {
                  if(_loc2_)
                  {
                     §§push(this._goodObjectVo);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(§§pop().config);
                        if(!_loc1_)
                        {
                           §§push(§§pop().isSpecialGood);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§push(§§pop());
                              if(_loc2_)
                              {
                              }
                              §§goto(addr97);
                           }
                           if(§§pop())
                           {
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§pop();
                                 if(_loc1_ && _loc1_)
                                 {
                                    §§goto(addr139);
                                 }
                                 §§goto(addr142);
                              }
                           }
                           addr98:
                           §§goto(addr94);
                        }
                        addr94:
                        §§goto(addr93);
                     }
                     addr93:
                     §§push(§§pop().config.isEventGood);
                     if(!_loc1_)
                     {
                        addr97:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§push(1);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              return §§pop();
                           }
                           addr142:
                           return §§pop();
                        }
                     }
                     return 0.3;
                  }
                  §§goto(addr98);
                  §§push(this._goodObjectVo);
               }
            }
            §§goto(addr144);
         }
         §§goto(addr143);
      }
      
      public function get imageData() : BriskDynaVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
         if(_loc4_ || Boolean(_loc3_))
         {
            §§push(this._goodObjectVo);
            if(!(_loc5_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     §§push(this._goodObjectVo);
                  }
               }
               else if(this._inventoryImprovementVo)
               {
                  if(!_loc5_)
                  {
                     §§goto(addr142);
                  }
               }
               addr150:
               return null;
               addr149:
            }
            if(§§pop().config.isEventGood)
            {
               if(_loc4_)
               {
                  §§push(this._eventGfxId);
                  if(_loc4_)
                  {
                     §§push(§§pop().toString());
                     if(!_loc5_)
                     {
                        _loc3_ = §§pop();
                        addr90:
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           §§push(this._eventGfxId);
                        }
                     }
                     else
                     {
                        addr100:
                        _loc3_ = §§pop();
                        if(!_loc5_)
                        {
                           §§push("gui_resources_icons");
                           if(!_loc5_)
                           {
                              _loc1_ = §§pop();
                              if(_loc5_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§goto(addr149);
                        }
                     }
                     addr127:
                     _loc2_ = §§pop() + "_medium";
                     addr118:
                  }
                  §§push(§§pop() + "_gui_resources_icons");
                  if(_loc4_)
                  {
                     _loc1_ = §§pop();
                     if(!(_loc4_ || Boolean(_loc1_)))
                     {
                        addr142:
                        return ImprovementLayerProxy.improvementGfx(this._inventoryImprovementVo.improvementVo.config);
                     }
                     §§goto(addr90);
                  }
                  addr112:
                  §§push(§§pop() + this._goodObjectVo.gfxId);
                  if(_loc4_)
                  {
                     §§goto(addr118);
                  }
                  §§goto(addr127);
               }
               return new BriskDynaVo(_loc1_,_loc2_,_loc3_);
            }
            §§push(null);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§goto(addr100);
               §§push(§§pop());
            }
            §§goto(addr150);
         }
         §§push("ressource_");
         if(!_loc5_)
         {
            §§goto(addr112);
         }
         §§goto(addr127);
      }
      
      public function getBackgroundPrintByIndex(param1:int) : BriskDynaVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:* = null;
         if(_loc5_ || Boolean(param1))
         {
            §§push(this._goodObjectVo);
            if(_loc5_)
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     addr173:
                     §§push("gui_popups_storagePopup");
                     if(!_loc4_)
                     {
                        _loc2_ = §§pop();
                        if(_loc5_)
                        {
                           addr98:
                           §§push("ressource_cardboard1_small");
                           if(_loc5_)
                           {
                              _loc3_ = §§pop();
                              if(_loc5_ || Boolean(_loc3_))
                              {
                              }
                              addr137:
                              §§push(this._goodObjectVo);
                              if(_loc5_)
                              {
                                 §§push(§§pop().config);
                                 if(_loc5_ || Boolean(param1))
                                 {
                                    §§goto(addr185);
                                 }
                                 addr184:
                                 addr185:
                                 §§push(§§pop().isSpecialGood);
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          §§push("specialgood_cardBoard_small");
                                          if(_loc4_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr189:
                                          _loc3_ = §§pop();
                                       }
                                       §§goto(addr190);
                                    }
                                    addr181:
                                    §§push(this._goodObjectVo);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                 }
                                 addr190:
                                 return new BriskDynaVo(_loc2_,_loc3_);
                                 §§push(§§pop().isEventGood);
                              }
                           }
                           _loc3_ = §§pop();
                           if(!_loc4_)
                           {
                              §§goto(addr137);
                           }
                           §§goto(addr181);
                        }
                        addr188:
                        §§goto(addr189);
                        §§push("eventgood_cardBoard_small");
                     }
                     _loc3_ = §§pop();
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§goto(addr181);
                     }
                     §§goto(addr190);
                  }
               }
               else if(this._inventoryImprovementVo)
               {
                  if(_loc5_ || Boolean(param1))
                  {
                     return ImprovementLayerProxy.improvementBackground(this._inventoryImprovementVo.improvementVo.config.quality);
                  }
               }
               return null;
            }
            §§goto(addr184);
            §§push(§§pop().config);
         }
         §§push(param1);
         if(!_loc4_)
         {
            §§push(1);
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop() > §§pop())
               {
                  if(_loc5_)
                  {
                     §§push(param1);
                     if(!_loc4_)
                     {
                        §§push(3);
                        if(_loc5_ || Boolean(this))
                        {
                        }
                        addr113:
                        if(§§pop() % §§pop() == 0)
                        {
                           if(_loc5_ || Boolean(this))
                           {
                              §§push("ressource_cardboard2_small");
                              if(!(_loc4_ && Boolean(_loc3_)))
                              {
                                 addr129:
                                 _loc3_ = §§pop();
                                 if(_loc4_ && Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr173);
                           }
                        }
                     }
                  }
                  §§goto(addr188);
               }
               §§goto(addr137);
            }
            §§push(§§pop() % §§pop());
            if(_loc5_)
            {
               §§push(0);
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§push("ressource_cardboard3_small");
                        if(_loc5_)
                        {
                           §§goto(addr98);
                        }
                        else
                        {
                           §§goto(addr129);
                        }
                     }
                     §§goto(addr190);
                  }
                  else
                  {
                     §§push(param1);
                  }
                  §§goto(addr137);
               }
            }
         }
         §§goto(addr113);
         §§push(2);
      }
      
      public function get backgroundTooltip() : String
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:Vector.<String> = null;
         var _loc5_:* = null;
         var _loc6_:ConfigPlayfieldItemDTO = null;
         var _loc7_:* = null;
         var _loc8_:Vector.<String> = null;
         var _loc9_:* = null;
         var _loc10_:ConfigPlayfieldItemDTO = null;
         var _loc11_:* = null;
         if(!(_loc14_ && Boolean(_loc3_)))
         {
            §§push(this._goodObjectVo);
            if(!(_loc14_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!_loc14_)
                  {
                     addr211:
                     §§push(this._goodObjectVo);
                     if(_loc15_ || Boolean(this))
                     {
                        §§push(§§pop().config);
                        if(!_loc14_)
                        {
                           §§push(§§pop().isKey);
                           if(_loc15_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc14_)
                                 {
                                    §§push(LocaUtils.getString("rcl.tooltips.storageBook","rcl.tooltips.storageBook.residentChangePermit"));
                                    if(!(_loc14_ && Boolean(_loc2_)))
                                    {
                                       return §§pop();
                                    }
                                 }
                                 §§goto(addr150);
                              }
                           }
                           addr109:
                           if(§§pop())
                           {
                              addr209:
                              if(!_loc14_)
                              {
                                 §§push(LocaUtils);
                                 §§push("rcl.citysquarequests.");
                                 if(_loc15_)
                                 {
                                    §§push(§§pop() + this._eventLocaleId);
                                 }
                                 §§push("rcl.citysquarequests.");
                                 if(_loc15_ || Boolean(_loc2_))
                                 {
                                    §§push(this._eventLocaleId);
                                    if(!_loc14_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc14_)
                                       {
                                          §§push(§§pop() + ".goods.tooltip.");
                                          if(_loc14_ && Boolean(_loc1_))
                                          {
                                          }
                                       }
                                       addr147:
                                       §§push(§§pop().getString(§§pop(),§§pop()));
                                       if(!_loc14_)
                                       {
                                          addr150:
                                          return §§pop();
                                       }
                                       addr180:
                                       §§push(§§pop());
                                    }
                                    addr146:
                                    §§goto(addr147);
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§goto(addr146);
                                 §§push(this._goodObjectVo.localeId);
                              }
                              §§push(this._goodObjectVo);
                           }
                           else
                           {
                              §§push(LocaUtils);
                              §§push("rcl.goods.goodname");
                              §§push("rcl.goods.goodname.");
                              if(_loc15_ || Boolean(_loc1_))
                              {
                                 §§push(§§pop() + this._goodObjectVo.localeId);
                              }
                              §§push(§§pop().getString(§§pop(),§§pop()));
                              if(_loc15_ || Boolean(_loc3_))
                              {
                                 §§goto(addr180);
                              }
                           }
                           _loc1_ = §§pop();
                           if(_loc14_ && Boolean(this))
                           {
                           }
                           addr201:
                           _loc3_ = "";
                           addr200:
                           if(_loc15_ || Boolean(_loc1_))
                           {
                              §§goto(addr209);
                           }
                           _loc4_ = new Vector.<String>();
                           var _loc12_:* = 0;
                           var _loc13_:* = this._goodObjectVo.producer;
                           loop0:
                           while(true)
                           {
                              §§push(§§hasnext(_loc13_,_loc12_));
                              if(_loc15_ || Boolean(_loc3_))
                              {
                                 if(§§pop())
                                 {
                                    _loc6_ = §§nextvalue(_loc12_,_loc13_);
                                    if(!(_loc14_ && Boolean(_loc3_)))
                                    {
                                       §§push(LocaUtils);
                                       §§push("rcl.playfielditems.name");
                                       §§push("rcl.playfielditems.name.");
                                       if(_loc15_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop() + _loc6_.localeId);
                                       }
                                       §§push(§§pop().getString(§§pop(),§§pop()));
                                       if(!(_loc14_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop());
                                       }
                                       _loc5_ = §§pop();
                                       if(_loc14_ && Boolean(_loc3_))
                                       {
                                          continue;
                                       }
                                    }
                                    if(_loc4_.indexOf(_loc5_) == -1)
                                    {
                                       if(!_loc14_)
                                       {
                                          _loc4_.push(_loc5_);
                                       }
                                    }
                                    continue;
                                 }
                                 if(_loc15_ || Boolean(_loc1_))
                                 {
                                    if(!(_loc14_ && Boolean(_loc1_)))
                                    {
                                       if(_loc15_ || Boolean(this))
                                       {
                                          _loc12_ = 0;
                                          if(_loc15_)
                                          {
                                             _loc13_ = _loc4_;
                                             if(!(_loc14_ && Boolean(_loc3_)))
                                             {
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc13_,_loc12_));
                                                   break loop0;
                                                }
                                                addr401:
                                             }
                                             while(true)
                                             {
                                                §§goto(addr401);
                                             }
                                             addr384:
                                          }
                                       }
                                       addr609:
                                       §§push(this.goodObjectVo.config.isConstructionGood);
                                       if(_loc15_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc15_)
                                             {
                                                §§push(LocaUtils.getString("rcl.tooltips.storageBook","rcl.tooltips.storageBook.detailInfo.constructionGood",[_loc1_,_loc2_]));
                                                if(!_loc14_)
                                                {
                                                   return §§pop();
                                                }
                                             }
                                             else
                                             {
                                                addr661:
                                                §§push(_loc3_);
                                                if(_loc15_)
                                                {
                                                   addr666:
                                                   addr665:
                                                   if(§§pop() == " - ")
                                                   {
                                                      if(!_loc14_)
                                                      {
                                                         §§push(LocaUtils);
                                                         §§push("rcl.tooltips.storageBook");
                                                         §§push("rcl.tooltips.storageBook.detailInfo.");
                                                         if(!_loc14_)
                                                         {
                                                            §§push(§§pop() + this._goodObjectVo.localeId);
                                                         }
                                                         §§push(§§pop().getString(§§pop(),§§pop()));
                                                         if(_loc15_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   return LocaUtils.getString("rcl.tooltips.storageBook","rcl.tooltips.storageBook.detailInfo",[_loc1_,_loc2_,_loc3_]);
                                                }
                                             }
                                             return §§pop();
                                          }
                                          §§push(_loc2_);
                                          if(_loc15_)
                                          {
                                             §§push(" - ");
                                             if(_loc15_)
                                             {
                                                §§push(§§pop() == §§pop());
                                                if(_loc15_ || Boolean(this))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr666);
                                                }
                                             }
                                             §§goto(addr665);
                                          }
                                          return §§pop();
                                       }
                                       §§pop();
                                       if(_loc15_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr661);
                                       }
                                       §§goto(addr666);
                                    }
                                    addr404:
                                    if(_loc15_)
                                    {
                                       addr417:
                                       if(this._goodObjectVo.consumer.length > 0)
                                       {
                                          if(_loc15_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          _loc3_ = " - ";
                                       }
                                       §§goto(addr609);
                                    }
                                    _loc8_ = new Vector.<String>();
                                    if(_loc15_)
                                    {
                                       §§push(0);
                                       if(!(_loc14_ && Boolean(_loc3_)))
                                       {
                                          _loc12_ = §§pop();
                                          if(!_loc14_)
                                          {
                                             _loc13_ = this._goodObjectVo.consumer;
                                             loop3:
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc13_,_loc12_));
                                                if(!_loc14_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      _loc10_ = §§nextvalue(_loc12_,_loc13_);
                                                      if(!_loc14_)
                                                      {
                                                         §§push(LocaUtils);
                                                         §§push("rcl.playfielditems.name");
                                                         §§push("rcl.playfielditems.name.");
                                                         if(_loc15_ || Boolean(this))
                                                         {
                                                            §§push(§§pop() + _loc10_.localeId);
                                                         }
                                                         §§push(§§pop().getString(§§pop(),§§pop()));
                                                         if(!(_loc14_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(§§pop());
                                                         }
                                                         _loc9_ = §§pop();
                                                         if(_loc15_ || Boolean(this))
                                                         {
                                                            if(_loc8_.indexOf(_loc9_) != -1)
                                                            {
                                                               continue;
                                                            }
                                                            if(!(_loc15_ || Boolean(_loc3_)))
                                                            {
                                                               continue;
                                                            }
                                                         }
                                                      }
                                                      _loc8_.push(_loc9_);
                                                      continue;
                                                   }
                                                   if(_loc15_ || Boolean(_loc3_))
                                                   {
                                                      if(_loc15_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                      addr534:
                                                      _loc13_ = _loc8_;
                                                      if(!(_loc14_ && Boolean(_loc1_)))
                                                      {
                                                         addr600:
                                                         while(true)
                                                         {
                                                            §§push(§§hasnext(_loc13_,_loc12_));
                                                            break loop3;
                                                         }
                                                         addr600:
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(_loc11_);
                                                         if(!_loc14_)
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(§§pop());
                                                               if(!(_loc14_ && Boolean(_loc2_)))
                                                               {
                                                                  _loc3_ = §§pop();
                                                                  if(_loc15_)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                     }
                                                                     addr583:
                                                                  }
                                                                  §§goto(addr600);
                                                               }
                                                            }
                                                            addr572:
                                                         }
                                                         addr592:
                                                         while(true)
                                                         {
                                                            §§push(", ");
                                                            addr593:
                                                            while(true)
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc15_)
                                                               {
                                                                  §§push(§§pop() + _loc11_);
                                                               }
                                                               §§push(§§pop());
                                                               addr599:
                                                               while(true)
                                                               {
                                                                  _loc3_ = §§pop();
                                                                  §§goto(addr600);
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr569:
                                                   }
                                                   if(_loc14_)
                                                   {
                                                   }
                                                   §§goto(addr666);
                                                }
                                                break;
                                             }
                                             while(true)
                                             {
                                                if(§§pop())
                                                {
                                                   §§push(§§nextvalue(_loc12_,_loc13_));
                                                   if(_loc15_)
                                                   {
                                                      _loc11_ = §§pop();
                                                      if(_loc15_)
                                                      {
                                                         §§push(_loc3_);
                                                         if(_loc15_)
                                                         {
                                                            §§push("");
                                                            if(_loc15_ || Boolean(_loc3_))
                                                            {
                                                               if(§§pop() == §§pop())
                                                               {
                                                                  if(!_loc14_)
                                                                  {
                                                                     §§goto(addr569);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(_loc3_);
                                                                  if(_loc14_ && Boolean(_loc1_))
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr599);
                                                            }
                                                            §§goto(addr593);
                                                         }
                                                         §§goto(addr572);
                                                      }
                                                      §§goto(addr583);
                                                   }
                                                   §§goto(addr592);
                                                }
                                                §§goto(addr602);
                                             }
                                          }
                                          if(!(_loc14_ && Boolean(this)))
                                          {
                                             §§push(0);
                                          }
                                          §§goto(addr666);
                                       }
                                       _loc12_ = §§pop();
                                       if(_loc15_)
                                       {
                                          §§goto(addr534);
                                       }
                                       §§goto(addr603);
                                    }
                                    §§goto(addr609);
                                 }
                                 §§goto(addr404);
                              }
                              break;
                           }
                           while(true)
                           {
                              if(!§§pop())
                              {
                                 §§goto(addr403);
                              }
                              else
                              {
                                 §§push(§§nextvalue(_loc12_,_loc13_));
                                 if(_loc15_ || Boolean(_loc2_))
                                 {
                                    _loc7_ = §§pop();
                                    if(!_loc15_)
                                    {
                                       continue;
                                    }
                                    §§push(_loc2_);
                                    if(_loc15_ || Boolean(_loc1_))
                                    {
                                       §§push("");
                                       if(!_loc14_)
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(_loc14_)
                                             {
                                                continue;
                                             }
                                             §§push(_loc7_);
                                             if(_loc15_ || Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          else
                                          {
                                             §§push(_loc2_);
                                             if(_loc15_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          addr400:
                                          _loc2_ = §§pop();
                                          continue;
                                       }
                                       addr394:
                                       §§push(§§pop() + §§pop());
                                       if(_loc15_)
                                       {
                                          §§push(§§pop() + _loc7_);
                                       }
                                       §§goto(addr400);
                                       §§push(§§pop());
                                    }
                                    §§goto(addr394);
                                    §§push(", ");
                                 }
                                 §§push(§§pop());
                                 if(!_loc14_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc14_ && Boolean(_loc2_))
                                    {
                                       continue;
                                    }
                                    §§goto(addr384);
                                 }
                                 else
                                 {
                                    §§goto(addr400);
                                 }
                              }
                           }
                        }
                        addr108:
                        §§goto(addr109);
                        §§push(§§pop().isEventGood);
                     }
                     if(§§pop().producer.length > 0)
                     {
                        §§goto(addr109);
                     }
                     else
                     {
                        §§push(" - ");
                        if(_loc15_ || Boolean(this))
                        {
                           _loc2_ = §§pop();
                        }
                     }
                     §§goto(addr417);
                  }
                  §§push(this._goodObjectVo);
                  if(_loc14_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr211);
               }
               else
               {
                  §§push("");
               }
               return §§pop();
            }
            §§goto(addr108);
            §§push(§§pop().config);
         }
         §§push("");
         if(_loc15_ || Boolean(_loc3_))
         {
            _loc2_ = §§pop();
            if(!_loc14_)
            {
               §§goto(addr200);
            }
            §§goto(addr109);
         }
         §§goto(addr201);
      }
      
      public function badgeData() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(this._inventoryImprovementVo)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            return null;
         }
         return ImprovementLayerProxy.improvementQualityBadge(this._inventoryImprovementVo.improvementVo.config.quality);
      }
      
      public function get configId() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._goodObjectVo);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(!(_loc2_ || _loc1_))
                  {
                     §§goto(addr74);
                  }
               }
               else
               {
                  §§push(this._inventoryImprovementVo);
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§push(this._inventoryImprovementVo);
                        }
                     }
                     addr74:
                     return 0;
                  }
                  §§push(§§pop().improvementVo.config.id);
               }
               §§goto(addr73);
            }
            addr42:
            §§push(§§pop().config.id);
            if(_loc2_ || _loc1_)
            {
               return §§pop();
            }
            addr73:
            return §§pop();
         }
         §§goto(addr42);
         §§push(this._goodObjectVo);
      }
      
      public function get goodObjectVo() : GoodObjectVo
      {
         return this._goodObjectVo;
      }
      
      public function set goodObjectVo(param1:GoodObjectVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._goodObjectVo = param1;
         }
      }
      
      public function set inventoryImprovementVo(param1:InventoryImprovementVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._inventoryImprovementVo = param1;
         }
      }
      
      public function set eventGfxId(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._eventGfxId = param1;
         }
      }
      
      public function set eventLocaleId(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._eventLocaleId = param1;
         }
      }
   }
}

