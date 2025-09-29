package net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo
{
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   
   public class InfoLayerConfigPlayfieldItemVo
   {
      private var _data:ConfigPlayfieldItemDTO;
      
      public function InfoLayerConfigPlayfieldItemVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super();
            if(!(_loc2_ && Boolean(param1)))
            {
               this._data = param1;
            }
         }
      }
      
      public function get moodValue() : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigOutputDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._data.globalBuffs;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_)
               {
                  §§push(_loc1_.resourceConfig);
                  if(!_loc4_)
                  {
                     if(§§pop() != null)
                     {
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           §§push(_loc1_.resourceConfig);
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                           addr103:
                           if(§§pop().type == ServerResConst.RESOURCE_HAPPINESS_NEGATIVE)
                           {
                              if(_loc5_)
                              {
                                 break;
                              }
                           }
                        }
                     }
                     continue;
                  }
                  §§push(§§pop().type);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!(_loc5_ || Boolean(_loc2_)))
                           {
                              continue;
                           }
                        }
                        else
                        {
                           §§goto(addr103);
                           §§push(_loc1_.resourceConfig);
                        }
                     }
                  }
                  §§goto(addr103);
               }
               return Math.abs(_loc1_.outputAmount);
            }
            return NaN;
         }
         return Math.abs(_loc1_.outputAmount) * -1;
      }
      
      public function get energyValue() : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ConfigOutputDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._data.globalBuffs;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  §§push(_loc1_.resourceConfig);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     if(§§pop() == null)
                     {
                        continue;
                     }
                     if(_loc4_)
                     {
                        §§push(_loc1_.resourceConfig);
                        if(!_loc5_)
                        {
                           §§push(§§pop().type);
                           if(_loc4_ || _loc3_)
                           {
                              §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                              if(!_loc5_)
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc5_ && Boolean(this))
                                    {
                                       break;
                                    }
                                 }
                              }
                              addr105:
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    break;
                                 }
                              }
                              continue;
                           }
                           addr103:
                           §§goto(addr105);
                           §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                        }
                     }
                     §§push(_loc1_.resourceConfig);
                  }
                  §§goto(addr103);
                  §§push(§§pop().type);
               }
               return Math.abs(_loc1_.outputAmount);
            }
            return NaN;
         }
         return Math.abs(_loc1_.outputAmount) * -1;
      }
      
      public function get baseharvestOutput() : ConfigOutputDTO
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:ConfigPhaseDTO = null;
         var _loc2_:ConfigOutputDTO = null;
         var _loc3_:int = 0;
         for each(_loc1_ in this._data.activePhases)
         {
            if(_loc8_)
            {
               if(_loc1_.phaseType == ServerPhaseTypes.RESIDENTIAL)
               {
                  if(_loc8_)
                  {
                     var _loc5_:int = 0;
                     if(_loc8_)
                     {
                        var _loc6_:* = _loc1_.listEntryOutputs;
                        loop1:
                        while(true)
                        {
                           for each(_loc2_ in _loc6_)
                           {
                              if(_loc8_)
                              {
                                 §§push(_loc2_.resourceConfig);
                                 if(!(_loc7_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop().type);
                                    if(_loc8_)
                                    {
                                       addr158:
                                       §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                       if(!_loc7_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc8_ || Boolean(this)))
                                          {
                                             §§pop();
                                             if(!_loc7_)
                                             {
                                                §§push(_loc2_.resourceConfig);
                                                if(_loc8_)
                                                {
                                                   §§push(§§pop().type);
                                                   if(_loc8_ || Boolean(this))
                                                   {
                                                   }
                                                   addr156:
                                                   §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                }
                                             }
                                          }
                                          §§push(§§pop());
                                          if(_loc8_)
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc7_ && Boolean(_loc1_))
                                                {
                                                }
                                                addr138:
                                                §§pop();
                                                if(!(_loc8_ || Boolean(_loc3_)))
                                                {
                                                   continue loop1;
                                                }
                                                §§push(_loc2_.resourceConfig);
                                             }
                                             addr134:
                                             §§push(§§pop());
                                          }
                                          if(!§§pop())
                                          {
                                             if(_loc8_)
                                             {
                                                §§goto(addr138);
                                             }
                                          }
                                          addr159:
                                          if(§§pop())
                                          {
                                             if(!(_loc7_ && Boolean(_loc3_)))
                                             {
                                                break loop1;
                                             }
                                          }
                                          continue loop1;
                                          break loop1;
                                       }
                                       §§goto(addr159);
                                       §§push(§§pop() == §§pop());
                                    }
                                    §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr134);
                                       }
                                       §§goto(addr138);
                                    }
                                    §§goto(addr158);
                                 }
                                 §§goto(addr156);
                                 §§push(§§pop().type);
                              }
                              break loop1;
                           }
                        }
                        return _loc2_;
                     }
                  }
               }
            }
         }
         return null;
      }
      
      public function get timerCycle() : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigPhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._data.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc4_)
               {
                  break;
               }
               if(_loc1_.phaseType == ServerPhaseTypes.RESIDENTIAL)
               {
                  if(!_loc4_)
                  {
                     break;
                  }
               }
            }
            return NaN;
         }
         return _loc1_.durationConfig.duration;
      }
      
      public function get goodsProduced() : Vector.<ConfigGoodDTO>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:ConfigOutputDTO = null;
         var _loc1_:Vector.<ConfigGoodDTO> = new Vector.<ConfigGoodDTO>();
         for each(_loc2_ in this._data.activePhases)
         {
            if(!_loc8_)
            {
               var _loc6_:int = 0;
               if(_loc9_ || Boolean(this))
               {
                  for each(_loc3_ in _loc2_.listEntryOutputs)
                  {
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        if(_loc2_.phaseType == ServerPhaseTypes.PRODUCTION_START)
                        {
                           continue;
                        }
                        if(_loc8_ && Boolean(_loc2_))
                        {
                           continue;
                        }
                     }
                     §§push(_loc3_.goodConfig);
                     if(!_loc8_)
                     {
                        §§push(§§pop() == null);
                        if(!_loc8_)
                        {
                           §§push(!§§pop());
                           if(_loc9_)
                           {
                           }
                           addr134:
                           if(§§pop())
                           {
                              if(!(_loc8_ && Boolean(_loc1_)))
                              {
                                 _loc1_.push(_loc3_.goodConfig);
                              }
                           }
                           continue;
                        }
                        if(§§pop())
                        {
                           if(!(_loc8_ && Boolean(this)))
                           {
                              §§pop();
                              if(_loc8_ && Boolean(_loc2_))
                              {
                                 continue;
                              }
                              §§push(_loc3_.goodConfig);
                           }
                           addr133:
                           §§push(!§§pop());
                        }
                        §§goto(addr134);
                     }
                     §§push(§§pop().isEventGood);
                     if(_loc9_ || Boolean(_loc2_))
                     {
                        §§goto(addr133);
                     }
                     §§goto(addr134);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function get shopRadius() : Rectangle
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:Rectangle = null;
         var _loc2_:ConfigNeedDTO = null;
         if(_loc6_ || Boolean(_loc2_))
         {
            if(this._data.needShopConfigs.length > 0)
            {
            }
            §§goto(addr134);
         }
         _loc1_ = new Rectangle();
         var _loc3_:int = 0;
         for each(_loc2_ in this._data.needShopConfigs)
         {
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               if(_loc1_.width < _loc2_.buffRangeX * 2 + this._data.sizeX)
               {
                  if(_loc5_ && Boolean(_loc3_))
                  {
                  }
               }
               addr100:
               if(_loc1_.height < _loc2_.buffRangeY * 2 + this._data.sizeY)
               {
                  if(!_loc5_)
                  {
                     addr120:
                     _loc1_.height = _loc2_.buffRangeY * 2 + this._data.sizeY;
                  }
               }
               continue;
            }
            _loc1_.width = _loc2_.buffRangeX * 2 + this._data.sizeX;
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               §§goto(addr100);
            }
            §§goto(addr120);
         }
         addr134:
         return _loc1_;
      }
      
      public function get shopMaxStock() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._data);
            if(_loc2_ || _loc1_)
            {
               §§push(Boolean(§§pop().needShopConfigs));
               if(_loc2_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(!_loc1_)
                     {
                        §§pop();
                        if(_loc2_ || _loc1_)
                        {
                           §§push(this._data);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§push(Boolean(§§pop().needShopConfigs[0].requiredGoods));
                           }
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               return NaN;
            }
            §§goto(addr84);
         }
         addr84:
         this._data;
         return §§pop().needShopConfigs[0].requiredGoods[0].maxStack;
      }
   }
}

