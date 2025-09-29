package net.bigpoint.cityrama.model.field.vo
{
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedStackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.NeedStackDTO;
   import net.bigpoint.cityrama.model.shop.NeedVo;
   
   public class ShopFieldObjectVo extends BillboardObjectVo
   {
      private var _formerPosition:Cuboid;
      
      private var _satisfiesThisNeed:Boolean;
      
      private var _residentialRollOver:Boolean;
      
      private var _globalMoodModifier:Number = 1;
      
      public function ShopFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super(param1);
         }
      }
      
      public function get isIdle() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this.isOperational);
         if(_loc1_ || _loc2_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get isAlmostEmpty() : Boolean
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc1_:ConfigNeedDTO = null;
         var _loc2_:ConfigNeedStackDTO = null;
         var _loc3_:* = false;
         var _loc4_:NeedStackDTO = null;
         if(!(_loc12_ && Boolean(this)))
         {
            if(_buildingDTO == null)
            {
               if(!(_loc12_ && Boolean(_loc1_)))
               {
                  return false;
               }
            }
         }
         var _loc5_:int = 0;
         var _loc6_:* = this.possibleNeedSatisfier;
         do
         {
            loop0:
            for each(_loc1_ in _loc6_)
            {
               if(!(_loc11_ || _loc3_))
               {
                  break;
               }
               var _loc7_:int = 0;
               if(_loc12_)
               {
                  continue;
               }
               var _loc8_:* = _loc1_.requiredGoods;
               loop1:
               while(true)
               {
                  for each(_loc2_ in _loc8_)
                  {
                     if(!_loc12_)
                     {
                        §§push(true);
                        if(_loc11_)
                        {
                           _loc3_ = §§pop();
                           if(!_loc12_)
                           {
                              var _loc9_:int = 0;
                              if(!(_loc12_ && Boolean(this)))
                              {
                                 for each(_loc4_ in this.sellableNeedStack)
                                 {
                                    §§push(_loc4_.configId);
                                    if(!_loc12_)
                                    {
                                       §§push(§§pop() == _loc2_.id);
                                       if(_loc11_ || Boolean(_loc2_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc11_)
                                             {
                                                §§pop();
                                                if(!(_loc11_ || _loc3_))
                                                {
                                                   continue;
                                                }
                                                §§push(_loc4_.amount);
                                             }
                                          }
                                       }
                                       addr159:
                                       if(§§pop())
                                       {
                                          if(!(_loc12_ && Boolean(this)))
                                          {
                                             addr168:
                                             _loc3_ = false;
                                          }
                                       }
                                       continue;
                                    }
                                    §§push(§§pop() < Math.abs(_loc2_.configOutout.outputAmount * this._globalMoodModifier) + 3);
                                    if(_loc11_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr159);
                                    }
                                    §§goto(addr168);
                                 }
                              }
                              if(_loc12_ && _loc3_)
                              {
                                 continue loop1;
                              }
                              §§push(_loc3_);
                              if(!(_loc12_ && _loc3_))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc11_ || Boolean(_loc2_))
                                    {
                                       break loop1;
                                    }
                                 }
                                 continue loop1;
                              }
                           }
                           break loop1;
                        }
                        §§goto(addr204);
                     }
                     break loop1;
                  }
                  continue loop0;
               }
               addr204:
               return §§pop();
               §§push(false);
            }
            return true;
         }
         while(!_loc11_);
         
         return true;
      }
      
      public function get sellableNeedStack() : Vector.<NeedStackDTO>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(_buildingDTO == null)
            {
               if(_loc2_)
               {
               }
            }
            return _buildingDTO.needProductStock;
         }
         return new Vector.<NeedStackDTO>();
      }
      
      public function get isOperational() : Boolean
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc1_:ConfigNeedDTO = null;
         var _loc2_:ConfigNeedStackDTO = null;
         var _loc3_:* = false;
         var _loc4_:NeedStackDTO = null;
         var _loc5_:int = 0;
         var _loc6_:* = this.possibleNeedSatisfier;
         do
         {
            loop0:
            for each(_loc1_ in _loc6_)
            {
               if(!_loc12_)
               {
                  break;
               }
               var _loc7_:int = 0;
               if(_loc12_)
               {
                  var _loc8_:* = _loc1_.requiredGoods;
                  loop1:
                  while(true)
                  {
                     for each(_loc2_ in _loc8_)
                     {
                        if(!_loc11_)
                        {
                           §§push(true);
                           if(!_loc12_)
                           {
                              break loop1;
                           }
                           _loc3_ = §§pop();
                           if(!(_loc12_ || _loc3_))
                           {
                              §§push(false);
                              break loop1;
                           }
                           var _loc9_:int = 0;
                           if(!(_loc11_ && Boolean(_loc2_)))
                           {
                              for each(_loc4_ in this.sellableNeedStack)
                              {
                                 §§push(_loc4_.configId);
                                 if(_loc12_ || Boolean(this))
                                 {
                                    §§push(§§pop() == _loc2_.id);
                                    if(!_loc11_)
                                    {
                                       §§push(§§pop());
                                       if(_loc12_)
                                       {
                                          §§push(§§pop());
                                          if(!_loc11_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc11_ && Boolean(this))
                                                {
                                                }
                                             }
                                             addr140:
                                             §§push(§§pop());
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc12_ || Boolean(_loc1_))
                                             {
                                                §§pop();
                                                if(!_loc12_)
                                                {
                                                   continue;
                                                }
                                                addr152:
                                                §§push(_loc4_.amount);
                                             }
                                          }
                                       }
                                       addr170:
                                       if(§§pop())
                                       {
                                          if(_loc12_)
                                          {
                                             addr174:
                                             _loc3_ = false;
                                          }
                                       }
                                       continue;
                                    }
                                    §§pop();
                                    if(_loc12_)
                                    {
                                       §§push(_loc4_.amount);
                                       if(_loc12_ || _loc3_)
                                       {
                                          §§push(§§pop());
                                          if(_loc12_)
                                          {
                                             §§goto(addr140);
                                          }
                                          §§goto(addr174);
                                       }
                                    }
                                    §§goto(addr152);
                                 }
                                 §§push(§§pop() >= Math.abs(_loc2_.configOutout.outputAmount * this._globalMoodModifier));
                                 if(_loc12_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr170);
                                 }
                                 §§goto(addr174);
                              }
                           }
                           if(_loc12_)
                           {
                              §§push(_loc3_);
                              if(!(_loc11_ && _loc3_))
                              {
                                 if(!§§pop())
                                 {
                                    continue loop1;
                                 }
                                 if(!(_loc12_ || Boolean(_loc1_)))
                                 {
                                    continue loop1;
                                 }
                              }
                              break loop1;
                           }
                        }
                     }
                     continue loop0;
                  }
                  return §§pop();
               }
            }
            §§push(_buildingDTO.needProductStock == null);
            if(_loc12_)
            {
               §§push(!§§pop());
            }
            return §§pop();
         }
         while(!(_loc12_ || Boolean(_loc2_)));
         
         return true;
      }
      
      public function get possibleNeedSatisfier() : Vector.<ConfigNeedDTO>
      {
         return configPlayfieldItemVo.needShopConfigs;
      }
      
      public function get satisfyRange() : Rectangle
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigNeedDTO = null;
         var _loc1_:Rectangle = new Rectangle(0,0,0,0);
         for each(_loc2_ in this.possibleNeedSatisfier)
         {
            if(_loc6_ || Boolean(_loc2_))
            {
               if(_loc1_.width < _loc2_.buffRangeX * 2 + configPlayfieldItemVo.sizeX)
               {
                  if(_loc6_)
                  {
                  }
                  addr99:
                  _loc1_.height = _loc2_.buffRangeY * 2 + configPlayfieldItemVo.sizeY;
                  continue;
               }
               addr80:
               if(_loc1_.height >= _loc2_.buffRangeY * 2 + configPlayfieldItemVo.sizeY)
               {
                  continue;
               }
               if(_loc5_)
               {
                  continue;
               }
               §§goto(addr99);
            }
            _loc1_.width = _loc2_.buffRangeX * 2 + configPlayfieldItemVo.sizeX;
            if(_loc5_ && Boolean(this))
            {
               continue;
            }
            §§goto(addr80);
         }
         return _loc1_;
      }
      
      public function setFulfillsThisNeed(param1:ResidentialFieldObjectVo = null, param2:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:NeedVo = null;
         if(_loc6_ || Boolean(param1))
         {
            if(param1 != null)
            {
               if(_loc6_)
               {
               }
               addr31:
               for each(_loc3_ in param1.residentialNeeds)
               {
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     if(_loc3_.shopConfigIds.indexOf(configPlayfieldItemVo.id) == -1)
                     {
                        continue;
                     }
                     if(!_loc7_)
                     {
                        this._satisfiesThisNeed = true;
                        if(_loc7_ && Boolean(param1))
                        {
                        }
                     }
                     this._residentialRollOver = param2;
                  }
               }
            }
            else
            {
               this._satisfiesThisNeed = false;
               if(_loc6_ || Boolean(_loc3_))
               {
                  this._residentialRollOver = false;
               }
            }
            return;
         }
         this._satisfiesThisNeed = false;
         §§goto(addr31);
      }
      
      public function get formerPosition() : Cuboid
      {
         return this._formerPosition;
      }
      
      public function set formerPosition(param1:Cuboid) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._formerPosition = param1;
         }
      }
      
      public function get satisfiesThisNeed() : Boolean
      {
         return this._satisfiesThisNeed;
      }
      
      public function get residentialRollOver() : Boolean
      {
         return this._residentialRollOver;
      }
      
      public function get globalMoodModifier() : Number
      {
         return this._globalMoodModifier;
      }
      
      public function set globalMoodModifier(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._globalMoodModifier = param1;
         }
      }
      
      public function get maxLevel() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(buildingDTO == null)
            {
               if(_loc1_ || _loc1_)
               {
               }
            }
            else if(!buildingDTO.config.upgradeable)
            {
               §§push(currentLevel);
            }
            §§goto(addr68);
            return §§pop();
         }
         §§push(1);
         if(!(_loc2_ && Boolean(this)))
         {
            return §§pop();
         }
         §§goto(addr65);
      }
      
      public function get instantUpgradeStartCosts() : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:ConfigPhaseDTO = null;
         var _loc2_:ConfigOutputDTO = null;
         for each(_loc1_ in configPlayfieldItemVo.activePhases)
         {
            if(_loc7_)
            {
               if(_loc1_.phaseType == ServerPhaseTypes.INSTANT_UPGRADE)
               {
                  if(_loc7_)
                  {
                     var _loc5_:int = 0;
                     if(_loc7_)
                     {
                        var _loc6_:* = _loc1_.listEntryOutputs;
                        loop1:
                        while(true)
                        {
                           for each(_loc2_ in _loc6_)
                           {
                              if(_loc7_)
                              {
                                 §§push(_loc2_.type);
                                 if(_loc7_)
                                 {
                                    §§push(ServerOutputConstants.RESOURCE);
                                    if(!_loc8_)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc7_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc7_)
                                             {
                                                §§pop();
                                                if(!_loc8_)
                                                {
                                                   addr105:
                                                   §§push(_loc2_.resourceConfig);
                                                   if(_loc7_)
                                                   {
                                                      §§push(§§pop());
                                                   }
                                                   §§push(§§pop().type);
                                                }
                                                break loop1;
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc7_ || Boolean(_loc1_))
                                          {
                                          }
                                          break loop1;
                                       }
                                       continue loop1;
                                    }
                                    addr108:
                                    if(§§pop() == §§pop())
                                    {
                                       if(!_loc8_)
                                       {
                                          break loop1;
                                       }
                                    }
                                    continue loop1;
                                 }
                                 §§goto(addr108);
                                 §§push(ServerResConst.RESOURCE_REALCURRENCY);
                              }
                              §§goto(addr105);
                              §§push(_loc2_.resourceConfig);
                           }
                        }
                        return Math.abs(_loc2_.outputAmount);
                     }
                  }
               }
            }
         }
         return 0;
      }
   }
}

