package net.bigpoint.cityrama.model.improvement
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.common.vo.RewardImprovementItemComponentVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementBoosterpackVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigBoosterDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigRewardDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ImprovementStoreProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ImprovementStoreProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "ImprovementStoreProxy";
      }
      
      private var _improvementBoosterPacks:Vector.<ImprovementBoosterpackVo>;
      
      private var _rewardDTOs:Vector.<ConfigRewardDTO>;
      
      private var _boughtImprovementPackVo:ImprovementBoosterpackVo;
      
      public function ImprovementStoreProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super(param1,param2);
         }
      }
      
      private static function sortNumericField(param1:RewardItemComponentVo, param2:RewardItemComponentVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(param1.sortint);
            if(!_loc4_)
            {
               §§push(param2.sortint);
               if(!_loc4_)
               {
                  if(§§pop() < §§pop())
                  {
                     addr65:
                     if(!_loc4_)
                     {
                        §§push(1);
                        if(!(_loc3_ || Boolean(param1)))
                        {
                           addr60:
                           §§push(param2.sortint);
                        }
                     }
                     §§push(-1);
                     if(_loc4_ && ImprovementStoreProxy)
                     {
                        §§goto(addr75);
                     }
                  }
                  else
                  {
                     §§push(param1.sortint);
                     if(!_loc4_)
                     {
                        §§goto(addr60);
                     }
                  }
                  return §§pop();
               }
               if(§§pop() > §§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr65);
                  }
                  §§goto(addr75);
               }
            }
            return §§pop();
         }
         addr75:
         0;
         return §§pop();
      }
      
      private static function sortBySortingTag(param1:ImprovementBoosterpackVo, param2:ImprovementBoosterpackVo) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1.orderID);
         if(!(_loc3_ && _loc3_))
         {
            §§push(§§pop() - param2.orderID);
         }
         return §§pop();
      }
      
      public function setRewardData(param1:Vector.<ConfigRewardDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._rewardDTOs = param1;
            if(_loc2_)
            {
            }
            §§goto(addr29);
         }
         facade.sendNotification(ApplicationNotificationConstants.IMPROVEMENT_STORE_UPDATE_REWARDS);
         addr29:
      }
      
      public function getRewardData() : Vector.<RewardImprovementItemComponentVo>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:Object = null;
         var _loc3_:BriskDynaVo = null;
         var _loc4_:ConfigRewardDTO = null;
         var _loc5_:* = 0;
         var _loc1_:Vector.<RewardImprovementItemComponentVo> = new Vector.<RewardImprovementItemComponentVo>();
         for each(_loc4_ in this._rewardDTOs)
         {
            if(!_loc4_.improvementConfig)
            {
               continue;
            }
            if(_loc9_)
            {
               §§push(0);
               if(_loc9_ || Boolean(this))
               {
                  _loc5_ = §§pop();
                  if(_loc8_ && Boolean(_loc3_))
                  {
                     continue;
                  }
               }
               loop1:
               while(§§pop() < _loc4_.outputAmount)
               {
                  _loc2_ = new Object();
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     _loc2_.factor = _loc4_.doubled ? 2 : 1;
                     if(!_loc8_)
                     {
                        _loc2_.type = RewardItemComponentVo.TYPE_IMPROVEMENT;
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           _loc2_.quality = _loc4_.improvementConfig.quality;
                           if(!(_loc8_ && Boolean(this)))
                           {
                              _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                              if(_loc9_ || Boolean(_loc3_))
                              {
                              }
                           }
                           addr145:
                           _loc3_ = ImprovementLayerProxy.improvementGfx(_loc4_.improvementConfig);
                           if(!(_loc8_ && Boolean(this)))
                           {
                              _loc2_.itemIcon = _loc3_.dynaBmpName;
                              if(!(_loc8_ && Boolean(_loc1_)))
                              {
                                 _loc2_.itemIconLib = _loc3_.dynaLibName;
                                 addr217:
                                 if(!(_loc8_ && Boolean(_loc2_)))
                                 {
                                    _loc2_.price = 1;
                                    if(!(_loc8_ && Boolean(_loc1_)))
                                    {
                                       _loc2_.configID = _loc4_.improvementConfig.id;
                                       if(_loc9_)
                                       {
                                          _loc1_.push(new RewardImprovementItemComponentVo(_loc2_));
                                          if(_loc8_ && Boolean(_loc3_))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 while(true)
                                 {
                                    continue loop1;
                                 }
                                 addr217:
                              }
                           }
                           _loc5_++;
                           §§goto(addr217);
                        }
                        _loc2_.useNew = false;
                        if(_loc8_)
                        {
                        }
                        §§goto(addr145);
                     }
                     addr142:
                     _loc2_.tooltip = "";
                     §§goto(addr145);
                  }
                  _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                  if(!_loc8_)
                  {
                     §§goto(addr142);
                  }
                  §§goto(addr145);
               }
               continue;
            }
            §§goto(addr217);
         }
         return _loc1_.sort(sortNumericField);
      }
      
      public function getImprovementBoosterPacks() : Vector.<ImprovementBoosterpackVo>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(this._improvementBoosterPacks == null)
            {
               if(_loc2_)
               {
                  this.initPacks();
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            else
            {
               this.updatePacks();
            }
         }
         return this._improvementBoosterPacks;
      }
      
      private function initPacks() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:ConfigBoosterDTO = null;
         var _loc3_:ConfigOutputDTO = null;
         var _loc4_:ImprovementBoosterpackVo = null;
         var _loc5_:ImprovementBoosterpackVo = null;
         if(_loc8_ || Boolean(this))
         {
            this._improvementBoosterPacks = new Vector.<ImprovementBoosterpackVo>();
         }
         var _loc1_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc6_:int = 0;
         var _loc7_:* = _loc1_.config.improvementBoosterPacks;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(!(_loc9_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc8_)
                  {
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        if(_loc8_)
                        {
                           this._improvementBoosterPacks.sort(sortBySortingTag);
                           if(!_loc9_)
                           {
                              _loc6_ = 0;
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 _loc7_ = this._improvementBoosterPacks;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc7_,_loc6_));
                                    break loop0;
                                 }
                              }
                           }
                        }
                        §§goto(addr224);
                     }
                     §§goto(addr223);
                  }
                  §§goto(addr222);
               }
               else
               {
                  _loc2_ = §§nextvalue(_loc6_,_loc7_);
                  _loc5_ = new ImprovementBoosterpackVo();
                  _loc5_.orderID = this.getOrderID(_loc2_.tags);
                  if(!_loc9_)
                  {
                     _loc5_.gfxId = _loc2_.gfxId;
                     if(_loc9_ && Boolean(this))
                     {
                     }
                     _loc3_ = this.getPriceConfig(_loc2_);
                     addr98:
                     if(!_loc9_)
                     {
                        if(_loc3_)
                        {
                           if(_loc8_)
                           {
                              _loc5_.defaultCostConfig = _loc3_;
                              if(!_loc9_)
                              {
                                 _loc5_.currencyType = _loc3_.resourceConfig.type;
                                 if(!(_loc8_ || Boolean(_loc1_)))
                                 {
                                    continue;
                                 }
                              }
                           }
                        }
                        addr145:
                        _loc5_.config = _loc2_;
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           this._improvementBoosterPacks.push(_loc5_);
                        }
                        continue;
                     }
                     _loc5_.defaultCostUserStock = this.getCredit(_loc5_);
                     if(!(_loc8_ || Boolean(_loc2_)))
                     {
                        continue;
                     }
                     §§goto(addr145);
                  }
                  _loc5_.locaId = _loc2_.locaId;
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     _loc5_.id = _loc2_.id;
                  }
                  §§goto(addr98);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               addr222:
               addr223:
               addr224:
            }
            _loc4_ = §§nextvalue(_loc6_,_loc7_);
            _loc4_.slotId = this._improvementBoosterPacks.indexOf(_loc4_);
            continue;
            return;
         }
      }
      
      private function getOrderID(param1:Vector.<String>) : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         if(!(_loc8_ && Boolean(param1)))
         {
            if(param1 == null)
            {
               if(!_loc8_)
               {
                  §§push(0);
                  if(_loc7_ || _loc3_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr45);
            }
         }
         addr45:
         var _loc3_:* = §§pop();
         var _loc4_:* = false;
         if(_loc7_)
         {
            _loc5_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc5_);
            if(_loc7_)
            {
               while(true)
               {
                  if(§§pop() >= param1.length)
                  {
                     §§goto(addr119);
                  }
                  §§push(int(param1[_loc5_].indexOf(ServerTagConstants.CLIENT_SORT_WEIGHT)));
                  if(!(_loc7_ || Boolean(this)))
                  {
                     continue;
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           break;
                        }
                        addr119:
                        if(!_loc8_)
                        {
                           addr115:
                           §§push(_loc4_);
                        }
                        return int(param1[_loc5_].slice(_loc6_ + _loc3_,param1[_loc5_].length));
                     }
                  }
                  §§push(§§pop());
                  if(_loc7_ || _loc3_)
                  {
                     _loc6_ = §§pop();
                     if(!_loc7_)
                     {
                        continue;
                     }
                     §§push(-1);
                  }
                  if(§§pop() != §§pop())
                  {
                     if(_loc7_)
                     {
                        §§push(true);
                        if(!_loc8_)
                        {
                           _loc4_ = §§pop();
                           if(!_loc8_)
                           {
                              §§goto(addr115);
                           }
                           break;
                        }
                     }
                     break;
                  }
                  _loc5_++;
                  if(!_loc7_)
                  {
                     break;
                  }
                  continue loop0;
               }
               §§push(0);
            }
            break;
         }
         ServerTagConstants.CLIENT_SORT_WEIGHT.length;
         return §§pop();
      }
      
      private function updatePacks() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ImprovementBoosterpackVo = null;
         for each(_loc1_ in this._improvementBoosterPacks)
         {
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               _loc1_.defaultCostUserStock = this.getCredit(_loc1_);
            }
         }
      }
      
      private function getPriceConfig(param1:ConfigBoosterDTO) : ConfigOutputDTO
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:ConfigOutputDTO = null;
         var _loc3_:GameConfigProxy = null;
         var _loc4_:int = 0;
         var _loc5_:* = param1.priceConfigs;
         while(true)
         {
            for each(_loc2_ in _loc5_)
            {
               if(_loc6_ || Boolean(param1))
               {
                  §§push(_loc2_.type);
                  if(!_loc7_)
                  {
                     §§push(ServerOutputConstants.RESOURCE);
                     if(!_loc7_)
                     {
                        if(§§pop() != §§pop())
                        {
                           continue;
                        }
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(_loc2_.resourceConfig);
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              if(!§§pop())
                              {
                                 if(_loc6_ || Boolean(this))
                                 {
                                    _loc3_ = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                                    if(_loc6_)
                                    {
                                       _loc2_.resourceConfig = _loc3_.resources[_loc2_.configId];
                                    }
                                 }
                                 break;
                              }
                              §§push(_loc2_.resourceConfig);
                              if(!_loc7_)
                              {
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc6_)
                                 {
                                    §§push(_loc2_.resourceConfig);
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                    }
                                 }
                              }
                              §§push(§§pop().type);
                              if(_loc6_)
                              {
                              }
                              addr154:
                              if(§§pop() == ServerResConst.RESOURCE_VIRTUALCURRENCY)
                              {
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    break;
                                 }
                              }
                              continue;
                           }
                           addr153:
                           §§goto(addr154);
                           §§push(§§pop().type);
                        }
                     }
                     addr124:
                     §§push(§§pop() == §§pop());
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        if(!§§pop())
                        {
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              §§pop();
                              if(_loc7_)
                              {
                                 continue;
                              }
                           }
                        }
                     }
                     §§goto(addr154);
                  }
                  §§push(ServerResConst.RESOURCE_REALCURRENCY);
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     §§goto(addr124);
                  }
                  §§goto(addr154);
               }
               §§goto(addr153);
               §§push(_loc2_.resourceConfig);
            }
            return null;
         }
         return _loc2_;
      }
      
      private function getCredit(param1:ImprovementBoosterpackVo) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(_loc4_)
         {
            §§push(param1.currencyType);
            if(_loc4_)
            {
               §§goto(addr60);
            }
            addr58:
            addr60:
            §§push(ServerResConst.RESOURCE_REALCURRENCY);
            if(_loc4_)
            {
               if(§§pop() == §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(_loc2_.realCurrency);
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr70);
               }
               addr68:
               addr70:
               return §§pop();
               §§push(_loc2_.ingameCurrency);
            }
            if(§§pop() == §§pop())
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr68);
               }
            }
            return 0;
            §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
         }
         §§goto(addr58);
         §§push(param1.currencyType);
      }
      
      public function get boughtImprovementPackVo() : ImprovementBoosterpackVo
      {
         return this._boughtImprovementPackVo;
      }
      
      public function set boughtImprovementPackVo(param1:ImprovementBoosterpackVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._boughtImprovementPackVo = param1;
         }
      }
   }
}

