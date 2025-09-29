package net.bigpoint.cityrama.model.rewards
{
   import flash.utils.Dictionary;
   import mx.collections.ArrayCollection;
   import mx.collections.Sort;
   import mx.collections.SortField;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPaymentPackConst;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.level.vo.LevelUpVo;
   import net.bigpoint.cityrama.model.rewards.vo.RewardDataVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigRewardDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RewardLayerProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "RewardLayerProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "RewardLayerProxy";
      }
      
      private var _configProxy:GameConfigProxy;
      
      private var _paymentPackDetails:Dictionary;
      
      public function RewardLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super(param1,param2);
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr64);
         }
         this._configProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         if(!(_loc4_ && Boolean(this)))
         {
            this._paymentPackDetails = new Dictionary();
         }
         addr64:
      }
      
      public static function getRewardVoForLevelUp(param1:LevelUpVo) : RewardDataVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:RewardDataVo = new RewardDataVo();
         if(!(_loc4_ && Boolean(param1)))
         {
            _loc2_.styleName = "rewardLevel";
            if(_loc3_ || _loc3_)
            {
               _loc2_.rewardType = RewardDataVo.LEVELUP;
               if(_loc3_ || RewardLayerProxy)
               {
               }
               §§goto(addr109);
            }
            §§goto(addr101);
         }
         _loc2_.buttonText = LocaUtils.getString("rcl.booklayer.rewardLayer","rcl.booklayer.rewardLayer.levelUp.button");
         if(_loc3_ || RewardLayerProxy)
         {
            _loc2_.title = LocaUtils.getString("rcl.booklayer.levelUp","rcl.booklayer.levelUp.title");
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.flavourText = LocaUtils.getString("rcl.booklayer.levelUp","rcl.booklayer.levelUp.congratText",[param1.level]);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  addr101:
                  _loc2_.buttonTooltip = LocaUtils.getString("rcl.tooltips.rewardLayer","rcl.tooltips.rewardLayer.level.button");
                  if(_loc3_)
                  {
                  }
                  §§goto(addr109);
               }
            }
            §§goto(addr109);
         }
         addr109:
         _loc2_.receivedItems = param1.rewards;
         if(_loc3_)
         {
            _loc2_.drops = param1.rewardDrops;
         }
         return _loc2_;
      }
      
      public static function getRewardVoByOutputDTO(param1:ConfigOutputDTO, param2:String = "smallskin", param3:Boolean = false, param4:ConfigCityWheelBuffDTO = null) : RewardItemComponentVo
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc6_:BriskDynaVo = null;
         var _loc5_:Object = new Object();
         _loc5_.size = param2;
         if(_loc9_)
         {
            _loc5_.useNew = param3;
            if(_loc9_ || Boolean(param2))
            {
            }
            addr53:
            var _loc7_:* = 1;
            if(_loc9_ || Boolean(param1))
            {
               if(param4)
               {
                  if(_loc9_ || param3)
                  {
                     _loc5_.buffGFX = param4.gfxId;
                     if(_loc10_)
                     {
                     }
                  }
                  §§push(param4.multiplier);
                  if(_loc9_)
                  {
                     §§push(§§pop());
                  }
                  _loc7_ = §§pop();
                  if(_loc9_)
                  {
                  }
                  addr109:
                  _loc5_.type = RewardItemComponentVo.TYPE_RESOURCE;
                  if(!_loc10_)
                  {
                     _loc5_.cid = param1.resourceConfig.id;
                  }
                  §§push(param1.resourceConfig.type);
                  if(!_loc10_)
                  {
                     var _loc8_:* = §§pop();
                     if(!_loc10_)
                     {
                        loop0:
                        while(true)
                        {
                           §§push(ServerResConst.RESOURCE_REALCURRENCY);
                           if(_loc9_)
                           {
                              §§push(_loc8_);
                              if(!_loc10_)
                              {
                                 loop1:
                                 while(true)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc9_ || param3)
                                       {
                                          §§push(0);
                                          if(_loc10_)
                                          {
                                          }
                                          loop4:
                                          while(!_loc10_)
                                          {
                                             loop10:
                                             switch(§§pop())
                                             {
                                                case 0:
                                                   _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_RC;
                                                   if(_loc9_)
                                                   {
                                                      §§push(param2);
                                                      if(_loc9_ || param3)
                                                      {
                                                         _loc8_ = §§pop();
                                                         if(_loc9_ || Boolean(param2))
                                                         {
                                                            §§push(RewardItemComponentVo.SIZE_SMALL);
                                                            if(!_loc10_)
                                                            {
                                                               §§push(_loc8_);
                                                               if(!_loc10_)
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc9_ || Boolean(param2))
                                                                        {
                                                                           addr225:
                                                                           if(!_loc10_)
                                                                           {
                                                                              switch(§§pop())
                                                                              {
                                                                                 case 0:
                                                                                    _loc5_.itemIcon = "rc_icon_medium";
                                                                                    if(!_loc10_)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    addr1518:
                                                                                    _loc5_.type = RewardItemComponentVo.TYPE_ASSIST;
                                                                                    if(!(_loc10_ && param3))
                                                                                    {
                                                                                       addr1529:
                                                                                       _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          addr1579:
                                                                                          _loc8_ = param2;
                                                                                          addr1602:
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             addr1582:
                                                                                             §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                                             if(_loc9_ || RewardLayerProxy)
                                                                                             {
                                                                                                addr1591:
                                                                                                §§push(_loc8_);
                                                                                                if(_loc10_ && Boolean(param2))
                                                                                                {
                                                                                                }
                                                                                                addr1609:
                                                                                                if(§§pop() === §§pop())
                                                                                                {
                                                                                                   addr1610:
                                                                                                   §§push(1);
                                                                                                   if(_loc9_)
                                                                                                   {
                                                                                                      addr1613:
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§push(2);
                                                                                                }
                                                                                                addr1619:
                                                                                                switch(§§pop())
                                                                                                {
                                                                                                   case 0:
                                                                                                      §§push(§§findproperty(BriskDynaVo));
                                                                                                      §§push("gui_popups_rentCollector");
                                                                                                      §§push("rentCollector_small_");
                                                                                                      if(_loc9_ || param3)
                                                                                                      {
                                                                                                         §§push(§§pop() + param1.assistConfig.gfxId);
                                                                                                      }
                                                                                                      _loc6_ = new §§pop().BriskDynaVo(§§pop(),§§pop());
                                                                                                      if(_loc10_ && RewardLayerProxy)
                                                                                                      {
                                                                                                      }
                                                                                                      break;
                                                                                                   case 1:
                                                                                                      §§push(§§findproperty(BriskDynaVo));
                                                                                                      §§push("gui_popups_rentCollector");
                                                                                                      §§push("rentCollector_big_");
                                                                                                      if(_loc9_)
                                                                                                      {
                                                                                                         §§push(§§pop() + param1.assistConfig.gfxId);
                                                                                                      }
                                                                                                      _loc6_ = new §§pop().BriskDynaVo(§§pop(),§§pop());
                                                                                                }
                                                                                                if(_loc5_)
                                                                                                {
                                                                                                   if(_loc9_ || Boolean(param1))
                                                                                                   {
                                                                                                      §§goto(addr1659);
                                                                                                   }
                                                                                                }
                                                                                                addr1618:
                                                                                                addr1644:
                                                                                             }
                                                                                             addr1608:
                                                                                             §§goto(addr1609);
                                                                                             §§push(_loc8_);
                                                                                          }
                                                                                          §§push(0);
                                                                                          if(!_loc9_)
                                                                                          {
                                                                                             §§goto(addr1613);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr1605:
                                                                                          }
                                                                                          §§goto(addr1618);
                                                                                          addr1535:
                                                                                       }
                                                                                    }
                                                                                    _loc5_.itemIconLib = _loc6_.dynaLibName;
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       _loc5_.itemIcon = _loc6_.dynaBmpName;
                                                                                    }
                                                                                    §§goto(addr1644);
                                                                                 case 1:
                                                                                    _loc5_.itemIcon = "ressource_rc_big";
                                                                                    if(_loc9_ || RewardLayerProxy)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    addr938:
                                                                                    §§goto(addr1609);
                                                                                    addr847:
                                                                              }
                                                                              break;
                                                                           }
                                                                           §§goto(addr556);
                                                                        }
                                                                        continue;
                                                                     }
                                                                     continue loop0;
                                                                  }
                                                                  §§push(RewardItemComponentVo.SIZE_BIG);
                                                                  if(_loc9_ || param3)
                                                                  {
                                                                     §§push(_loc8_);
                                                                     if(!(_loc10_ && RewardLayerProxy))
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc9_ || param3)
                                                                           {
                                                                              §§push(1);
                                                                              if(!_loc9_)
                                                                              {
                                                                                 addr548:
                                                                                 if(_loc9_ || RewardLayerProxy)
                                                                                 {
                                                                                 }
                                                                                 switch(§§pop())
                                                                                 {
                                                                                    case 0:
                                                                                       _loc5_.itemIconLib = "gui_resources_icons";
                                                                                       if(_loc9_ || RewardLayerProxy)
                                                                                       {
                                                                                          §§goto(addr1034);
                                                                                       }
                                                                                       §§goto(addr1518);
                                                                                    case 1:
                                                                                       _loc5_.itemIconLib = "gui_popups_largeGoodIcons";
                                                                                       if(_loc9_ || Boolean(param1))
                                                                                       {
                                                                                          _loc5_.itemIcon = "large_" + param1.goodConfig.gfxId;
                                                                                          if(!_loc10_)
                                                                                          {
                                                                                             addr1071:
                                                                                          }
                                                                                          break;
                                                                                       }
                                                                                       §§goto(addr1529);
                                                                                 }
                                                                                 §§goto(addr1155);
                                                                                 addr522:
                                                                              }
                                                                              §§goto(addr556);
                                                                           }
                                                                           else
                                                                           {
                                                                              while(true)
                                                                              {
                                                                                 §§push(2);
                                                                                 if(_loc9_ || param3)
                                                                                 {
                                                                                    addr767:
                                                                                    while(true)
                                                                                    {
                                                                                       continue loop4;
                                                                                    }
                                                                                    addr767:
                                                                                 }
                                                                              }
                                                                              addr759:
                                                                           }
                                                                           §§goto(addr1605);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(2);
                                                                           if(_loc10_ && param3)
                                                                           {
                                                                           }
                                                                           addr1455:
                                                                           if(!(_loc10_ && RewardLayerProxy))
                                                                           {
                                                                              break loop4;
                                                                           }
                                                                           §§goto(addr1619);
                                                                           addr1424:
                                                                        }
                                                                        §§goto(addr225);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     addr1410:
                                                                     §§push(_loc8_);
                                                                     if(_loc9_ || Boolean(param1))
                                                                     {
                                                                        addr1418:
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc9_)
                                                                           {
                                                                              addr1421:
                                                                              §§push(0);
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§goto(addr1424);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1613);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              addr1445:
                                                                              §§push(1);
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§goto(addr1455);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1605);
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(RewardItemComponentVo.SIZE_BIG);
                                                                           if(_loc10_ && param3)
                                                                           {
                                                                           }
                                                                           §§goto(addr1608);
                                                                        }
                                                                        §§goto(addr1609);
                                                                     }
                                                                  }
                                                                  addr1599:
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(_loc9_)
                                                                     {
                                                                        §§goto(addr1602);
                                                                     }
                                                                     §§goto(addr1609);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr1608);
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                  }
                                                                  §§goto(addr1610);
                                                               }
                                                               else
                                                               {
                                                                  addr511:
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(_loc9_ || Boolean(param2))
                                                                     {
                                                                        addr519:
                                                                        §§push(0);
                                                                        if(_loc10_)
                                                                        {
                                                                           continue;
                                                                        }
                                                                        §§goto(addr522);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr664:
                                                                        §§push(1);
                                                                        if(_loc10_ && Boolean(param2))
                                                                        {
                                                                        }
                                                                        §§goto(addr1455);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                     if(_loc9_)
                                                                     {
                                                                        addr527:
                                                                        §§push(_loc8_);
                                                                        if(!_loc10_)
                                                                        {
                                                                           addr530:
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc9_ || Boolean(param1))
                                                                              {
                                                                                 §§push(1);
                                                                                 if(!_loc10_)
                                                                                 {
                                                                                    §§goto(addr548);
                                                                                 }
                                                                                 addr922:
                                                                                 if(!(_loc10_ && Boolean(param1)))
                                                                                 {
                                                                                    addr930:
                                                                                    switch(§§pop())
                                                                                    {
                                                                                       case 0:
                                                                                          _loc5_.itemIconLib = "gui_resources_icons";
                                                                                          if(!_loc10_)
                                                                                          {
                                                                                             §§goto(addr847);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr984:
                                                                                             _loc5_.type = RewardItemComponentVo.TYPE_EVENT_GOOD;
                                                                                             if(!_loc10_)
                                                                                             {
                                                                                                §§push(param2);
                                                                                                if(!_loc10_)
                                                                                                {
                                                                                                   addr1077:
                                                                                                   _loc8_ = §§pop();
                                                                                                   if(!(_loc10_ && Boolean(param1)))
                                                                                                   {
                                                                                                      addr1085:
                                                                                                      §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                                                      if(_loc9_)
                                                                                                      {
                                                                                                         addr1089:
                                                                                                         §§push(_loc8_);
                                                                                                         if(!_loc10_)
                                                                                                         {
                                                                                                            if(§§pop() === §§pop())
                                                                                                            {
                                                                                                               if(_loc9_ || Boolean(param2))
                                                                                                               {
                                                                                                                  §§push(0);
                                                                                                                  if(_loc9_)
                                                                                                                  {
                                                                                                                     addr1139:
                                                                                                                     if(!(_loc9_ || Boolean(param1)))
                                                                                                                     {
                                                                                                                        break loop4;
                                                                                                                     }
                                                                                                                     §§goto(addr548);
                                                                                                                  }
                                                                                                                  else
                                                                                                                  {
                                                                                                                     addr1321:
                                                                                                                     if(!(_loc10_ && Boolean(param2)))
                                                                                                                     {
                                                                                                                        switch(§§pop())
                                                                                                                        {
                                                                                                                           case 0:
                                                                                                                              _loc5_.itemIcon = "FieldItem_" + param1.playfieldItemConfig.gfxId + "_small";
                                                                                                                              if(!_loc10_)
                                                                                                                              {
                                                                                                                                 addr1230:
                                                                                                                                 break;
                                                                                                                              }
                                                                                                                              §§goto(addr1535);
                                                                                                                              break;
                                                                                                                           case 1:
                                                                                                                              _loc5_.itemIcon = "FieldItem_" + param1.playfieldItemConfig.gfxId + "_level1_big";
                                                                                                                              if(_loc9_ || Boolean(param1))
                                                                                                                              {
                                                                                                                                 break;
                                                                                                                              }
                                                                                                                              §§goto(addr225);
                                                                                                                        }
                                                                                                                        §§goto(addr1609);
                                                                                                                     }
                                                                                                                     addr1314:
                                                                                                                  }
                                                                                                               }
                                                                                                               else
                                                                                                               {
                                                                                                                  §§goto(addr1445);
                                                                                                               }
                                                                                                            }
                                                                                                            else
                                                                                                            {
                                                                                                               §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                                               if(_loc10_)
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1591);
                                                                                                      }
                                                                                                   }
                                                                                                   else
                                                                                                   {
                                                                                                      §§goto(addr1421);
                                                                                                   }
                                                                                                   §§goto(addr1613);
                                                                                                }
                                                                                                §§goto(addr1579);
                                                                                                addr1022:
                                                                                             }
                                                                                             §§goto(addr1466);
                                                                                          }
                                                                                       case 1:
                                                                                          _loc5_.itemIconLib = "gui_popups_largeGoodIcons";
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          §§goto(addr1518);
                                                                                    }
                                                                                    §§goto(addr938);
                                                                                 }
                                                                                 §§goto(addr1591);
                                                                                 addr910:
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr1262:
                                                                                 §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                                 if(_loc9_ || Boolean(param1))
                                                                                 {
                                                                                    §§push(_loc8_);
                                                                                    if(_loc9_ || param3)
                                                                                    {
                                                                                       addr1279:
                                                                                       if(§§pop() === §§pop())
                                                                                       {
                                                                                          if(!_loc10_)
                                                                                          {
                                                                                             addr1282:
                                                                                             §§push(0);
                                                                                             if(_loc9_ || RewardLayerProxy)
                                                                                             {
                                                                                                addr1290:
                                                                                                §§goto(addr1321);
                                                                                             }
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§goto(addr1445);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                          if(_loc10_ && param3)
                                                                                          {
                                                                                             §§goto(addr1410);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr1599);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(2);
                                                                              if(!_loc10_)
                                                                              {
                                                                                 §§goto(addr548);
                                                                              }
                                                                           }
                                                                           §§goto(addr1605);
                                                                        }
                                                                     }
                                                                     addr901:
                                                                     §§push(_loc8_);
                                                                     if(!_loc10_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc9_)
                                                                           {
                                                                              addr907:
                                                                              §§push(1);
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§goto(addr910);
                                                                              }
                                                                           }
                                                                           §§goto(addr1610);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(2);
                                                                           if(!(_loc10_ && param3))
                                                                           {
                                                                              §§goto(addr922);
                                                                           }
                                                                        }
                                                                        §§goto(addr1455);
                                                                     }
                                                                  }
                                                                  §§goto(addr1591);
                                                               }
                                                            }
                                                            §§push(_loc8_);
                                                            if(!_loc10_)
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(!(_loc10_ && RewardLayerProxy))
                                                                  {
                                                                     addr1311:
                                                                     §§push(1);
                                                                     if(_loc9_)
                                                                     {
                                                                        §§goto(addr1314);
                                                                     }
                                                                     §§goto(addr1605);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr1421);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(2);
                                                                  if(!_loc10_)
                                                                  {
                                                                     §§goto(addr1321);
                                                                  }
                                                               }
                                                               §§goto(addr1591);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1418);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr316:
                                                            §§push(1);
                                                            if(!_loc10_)
                                                            {
                                                               addr331:
                                                               if(!_loc10_)
                                                               {
                                                                  switch(§§pop())
                                                                  {
                                                                     case 0:
                                                                        _loc5_.itemIcon = "vc_icon_medium";
                                                                        if(!(_loc10_ && Boolean(param2)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        addr458:
                                                                        break loop10;
                                                                     case 1:
                                                                        _loc5_.itemIcon = "ressource_cc_big";
                                                                        if(_loc9_)
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(param2);
                                                                        if(!(_loc10_ && param3))
                                                                        {
                                                                           _loc8_ = §§pop();
                                                                           if(!_loc10_)
                                                                           {
                                                                              §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§push(_loc8_);
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    §§goto(addr511);
                                                                                 }
                                                                                 §§goto(addr1599);
                                                                              }
                                                                              §§goto(addr1410);
                                                                           }
                                                                           addr873:
                                                                           §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                           if(_loc9_ || RewardLayerProxy)
                                                                           {
                                                                              §§push(_loc8_);
                                                                              if(_loc9_ || param3)
                                                                              {
                                                                                 addr890:
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(_loc9_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr1085);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                    if(!_loc10_)
                                                                                    {
                                                                                       §§goto(addr901);
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1599);
                                                                              }
                                                                              addr1116:
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(!(_loc10_ && RewardLayerProxy))
                                                                                 {
                                                                                    §§push(1);
                                                                                    if(!(_loc10_ && RewardLayerProxy))
                                                                                    {
                                                                                       §§goto(addr1139);
                                                                                    }
                                                                                    §§goto(addr1591);
                                                                                 }
                                                                                 §§goto(addr1579);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(2);
                                                                                 if(!_loc10_)
                                                                                 {
                                                                                    §§goto(addr1139);
                                                                                 }
                                                                                 §§goto(addr1591);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr1445);
                                                                        addr466:
                                                                  }
                                                                  break;
                                                               }
                                                               §§goto(addr930);
                                                            }
                                                            else
                                                            {
                                                               addr648:
                                                            }
                                                         }
                                                         addr684:
                                                         if(!_loc10_)
                                                         {
                                                            switch(§§pop())
                                                            {
                                                               case 0:
                                                                  _loc5_.itemIcon = "ep_icon_medium";
                                                                  if(!(_loc10_ && Boolean(param2)))
                                                                  {
                                                                     addr594:
                                                                  }
                                                                  break;
                                                               case 1:
                                                                  _loc5_.itemIcon = "ressource_ep_big";
                                                                  if(_loc9_ || RewardLayerProxy)
                                                                  {
                                                                  }
                                                                  §§goto(addr1659);
                                                            }
                                                            addr690:
                                                            break;
                                                         }
                                                         §§goto(addr1591);
                                                      }
                                                      addr1506:
                                                      if(§§pop() == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
                                                      {
                                                         if(_loc9_)
                                                         {
                                                            §§goto(addr1511);
                                                         }
                                                         §§goto(addr1529);
                                                      }
                                                      else
                                                      {
                                                         §§push(null);
                                                         if(!_loc10_)
                                                         {
                                                            _loc5_ = §§pop();
                                                            §§goto(addr1591);
                                                         }
                                                      }
                                                      §§goto(addr225);
                                                   }
                                                   else
                                                   {
                                                      addr577:
                                                      _loc5_.itemIcon = "ep_icon_medium";
                                                      if(_loc9_)
                                                      {
                                                         §§push(param2);
                                                         if(_loc9_ || Boolean(param2))
                                                         {
                                                            _loc8_ = §§pop();
                                                            if(_loc9_)
                                                            {
                                                               §§push(RewardItemComponentVo.SIZE_SMALL);
                                                               if(!_loc10_)
                                                               {
                                                                  §§push(_loc8_);
                                                                  if(!(_loc10_ && Boolean(param1)))
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(!(_loc10_ && param3))
                                                                        {
                                                                           addr640:
                                                                           §§push(0);
                                                                           if(!(_loc10_ && Boolean(param1)))
                                                                           {
                                                                              §§goto(addr648);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr767);
                                                                           }
                                                                        }
                                                                        §§goto(addr1445);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(RewardItemComponentVo.SIZE_BIG);
                                                                        if(_loc9_ || RewardLayerProxy)
                                                                        {
                                                                           §§push(_loc8_);
                                                                           if(!_loc10_)
                                                                           {
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    §§goto(addr664);
                                                                                 }
                                                                                 §§goto(addr1311);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(2);
                                                                                 if(!(_loc9_ || Boolean(param2)))
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       continue loop4;
                                                                                    }
                                                                                    addr810:
                                                                                 }
                                                                              }
                                                                              §§goto(addr684);
                                                                           }
                                                                           §§goto(addr890);
                                                                        }
                                                                        §§goto(addr1089);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr1418);
                                                                  }
                                                                  §§goto(addr1608);
                                                               }
                                                               else
                                                               {
                                                                  loop3:
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc8_);
                                                                     if(_loc9_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(!_loc10_)
                                                                           {
                                                                              §§goto(addr759);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr1282);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                                           if(!(_loc10_ && param3))
                                                                           {
                                                                              §§push(_loc8_);
                                                                              if(_loc9_)
                                                                              {
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§push(3);
                                                                                       if(!_loc10_)
                                                                                       {
                                                                                          continue loop4;
                                                                                       }
                                                                                       §§goto(addr1290);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr907);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                                                    if(!_loc10_)
                                                                                    {
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(_loc8_);
                                                                                          if(_loc10_)
                                                                                          {
                                                                                             break loop3;
                                                                                          }
                                                                                          if(§§pop() === §§pop())
                                                                                          {
                                                                                             if(_loc9_ || Boolean(param2))
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr1582);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§push(5);
                                                                                             if(_loc9_ || Boolean(param1))
                                                                                             {
                                                                                                continue loop4;
                                                                                             }
                                                                                             §§goto(addr1290);
                                                                                          }
                                                                                       }
                                                                                       addr791:
                                                                                    }
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1279);
                                                                              }
                                                                              §§goto(addr1599);
                                                                           }
                                                                        }
                                                                        §§goto(addr1591);
                                                                     }
                                                                     break;
                                                                  }
                                                                  §§goto(addr1116);
                                                                  addr753:
                                                               }
                                                               §§goto(addr901);
                                                            }
                                                            else
                                                            {
                                                               addr1401:
                                                               §§push(RewardItemComponentVo.SIZE_SMALL);
                                                               if(_loc9_ || Boolean(param2))
                                                               {
                                                                  §§goto(addr1410);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr1077);
                                                      }
                                                   }
                                                   addr606:
                                                   §§goto(addr690);
                                                case 1:
                                                   _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_VC;
                                                   if(!(_loc10_ && RewardLayerProxy))
                                                   {
                                                      §§push(param2);
                                                      if(_loc9_)
                                                      {
                                                         _loc8_ = §§pop();
                                                         if(_loc9_)
                                                         {
                                                            §§push(RewardItemComponentVo.SIZE_SMALL);
                                                            if(!_loc10_)
                                                            {
                                                               §§push(_loc8_);
                                                               if(_loc9_)
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(_loc9_ || Boolean(param2))
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc9_ || param3)
                                                                        {
                                                                           §§goto(addr331);
                                                                        }
                                                                        §§goto(addr684);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                     if(_loc9_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr1116);
                                                            }
                                                            §§push(_loc8_);
                                                            if(_loc9_ || Boolean(param2))
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(_loc9_)
                                                                  {
                                                                     §§goto(addr316);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr640);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(2);
                                                                  if(_loc9_ || RewardLayerProxy)
                                                                  {
                                                                     §§goto(addr331);
                                                                  }
                                                               }
                                                               §§goto(addr1321);
                                                            }
                                                            §§goto(addr511);
                                                         }
                                                      }
                                                      §§goto(addr1077);
                                                   }
                                                   §§goto(addr1050);
                                                case 2:
                                                   _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_XP;
                                                   if(_loc9_ || param3)
                                                   {
                                                      §§push(param2);
                                                      if(_loc9_)
                                                      {
                                                         _loc8_ = §§pop();
                                                         if(_loc9_)
                                                         {
                                                            §§push(RewardItemComponentVo.SIZE_SMALL);
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               §§push(_loc8_);
                                                               if(!_loc9_)
                                                               {
                                                                  continue loop1;
                                                               }
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(_loc9_ || RewardLayerProxy)
                                                                  {
                                                                     §§push(0);
                                                                     if(_loc9_ || Boolean(param1))
                                                                     {
                                                                        addr447:
                                                                        if(!(_loc10_ && param3))
                                                                        {
                                                                           switch(§§pop())
                                                                           {
                                                                              case 0:
                                                                                 _loc5_.itemIcon = "xp_icon_medium";
                                                                                 if(!(_loc10_ && Boolean(param2)))
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§goto(addr594);
                                                                                 break;
                                                                              case 1:
                                                                                 _loc5_.itemIcon = "ressource_xp_big";
                                                                                 if(_loc9_ || Boolean(param2))
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§goto(addr1071);
                                                                           }
                                                                           §§goto(addr458);
                                                                        }
                                                                        §§goto(addr225);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr767);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr519);
                                                                  }
                                                                  addr556:
                                                                  switch(§§pop())
                                                                  {
                                                                     case 0:
                                                                        _loc5_.itemIcon = "pp_icon_medium";
                                                                        if(!(_loc10_ && Boolean(param2)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        addr1034:
                                                                        _loc5_.itemIcon = "ressource_" + param1.goodConfig.gfxId + "_medium";
                                                                        if(!(_loc10_ && param3))
                                                                        {
                                                                           addr1155:
                                                                           §§goto(addr1609);
                                                                           addr1050:
                                                                        }
                                                                        else
                                                                        {
                                                                           addr1511:
                                                                           _loc5_.cid = param1.assistConfig.id;
                                                                           if(!_loc10_)
                                                                           {
                                                                              §§goto(addr1518);
                                                                           }
                                                                        }
                                                                        break;
                                                                     case 1:
                                                                        _loc5_.itemIcon = "ressource_pp_big";
                                                                        if(_loc9_ || Boolean(param1))
                                                                        {
                                                                           break;
                                                                        }
                                                                        addr1466:
                                                                        _loc5_.itemIconLib = _loc6_.dynaLibName;
                                                                        if(_loc9_)
                                                                        {
                                                                           addr1472:
                                                                           _loc5_.itemIcon = _loc6_.dynaBmpName;
                                                                           if(_loc10_ && param3)
                                                                           {
                                                                           }
                                                                           addr1488:
                                                                           §§goto(addr1609);
                                                                        }
                                                                        _loc5_.quality = param1.improvementConfig.quality;
                                                                        §§goto(addr1488);
                                                                  }
                                                                  break;
                                                                  return null;
                                                               }
                                                               §§push(RewardItemComponentVo.SIZE_BIG);
                                                               if(!_loc10_)
                                                               {
                                                                  §§push(_loc8_);
                                                                  if(!(_loc10_ && param3))
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(_loc9_)
                                                                        {
                                                                           §§push(1);
                                                                           if(!(_loc10_ && Boolean(param1)))
                                                                           {
                                                                              §§goto(addr447);
                                                                           }
                                                                           §§goto(addr1290);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr1262);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(2);
                                                                        if(!(_loc10_ && Boolean(param1)))
                                                                        {
                                                                           §§goto(addr447);
                                                                        }
                                                                     }
                                                                     §§goto(addr1591);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr530);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc8_);
                                                                     if(!_loc10_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc9_ || Boolean(param1))
                                                                           {
                                                                              §§push(1);
                                                                              if(_loc9_ || param3)
                                                                              {
                                                                                 continue loop4;
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr1401);
                                                                           }
                                                                           §§goto(addr1599);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerResConst.RESOURCE_EXPERIENCE);
                                                                           if(_loc9_ || param3)
                                                                           {
                                                                              §§goto(addr753);
                                                                           }
                                                                           §§goto(addr791);
                                                                        }
                                                                     }
                                                                  }
                                                                  addr724:
                                                               }
                                                               §§goto(addr1116);
                                                               §§goto(addr1591);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr527);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr1445);
                                                   }
                                                   §§goto(addr1155);
                                                case 3:
                                                   _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_PP;
                                                   if(!_loc10_)
                                                   {
                                                      §§goto(addr466);
                                                   }
                                                   §§goto(addr606);
                                                case 4:
                                                   _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_EP;
                                                   if(!(_loc10_ && Boolean(param1)))
                                                   {
                                                      §§goto(addr577);
                                                   }
                                                   else
                                                   {
                                                      addr951:
                                                      _loc5_.cid = param1.goodConfig.id;
                                                      if(_loc9_ || Boolean(param2))
                                                      {
                                                         _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                         if(_loc9_)
                                                         {
                                                            §§push(param1.goodConfig);
                                                            if(!_loc10_)
                                                            {
                                                               addr973:
                                                               §§push(§§pop().isEventGood);
                                                               if(_loc9_ || RewardLayerProxy)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc9_)
                                                                     {
                                                                        §§goto(addr984);
                                                                     }
                                                                     §§goto(addr1034);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(param1.goodConfig);
                                                                  }
                                                                  §§goto(addr1518);
                                                               }
                                                               addr996:
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc10_ && param3))
                                                                  {
                                                                     _loc5_.type = RewardItemComponentVo.TYPE_SPECIAL_GOOD;
                                                                     if(!(_loc9_ || param3))
                                                                     {
                                                                        addr1343:
                                                                        _loc5_.cid = param1.improvementConfig.id;
                                                                        if(_loc9_ || Boolean(param2))
                                                                        {
                                                                           _loc5_.type = RewardItemComponentVo.TYPE_IMPROVEMENT;
                                                                           if(_loc9_)
                                                                           {
                                                                              addr1361:
                                                                              _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                                              if(_loc9_ || Boolean(param2))
                                                                              {
                                                                              }
                                                                              §§goto(addr1466);
                                                                           }
                                                                           §§push(param2);
                                                                           if(!_loc9_)
                                                                           {
                                                                              §§goto(addr1506);
                                                                           }
                                                                           §§goto(addr225);
                                                                        }
                                                                     }
                                                                     §§goto(addr225);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr1181:
                                                                     _loc5_.priceIcon = RewardItemComponentVo.PRICE_ICON_CONSTRUCTED;
                                                                     if(!(_loc10_ && RewardLayerProxy))
                                                                     {
                                                                        addr1195:
                                                                        addr1194:
                                                                        if(param1.playfieldItemConfig.specialHighlighting)
                                                                        {
                                                                           if(_loc9_ || param3)
                                                                           {
                                                                              addr1203:
                                                                              _loc5_.type = RewardItemComponentVo.TYPE_SPECIAL_PERMISSION;
                                                                              if(!_loc9_)
                                                                              {
                                                                                 addr1496:
                                                                                 §§push(param1.assistConfig.type);
                                                                                 if(!(_loc10_ && Boolean(param2)))
                                                                                 {
                                                                                    §§goto(addr1506);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1579);
                                                                           }
                                                                           §§goto(addr1529);
                                                                        }
                                                                        _loc5_.itemIconLib = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(param1.playfieldItemConfig);
                                                                        if(!_loc10_)
                                                                        {
                                                                           §§push(param2);
                                                                           if(!_loc10_)
                                                                           {
                                                                              _loc8_ = §§pop();
                                                                              if(_loc9_ || Boolean(param1))
                                                                              {
                                                                                 §§goto(addr1262);
                                                                              }
                                                                              §§goto(addr1311);
                                                                           }
                                                                           §§goto(addr1445);
                                                                        }
                                                                        §§goto(addr1518);
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  _loc5_.type = RewardItemComponentVo.TYPE_NORMAL_GOOD;
                                                                  if(_loc9_)
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr1518);
                                                            }
                                                            §§push(§§pop().isSpecialGood);
                                                            if(_loc9_)
                                                            {
                                                               §§goto(addr996);
                                                            }
                                                            §§goto(addr1195);
                                                         }
                                                         §§goto(addr1022);
                                                      }
                                                   }
                                                   §§goto(addr1230);
                                             }
                                             §§push(param2);
                                             if(!(_loc10_ && Boolean(param1)))
                                             {
                                                _loc8_ = §§pop();
                                                if(_loc9_ || param3)
                                                {
                                                   §§goto(addr873);
                                                }
                                                else
                                                {
                                                   §§goto(addr1311);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr1506);
                                             }
                                             §§goto(addr225);
                                          }
                                          switch(§§pop())
                                          {
                                             case 0:
                                                _loc6_ = ImprovementLayerProxy.improvementGfx(param1.improvementConfig);
                                                if(!_loc10_)
                                                {
                                                   §§goto(addr1466);
                                                }
                                                §§goto(addr1472);
                                             case 1:
                                                _loc6_ = ImprovementLayerProxy.improvementGfx(param1.improvementConfig,ImprovementLayerProxy.SIZE_BIG);
                                                §§goto(addr1466);
                                             default:
                                                §§goto(addr1466);
                                          }
                                          §§goto(addr1472);
                                       }
                                       while(true)
                                       {
                                          §§push(4);
                                          if(_loc9_ || param3)
                                          {
                                             §§goto(addr810);
                                          }
                                          §§goto(addr1321);
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                       if(!_loc10_)
                                       {
                                          §§goto(addr724);
                                       }
                                    }
                                    §§push(_loc8_);
                                    if(!(_loc10_ && Boolean(param2)))
                                    {
                                       §§goto(addr1116);
                                    }
                                    §§goto(addr1591);
                                 }
                              }
                              addr1437:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc10_ && RewardLayerProxy))
                                 {
                                    §§goto(addr1445);
                                 }
                                 else
                                 {
                                    §§goto(addr1610);
                                 }
                              }
                              else
                              {
                                 §§push(2);
                                 if(!_loc10_)
                                 {
                                    §§goto(addr1455);
                                 }
                                 §§goto(addr1591);
                              }
                              §§goto(addr1591);
                           }
                           §§push(_loc8_);
                           if(_loc9_)
                           {
                              §§goto(addr1437);
                           }
                           else
                           {
                              §§goto(addr1599);
                           }
                        }
                     }
                     §§push(0);
                     if(!_loc10_)
                     {
                        §§goto(addr922);
                     }
                     §§goto(addr1455);
                  }
                  _loc8_ = §§pop();
                  if(!_loc10_)
                  {
                     §§goto(addr1401);
                  }
                  §§goto(addr1445);
                  addr120:
               }
               _loc5_.price = param1.outputAmount / _loc7_;
               if(_loc10_ && Boolean(param2))
               {
               }
               §§goto(addr120);
            }
            if(param1.resourceConfig)
            {
               if(_loc10_ && RewardLayerProxy)
               {
               }
               §§goto(addr109);
            }
            else
            {
               §§push(param1.goodConfig);
               if(!_loc10_)
               {
                  if(§§pop())
                  {
                     if(!(_loc10_ && Boolean(param2)))
                     {
                        §§goto(addr951);
                     }
                     §§goto(addr1361);
                  }
                  else
                  {
                     §§push(param1.playfieldItemConfig);
                     if(_loc9_)
                     {
                        if(§§pop())
                        {
                           if(_loc9_ || param3)
                           {
                              _loc5_.cid = param1.playfieldItemConfig.id;
                              if(_loc9_)
                              {
                                 _loc5_.type = RewardItemComponentVo.TYPE_NORMAL_PERMISSION;
                                 if(_loc9_)
                                 {
                                    §§goto(addr1181);
                                 }
                                 §§goto(addr1203);
                              }
                              §§goto(addr1518);
                           }
                           else
                           {
                              §§goto(addr1361);
                           }
                        }
                        else
                        {
                           if(param1.improvementConfig)
                           {
                              if(!(_loc10_ && Boolean(param2)))
                              {
                                 §§goto(addr1343);
                              }
                              §§goto(addr1361);
                           }
                           else
                           {
                              §§push(param1.assistConfig);
                              if(!_loc10_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc9_)
                                    {
                                       §§goto(addr1496);
                                    }
                                    addr1659:
                                    return new RewardItemComponentVo(_loc5_);
                                 }
                                 §§goto(addr1591);
                              }
                           }
                           §§goto(addr1579);
                        }
                        §§goto(addr1496);
                     }
                  }
                  §§goto(addr1194);
               }
            }
            §§goto(addr973);
         }
         if(param1 is ConfigRewardDTO)
         {
            if(!_loc10_)
            {
               _loc5_.factor = (param1 as ConfigRewardDTO).doubled ? 2 : 1;
            }
         }
         §§goto(addr53);
      }
      
      public static function generateDropInfo(param1:ConfigOutputDTO) : DropInfoVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(param1.resourceConfig != null)
            {
               if(!_loc2_)
               {
                  return new DropInfoVo(param1.resourceConfig.type);
               }
            }
            if(param1.goodConfig != null)
            {
               if(_loc3_ || Boolean(param1))
               {
                  return new DropInfoVo(ServerOutputConstants.GOOD,param1.goodConfig.gfxId);
               }
            }
            else
            {
               if(param1.improvementConfig != null)
               {
                  if(!_loc2_)
                  {
                     return new DropInfoVo(ServerImprovementConstants.IMPROVEMENT,0);
                  }
                  addr102:
                  §§push(param1.assistConfig);
               }
               else
               {
                  §§push(param1.assistConfig);
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop() != null)
                     {
                        if(_loc3_)
                        {
                           §§goto(addr102);
                        }
                     }
                  }
               }
               if(§§pop().type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            return null;
         }
         return new DropInfoVo(param1.assistConfig.type);
      }
      
      public static function sortRewardList(param1:ArrayCollection) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:SortField = new SortField();
         if(_loc4_)
         {
            _loc2_.name = "sortint";
            if(_loc5_ && RewardLayerProxy)
            {
            }
            var _loc3_:Sort = new Sort();
            §§goto(addr39);
         }
         _loc2_.numeric = true;
         addr39:
         if(!_loc5_)
         {
            _loc3_.fields = [_loc2_];
            if(!(_loc5_ && RewardLayerProxy))
            {
               param1.sort = _loc3_;
               if(!_loc5_)
               {
                  param1.refresh();
               }
            }
         }
      }
      
      public function getRewardForPaymentPack(param1:Number, param2:String) : RewardDataVo
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc4_:RewardDataVo = null;
         var _loc5_:ArrayCollection = null;
         var _loc6_:ConfigOutputDTO = null;
         var _loc7_:RewardItemComponentVo = null;
         var _loc8_:Vector.<DropInfoVo> = null;
         var _loc9_:DropInfoVo = null;
         var _loc3_:ConfigPaymentPackDTO = this._configProxy.config.paymentPacks[param1];
         if(!(_loc13_ && Boolean(_loc3_)))
         {
            if(!_loc3_)
            {
            }
            §§goto(addr493);
         }
         _loc4_ = this.fillUpDetails(_loc3_);
         if(_loc4_)
         {
            _loc5_ = new ArrayCollection();
            _loc8_ = new Vector.<DropInfoVo>();
            var _loc10_:* = 0;
            var _loc11_:* = _loc3_.resources;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc11_,_loc10_));
               if(_loc12_)
               {
                  if(!§§pop())
                  {
                     if(_loc12_)
                     {
                        if(_loc12_)
                        {
                           if(!_loc13_)
                           {
                              §§push(0);
                              if(_loc12_ || Boolean(param2))
                              {
                                 _loc10_ = §§pop();
                                 if(_loc12_ || Boolean(this))
                                 {
                                    _loc11_ = _loc3_.permissions;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc11_,_loc10_));
                                       if(_loc12_ || Boolean(this))
                                       {
                                          if(§§pop())
                                          {
                                             _loc6_ = §§nextvalue(_loc10_,_loc11_);
                                             _loc7_ = getRewardVoByOutputDTO(_loc6_,param2);
                                             _loc9_ = null;
                                             if(_loc12_ || Boolean(param1))
                                             {
                                                if(!_loc7_)
                                                {
                                                   continue;
                                                }
                                                if(!_loc12_)
                                                {
                                                   continue;
                                                }
                                             }
                                             _loc5_.addItem(_loc7_);
                                             continue;
                                          }
                                          if(_loc13_ && Boolean(this))
                                          {
                                          }
                                          if(!_loc13_)
                                          {
                                             addr290:
                                             if(!_loc13_)
                                             {
                                                §§push(0);
                                                if(_loc12_)
                                                {
                                                }
                                                addr383:
                                                _loc10_ = §§pop();
                                                if(_loc13_)
                                                {
                                                }
                                                §§goto(addr461);
                                             }
                                          }
                                          if(_loc13_ && Boolean(this))
                                          {
                                          }
                                          §§goto(addr471);
                                       }
                                       break loop0;
                                    }
                                 }
                                 addr386:
                                 _loc11_ = _loc3_.assists;
                                 loop4:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc11_,_loc10_));
                                    addr459:
                                    addr460:
                                    while(§§pop())
                                    {
                                       _loc6_ = §§nextvalue(_loc10_,_loc11_);
                                       §§push(_loc6_.assistConfig);
                                       if(!_loc13_)
                                       {
                                          §§push(§§pop());
                                          if(!_loc13_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc12_ || Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             addr422:
                                             if(!§§pop())
                                             {
                                                continue loop4;
                                             }
                                             addr423:
                                             _loc7_ = getRewardVoByOutputDTO(_loc6_,param2);
                                             _loc9_ = null;
                                             if(_loc12_)
                                             {
                                                if(_loc7_)
                                                {
                                                   if(_loc13_)
                                                   {
                                                   }
                                                   addr441:
                                                   _loc9_ = generateDropInfo(_loc6_);
                                                   if(_loc9_)
                                                   {
                                                      if(!(_loc13_ && Boolean(_loc3_)))
                                                      {
                                                         _loc8_.push(_loc9_);
                                                      }
                                                   }
                                                }
                                                continue loop4;
                                             }
                                             _loc5_.addItem(_loc7_);
                                             §§goto(addr441);
                                          }
                                          §§pop();
                                          if(_loc12_)
                                          {
                                             §§push(_loc6_.assistConfig);
                                          }
                                          §§goto(addr423);
                                       }
                                       §§goto(addr422);
                                       §§push(§§pop().type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
                                       continue loop4;
                                    }
                                    §§goto(addr461);
                                 }
                              }
                              §§goto(addr296);
                           }
                           §§goto(addr383);
                           §§push(0);
                        }
                        _loc11_ = _loc3_.improvements;
                        while(true)
                        {
                           §§push(§§hasnext(_loc11_,_loc10_));
                           if(!_loc13_)
                           {
                              break loop0;
                           }
                           §§goto(addr459);
                        }
                     }
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        if(!(_loc13_ && Boolean(param1)))
                        {
                           §§push(0);
                           if(_loc12_)
                           {
                              _loc10_ = §§pop();
                              if(_loc12_ || Boolean(param2))
                              {
                                 _loc11_ = _loc3_.goods;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc11_,_loc10_));
                                    if(_loc12_ || Boolean(param2))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc13_ && Boolean(param2)))
                                          {
                                             §§goto(addr287);
                                          }
                                          addr366:
                                          if(!(_loc13_ && Boolean(this)))
                                          {
                                             §§goto(addr287);
                                          }
                                       }
                                       else
                                       {
                                          _loc6_ = §§nextvalue(_loc10_,_loc11_);
                                          _loc7_ = getRewardVoByOutputDTO(_loc6_,param2);
                                          _loc9_ = null;
                                          if(_loc12_)
                                          {
                                             if(_loc7_)
                                             {
                                                if(_loc13_ && Boolean(param2))
                                                {
                                                }
                                                addr259:
                                                _loc9_ = generateDropInfo(_loc6_);
                                                if(_loc9_)
                                                {
                                                   if(!_loc13_)
                                                   {
                                                      _loc8_.push(_loc9_);
                                                   }
                                                }
                                             }
                                             continue;
                                          }
                                          _loc5_.addItem(_loc7_);
                                          §§goto(addr259);
                                       }
                                    }
                                    §§goto(addr459);
                                 }
                              }
                              §§goto(addr386);
                           }
                           addr296:
                           _loc10_ = §§pop();
                           if(_loc12_)
                           {
                           }
                           addr461:
                           if(!_loc13_)
                           {
                              addr471:
                              sortRewardList(_loc5_);
                              if(_loc12_)
                              {
                              }
                              §§goto(addr491);
                           }
                           _loc4_.receivedItems = _loc5_;
                           if(_loc12_ || Boolean(param1))
                           {
                              _loc4_.drops = _loc8_;
                              if(_loc12_)
                              {
                              }
                           }
                           addr491:
                           return _loc4_;
                        }
                        §§goto(addr471);
                     }
                     §§goto(addr290);
                  }
                  else
                  {
                     _loc6_ = §§nextvalue(_loc10_,_loc11_);
                     _loc7_ = getRewardVoByOutputDTO(_loc6_,param2);
                     _loc9_ = null;
                     if(!_loc13_)
                     {
                        if(_loc7_)
                        {
                           if(_loc13_ && Boolean(param2))
                           {
                           }
                           addr101:
                           _loc9_ = generateDropInfo(_loc6_);
                           if(_loc9_)
                           {
                              if(!_loc13_)
                              {
                                 _loc8_.push(_loc9_);
                              }
                           }
                        }
                        continue;
                     }
                     _loc5_.addItem(_loc7_);
                     §§goto(addr101);
                  }
               }
               break;
            }
            do
            {
               if(!§§pop())
               {
                  if(!(_loc13_ && Boolean(param1)))
                  {
                     §§goto(addr366);
                  }
                  §§goto(addr460);
               }
               else
               {
                  _loc6_ = §§nextvalue(_loc10_,_loc11_);
                  _loc7_ = getRewardVoByOutputDTO(_loc6_,param2);
                  _loc9_ = null;
                  if(!(_loc13_ && Boolean(param1)))
                  {
                     if(_loc7_)
                     {
                        if(_loc13_ && Boolean(param1))
                        {
                        }
                        addr338:
                        _loc9_ = generateDropInfo(_loc6_);
                        if(_loc9_)
                        {
                           if(!(_loc13_ && Boolean(param1)))
                           {
                              _loc8_.push(_loc9_);
                           }
                        }
                     }
                     continue;
                  }
                  _loc5_.addItem(_loc7_);
                  §§goto(addr338);
               }
            }
            while(§§push(§§hasnext(_loc11_,_loc10_)), !_loc13_);
            
            §§goto(addr459);
         }
         addr493:
         return null;
      }
      
      private function fillUpDetails(param1:ConfigPaymentPackDTO) : RewardDataVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:RewardDataVo = null;
         if(_loc5_ || Boolean(this))
         {
            if(this._paymentPackDetails[param1.id])
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  return this._paymentPackDetails[param1.id];
               }
            }
         }
         _loc2_ = new RewardDataVo();
         var _loc3_:* = param1.type;
         if(_loc5_)
         {
            §§push(ServerPaymentPackConst.STARTERPACK);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(_loc3_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(0);
                        if(_loc4_)
                        {
                        }
                     }
                     else
                     {
                        addr450:
                        §§push(1);
                        if(!(_loc5_ || Boolean(_loc3_)))
                        {
                           addr487:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerPaymentPackConst.AID_PACK);
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§push(_loc3_);
                        if(!_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§goto(addr450);
                              }
                              else
                              {
                                 addr503:
                                 §§push(3);
                                 if(!(_loc5_ || Boolean(_loc3_)))
                                 {
                                    addr526:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerPaymentPackConst.PREMIUMPACK_A);
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§push(_loc3_);
                                 if(_loc4_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        else
                        {
                           §§push(ServerPaymentPackConst.EVOUCHER);
                           if(_loc5_)
                           {
                           }
                        }
                        addr523:
                        §§push(4);
                        if(_loc5_)
                        {
                           §§goto(addr526);
                        }
                     }
                     addr521:
                     §§push(_loc3_);
                  }
                  §§goto(addr531);
               }
               addr522:
               if(§§pop() === §§pop())
               {
                  §§goto(addr523);
               }
               else
               {
                  §§push(5);
               }
               §§goto(addr531);
            }
            §§push(_loc3_);
            if(_loc5_ || Boolean(_loc3_))
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr503);
                  }
                  §§goto(addr531);
               }
               else
               {
                  §§goto(addr521);
                  §§push(ServerPaymentPackConst.EXPANSION_REFUND);
               }
               §§goto(addr523);
            }
            §§goto(addr522);
         }
         §§push(2);
         if(!_loc4_)
         {
            §§goto(addr487);
         }
         else
         {
            §§goto(addr526);
         }
         return _loc2_;
      }
   }
}

