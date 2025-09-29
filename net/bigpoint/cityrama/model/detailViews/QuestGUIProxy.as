package net.bigpoint.cityrama.model.detailViews
{
   import flash.utils.Dictionary;
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemOrderConst;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestTaskVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.quest.QuestSystemTaskTargetTypeConstants;
   import net.bigpoint.cityrama.model.quest.vo.QuestVirtualTaskVo;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestPlayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestRewardInfoVo;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.server.vo.server.quest.interfaces.IQuestTaskItemDTO;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class QuestGUIProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "QuestGUIProxy";
      
      public static const GFXID_PRODUCTION_TASK:int = 51028;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || QuestGUIProxy)
      {
         NAME = "QuestGUIProxy";
         if(!(_loc2_ && QuestGUIProxy))
         {
            GFXID_PRODUCTION_TASK = 51028;
            if(_loc1_)
            {
            }
         }
         §§goto(addr45);
      }
      
      public static const GFXID_SELLING_TASK:int = 51029;
      
      addr45:
      
      private var _configProxy:GameConfigProxy;
      
      private var _questProxy:QuestProxy;
      
      private var _playerResourceProxy:PlayerResourceProxy;
      
      private var _stockProxy:PlayerGoodsStockProxy;
      
      private var _serverStorageProxy:ServerStorageProxy;
      
      private var _questDetailsDict:Dictionary;
      
      public function QuestGUIProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
         }
      }
      
      private static function calculateCurrentSkipCosts(param1:QuestTaskDTO) : Number
      {
         return EventLayerProxy.getTaskUpsellingPrice(param1.taskConfig.instantFinishStartPrice,param1.currentValue,param1.taskConfig.questTaskTarget.target);
      }
      
      private static function checkTasks(param1:QuestPlayerVo, param2:Array) : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc4_:QuestTaskVo = null;
         var _loc5_:* = 0;
         var _loc6_:QuestTaskVo = null;
         var _loc7_:* = 0;
         var _loc8_:QuestTaskVo = null;
         var _loc3_:QuestTaskVo = null;
         if(_loc13_)
         {
            if(param1.config.downstreamElementOrder == QuestSystemOrderConst.SERIAL)
            {
            }
            §§goto(addr139);
         }
         var _loc9_:* = 0;
         var _loc10_:* = param2;
         loop7:
         while(true)
         {
            §§push(§§hasnext(_loc10_,_loc9_));
            if(!(_loc14_ && Boolean(param1)))
            {
               if(!§§pop())
               {
                  if(!_loc14_)
                  {
                     if(!_loc14_)
                     {
                        if(!(_loc14_ && Boolean(_loc3_)))
                        {
                           addr139:
                           §§push(0);
                           if(_loc13_ || Boolean(param1))
                           {
                              _loc9_ = §§pop();
                              if(!_loc14_)
                              {
                                 §§push(param2);
                                 if(!_loc14_)
                                 {
                                    _loc10_ = §§pop();
                                    loop0:
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc10_,_loc9_));
                                       if(_loc13_ || Boolean(param2))
                                       {
                                          while(true)
                                          {
                                             if(!§§pop())
                                             {
                                                if(!(_loc14_ && Boolean(param2)))
                                                {
                                                   addr321:
                                                   if(!_loc14_)
                                                   {
                                                      addr324:
                                                      if(_loc13_ || Boolean(param1))
                                                      {
                                                         if(param1.config.downstreamElementOrder == QuestSystemOrderConst.SERIAL)
                                                         {
                                                            if(!_loc14_)
                                                            {
                                                               if(_loc3_)
                                                               {
                                                                  if(_loc13_ || Boolean(_loc3_))
                                                                  {
                                                                     §§push(int(param2.indexOf(_loc3_) + 1));
                                                                     if(_loc13_ || Boolean(param2))
                                                                     {
                                                                        _loc7_ = §§pop();
                                                                        if(_loc13_ || Boolean(_loc3_))
                                                                        {
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           QuestTaskVo(param2[_loc7_]).isLocked = true;
                                                                           if(_loc13_)
                                                                           {
                                                                           }
                                                                        }
                                                                        addr395:
                                                                     }
                                                                  }
                                                                  while(true)
                                                                  {
                                                                     _loc7_++;
                                                                     if(_loc14_)
                                                                     {
                                                                     }
                                                                     break;
                                                                  }
                                                                  addr427:
                                                                  §§push(0);
                                                               }
                                                            }
                                                            while(true)
                                                            {
                                                               §§push(_loc7_);
                                                               if(_loc13_)
                                                               {
                                                                  if(§§pop() >= param2.length)
                                                                  {
                                                                     if(_loc13_ || Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     QuestTaskVo(param2[_loc7_]).isActive = false;
                                                                     if(!_loc14_)
                                                                     {
                                                                        addr381:
                                                                        QuestTaskVo(param2[_loc7_]).isCompleted = false;
                                                                        if(_loc14_ && Boolean(_loc3_))
                                                                        {
                                                                           continue;
                                                                        }
                                                                        §§goto(addr395);
                                                                     }
                                                                  }
                                                                  §§goto(addr460);
                                                               }
                                                               break;
                                                            }
                                                            addr407:
                                                         }
                                                         if(param1.state == QuestSystemStateConst.DONE)
                                                         {
                                                            if(!_loc14_)
                                                            {
                                                               §§goto(addr427);
                                                            }
                                                         }
                                                         §§goto(addr460);
                                                      }
                                                      §§goto(addr407);
                                                   }
                                                   §§goto(addr459);
                                                }
                                                §§goto(addr458);
                                             }
                                             else
                                             {
                                                _loc4_ = §§nextvalue(_loc9_,_loc10_);
                                                if(_loc4_.isCompleted)
                                                {
                                                   if(!(_loc14_ && Boolean(param2)))
                                                   {
                                                      _loc4_.isActive = false;
                                                      if(!_loc14_)
                                                      {
                                                         _loc4_.isLocked = false;
                                                         if(!_loc14_)
                                                         {
                                                            §§push(param2);
                                                            if(_loc13_)
                                                            {
                                                               if(§§pop().indexOf(_loc4_) + 1 < param2.length)
                                                               {
                                                                  if(!(_loc14_ && Boolean(_loc3_)))
                                                                  {
                                                                     _loc3_ = QuestTaskVo(param2[param2.indexOf(_loc4_) + 1]);
                                                                     if(!_loc14_)
                                                                     {
                                                                        QuestTaskVo(param2[param2.indexOf(_loc4_) + 1]).isActive = true;
                                                                     }
                                                                  }
                                                                  addr272:
                                                                  §§push(param2);
                                                               }
                                                            }
                                                            if(!§§pop().length)
                                                            {
                                                               continue loop0;
                                                            }
                                                            if(!_loc14_)
                                                            {
                                                               addr277:
                                                               QuestTaskVo(param2[0]).isActive = true;
                                                               if(_loc13_ || Boolean(param2))
                                                               {
                                                                  QuestTaskVo(param2[0]).isLocked = false;
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr239:
                                                      var _loc11_:int = 0;
                                                      if(!(_loc14_ && Boolean(param1)))
                                                      {
                                                         for each(_loc6_ in param2)
                                                         {
                                                            _loc6_.isActive = false;
                                                            if(_loc13_)
                                                            {
                                                               _loc6_.isLocked = false;
                                                            }
                                                         }
                                                      }
                                                      if(_loc13_)
                                                      {
                                                         §§goto(addr272);
                                                      }
                                                   }
                                                   _loc3_ = QuestTaskVo(param2[0]);
                                                   continue loop0;
                                                }
                                                if(_loc3_)
                                                {
                                                   continue loop0;
                                                }
                                                if(!(_loc14_ && Boolean(param2)))
                                                {
                                                   §§goto(addr239);
                                                }
                                                §§goto(addr277);
                                             }
                                          }
                                          addr313:
                                       }
                                       break;
                                    }
                                    loop5:
                                    while(§§pop())
                                    {
                                       _loc8_ = §§nextvalue(_loc9_,_loc10_);
                                       _loc8_.isCompleted = true;
                                       if(!_loc14_)
                                       {
                                          _loc8_.isActive = false;
                                       }
                                       while(true)
                                       {
                                          continue loop5;
                                       }
                                    }
                                    addr458:
                                    §§goto(addr459);
                                 }
                                 addr439:
                                 _loc10_ = §§pop();
                                 §§goto(addr456);
                              }
                              addr438:
                              §§goto(addr439);
                              §§push(param2);
                           }
                           _loc9_ = §§pop();
                           if(_loc13_)
                           {
                              §§goto(addr438);
                           }
                           addr459:
                           addr460:
                           return;
                        }
                        §§goto(addr381);
                     }
                     §§goto(addr324);
                  }
                  §§goto(addr321);
               }
               else
               {
                  _loc4_ = §§nextvalue(_loc9_,_loc10_);
                  if(!_loc4_.isCompleted)
                  {
                     continue;
                  }
                  if(!(_loc14_ && Boolean(_loc3_)))
                  {
                     §§push(0);
                     if(!_loc14_)
                     {
                        _loc5_ = §§pop();
                        if(_loc13_ || Boolean(param2))
                        {
                           while(true)
                           {
                              §§push(_loc5_);
                           }
                           addr112:
                        }
                        while(true)
                        {
                           QuestTaskVo(param2[_loc5_]).isActive = false;
                           if(_loc13_ || QuestGUIProxy)
                           {
                              QuestTaskVo(param2[_loc5_]).isLocked = false;
                              if(_loc14_)
                              {
                              }
                              §§goto(addr112);
                           }
                        }
                        addr86:
                     }
                     while(§§pop() < param2.indexOf(_loc4_))
                     {
                        QuestTaskVo(param2[_loc5_]).isCompleted = true;
                        if(!(_loc13_ || Boolean(_loc3_)))
                        {
                           continue;
                        }
                        §§goto(addr86);
                     }
                     continue;
                  }
                  while(true)
                  {
                     _loc5_++;
                     if(!_loc13_)
                     {
                        continue loop7;
                     }
                     §§goto(addr112);
                  }
               }
            }
            break;
         }
         §§goto(addr313);
      }
      
      private static function getQuestRewards(param1:QuestPlayerVo) : ArrayCollection
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:RewardItemComponentVo = null;
         var _loc4_:QuestRewardInfoVo = null;
         var _loc2_:ArrayCollection = new ArrayCollection();
         for each(_loc4_ in param1.rewards)
         {
            _loc3_ = getRewardVoForQuestReward(_loc4_.questRewardVo,RewardItemComponentVo.SIZE_SMALL);
            if(_loc7_)
            {
               if(!_loc3_)
               {
                  continue;
               }
               if(!(_loc7_ || Boolean(param1)))
               {
                  continue;
               }
            }
            _loc2_.addItem(_loc3_);
         }
         if(_loc7_ || Boolean(_loc3_))
         {
            RewardLayerProxy.sortRewardList(_loc2_);
         }
         return _loc2_;
      }
      
      private static function getQuestDrops(param1:QuestPlayerVo) : Vector.<DropInfoVo>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:DropInfoVo = null;
         var _loc4_:QuestRewardInfoVo = null;
         var _loc2_:Vector.<DropInfoVo> = new Vector.<DropInfoVo>();
         for each(_loc4_ in param1.rewards)
         {
            _loc3_ = getDropInfoForQuestReward(_loc4_.questRewardVo);
            if(!_loc8_)
            {
               if(_loc3_)
               {
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     _loc2_.push(_loc3_);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public static function getDropInfoForQuestReward(param1:QuestRewardDTO) : DropInfoVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1.resourceConfig != null)
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  return new DropInfoVo(param1.resourceConfig.type);
               }
            }
            else
            {
               addr104:
               if(param1.goodConfig != null)
               {
                  if(!(_loc2_ && QuestGUIProxy))
                  {
                     return new DropInfoVo(ServerOutputConstants.GOOD,param1.goodConfig.gfxId);
                  }
                  addr102:
                  §§push(param1.assistConfig);
               }
               if(§§pop().type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
               {
                  if(_loc3_)
                  {
                     §§goto(addr110);
                  }
               }
               §§goto(addr116);
            }
            addr82:
            §§push(param1.assistConfig);
            if(!(_loc2_ && _loc3_))
            {
               if(§§pop() != null)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr102);
                  }
                  addr110:
                  return new DropInfoVo(param1.assistConfig.type);
               }
               addr116:
               return null;
            }
            §§goto(addr104);
         }
         if(param1.improvementConfig != null)
         {
            if(_loc3_)
            {
               return new DropInfoVo(ServerImprovementConstants.IMPROVEMENT,0);
            }
            §§goto(addr102);
         }
         else
         {
            §§goto(addr82);
         }
         §§goto(addr104);
      }
      
      public static function getRewardVoForQuestReward(param1:QuestRewardDTO, param2:String) : RewardItemComponentVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:BriskDynaVo = null;
         var _loc3_:Object = {};
         if(_loc6_)
         {
            if(param1.resourceConfig != null)
            {
               if(_loc7_)
               {
               }
               addr43:
               _loc3_.useNew = false;
               if(_loc6_)
               {
                  addr48:
                  _loc3_.cid = param1.resourceConfig.id;
               }
               §§push(param1.resourceConfig.type);
               if(!(_loc7_ && Boolean(param2)))
               {
                  var _loc5_:* = §§pop();
                  if(_loc6_ || Boolean(param1))
                  {
                     loop0:
                     while(true)
                     {
                        §§push(ServerResConst.RESOURCE_REALCURRENCY);
                        if(_loc6_ || QuestGUIProxy)
                        {
                           §§push(_loc5_);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    loop6:
                                    while(true)
                                    {
                                       §§push(0);
                                       if(!_loc7_)
                                       {
                                          loop3:
                                          while(_loc6_ || Boolean(_loc3_))
                                          {
                                             loop11:
                                             switch(§§pop())
                                             {
                                                case 0:
                                                   _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_RC;
                                                   if(_loc6_)
                                                   {
                                                      §§push(param2);
                                                      if(!_loc7_)
                                                      {
                                                         _loc5_ = §§pop();
                                                         if(_loc6_ || Boolean(param1))
                                                         {
                                                            §§push(RewardItemComponentVo.SIZE_SMALL);
                                                            if(_loc6_)
                                                            {
                                                               §§push(_loc5_);
                                                               if(!_loc7_)
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!_loc7_)
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc6_ || QuestGUIProxy)
                                                                        {
                                                                           addr138:
                                                                           if(_loc6_ || Boolean(param1))
                                                                           {
                                                                              switch(§§pop())
                                                                              {
                                                                                 case 0:
                                                                                    _loc3_.itemIcon = "rc_icon_medium";
                                                                                    if(_loc6_)
                                                                                    {
                                                                                    }
                                                                                    break;
                                                                                 case 1:
                                                                                    _loc3_.itemIcon = "ressource_rc_big";
                                                                                    if(_loc7_)
                                                                                    {
                                                                                       §§push(param2);
                                                                                       if(_loc7_ && Boolean(param2))
                                                                                       {
                                                                                       }
                                                                                       addr1660:
                                                                                       _loc5_ = §§pop();
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          addr1663:
                                                                                          §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                                          if(!(_loc7_ && QuestGUIProxy))
                                                                                          {
                                                                                             §§push(_loc5_);
                                                                                             if(_loc6_ || Boolean(param1))
                                                                                             {
                                                                                             }
                                                                                             addr1695:
                                                                                             if(§§pop() !== §§pop())
                                                                                             {
                                                                                                §§push(2);
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1695);
                                                                                          §§push(_loc5_);
                                                                                       }
                                                                                       §§push(1);
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          addr1699:
                                                                                       }
                                                                                    }
                                                                              }
                                                                              break;
                                                                           }
                                                                           addr855:
                                                                           switch(§§pop())
                                                                           {
                                                                              case 0:
                                                                                 _loc3_.itemIconLib = "gui_resources_icons";
                                                                                 if(!(_loc7_ && QuestGUIProxy))
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 addr1349:
                                                                                 _loc3_.useNew = false;
                                                                                 if(!_loc7_)
                                                                                 {
                                                                                    _loc3_.price = param1.amount;
                                                                                    if(!(_loc7_ && Boolean(param2)))
                                                                                    {
                                                                                       addr1762:
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          if(!(_loc7_ && Boolean(_loc3_)))
                                                                                          {
                                                                                             §§goto(addr1771);
                                                                                          }
                                                                                       }
                                                                                       §§push(null);
                                                                                       addr1365:
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr1396:
                                                                                       §§push(param2);
                                                                                       if(_loc6_ || Boolean(param1))
                                                                                       {
                                                                                          _loc5_ = §§pop();
                                                                                          if(_loc6_ || Boolean(param1))
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr1663);
                                                                                       }
                                                                                       addr1396:
                                                                                    }
                                                                                    return §§pop();
                                                                                 }
                                                                                 _loc3_.cid = param1.improvementConfig.id;
                                                                                 if(_loc6_)
                                                                                 {
                                                                                    _loc3_.type = RewardItemComponentVo.TYPE_IMPROVEMENT;
                                                                                    if(_loc6_)
                                                                                    {
                                                                                       addr1385:
                                                                                       _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                                                       if(!(_loc7_ && Boolean(_loc3_)))
                                                                                       {
                                                                                          §§goto(addr1396);
                                                                                       }
                                                                                       addr1708:
                                                                                       _loc3_.itemIconLib = _loc4_.dynaLibName;
                                                                                       if(!(_loc7_ && Boolean(_loc3_)))
                                                                                       {
                                                                                          addr1719:
                                                                                          _loc3_.itemIcon = _loc4_.dynaBmpName;
                                                                                          if(_loc6_)
                                                                                          {
                                                                                             _loc3_.size = param2;
                                                                                             if(_loc7_ && Boolean(_loc3_))
                                                                                             {
                                                                                             }
                                                                                             addr1744:
                                                                                             §§goto(addr1762);
                                                                                          }
                                                                                          addr1740:
                                                                                          _loc3_.price = param1.amount;
                                                                                          §§goto(addr1744);
                                                                                       }
                                                                                       _loc3_.useNew = false;
                                                                                       if(_loc6_)
                                                                                       {
                                                                                          §§goto(addr1740);
                                                                                       }
                                                                                       §§goto(addr1744);
                                                                                    }
                                                                                    §§push(param2);
                                                                                    addr1621:
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr1567:
                                                                                    §§push(param1.assistConfig.type);
                                                                                    if(_loc6_ || Boolean(_loc3_))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1660);
                                                                              case 1:
                                                                                 _loc3_.itemIconLib = "gui_popups_largeGoodIcons";
                                                                                 if(!(_loc6_ || Boolean(param1)))
                                                                                 {
                                                                                    addr1104:
                                                                                    _loc3_.useNew = false;
                                                                                    if(_loc6_)
                                                                                    {
                                                                                       _loc3_.price = param1.amount;
                                                                                       if(!(_loc7_ && QuestGUIProxy))
                                                                                       {
                                                                                          §§goto(addr1762);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_CONSTRUCTED;
                                                                                          if(_loc6_ || Boolean(param1))
                                                                                          {
                                                                                             _loc3_.itemIconLib = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(param1.configPlayfieldItem);
                                                                                             if(_loc6_ || Boolean(param1))
                                                                                             {
                                                                                                §§push(param2);
                                                                                                if(!_loc7_)
                                                                                                {
                                                                                                   _loc5_ = §§pop();
                                                                                                   if(_loc6_)
                                                                                                   {
                                                                                                   }
                                                                                                   §§goto(addr1660);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1762);
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr1771);
                                                                                    }
                                                                                    §§goto(addr1365);
                                                                                 }
                                                                           }
                                                                           _loc3_.price = param1.amount;
                                                                           if(!_loc7_)
                                                                           {
                                                                              addr864:
                                                                           }
                                                                           §§goto(addr1762);
                                                                        }
                                                                        else
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              continue loop3;
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(1);
                                                                        if(!(_loc7_ && QuestGUIProxy))
                                                                        {
                                                                           addr370:
                                                                           if(_loc6_)
                                                                           {
                                                                              switch(§§pop())
                                                                              {
                                                                                 case 0:
                                                                                    _loc3_.itemIcon = "xp_icon_medium";
                                                                                    if(_loc6_)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    addr487:
                                                                                    break loop11;
                                                                                    addr401:
                                                                                    break;
                                                                                 case 1:
                                                                                    _loc3_.itemIcon = "ressource_xp_big";
                                                                                    if(_loc6_ || QuestGUIProxy)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    addr524:
                                                                              }
                                                                              break;
                                                                           }
                                                                           addr585:
                                                                           switch(§§pop())
                                                                           {
                                                                              case 0:
                                                                                 _loc3_.itemIcon = "ep_icon_medium";
                                                                                 if(_loc6_ || Boolean(_loc3_))
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§goto(addr1396);
                                                                              case 1:
                                                                                 _loc3_.itemIcon = "ressource_ep_big";
                                                                                 if(!_loc7_)
                                                                                 {
                                                                                    §§goto(addr524);
                                                                                 }
                                                                                 §§goto(addr1771);
                                                                           }
                                                                           break;
                                                                        }
                                                                     }
                                                                     addr852:
                                                                     if(_loc6_)
                                                                     {
                                                                        §§goto(addr855);
                                                                     }
                                                                     break loop3;
                                                                     addr811:
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                     if(_loc6_)
                                                                     {
                                                                        §§push(_loc5_);
                                                                        if(_loc6_ || Boolean(_loc3_))
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc6_ || Boolean(_loc3_))
                                                                              {
                                                                                 §§push(1);
                                                                                 if(_loc6_)
                                                                                 {
                                                                                 }
                                                                                 addr1489:
                                                                                 if(!_loc7_)
                                                                                 {
                                                                                    addr1492:
                                                                                    switch(§§pop())
                                                                                    {
                                                                                       case 0:
                                                                                          _loc4_ = ImprovementLayerProxy.improvementGfx(param1.improvementConfig);
                                                                                          if(!_loc7_)
                                                                                          {
                                                                                             addr1500:
                                                                                             _loc3_.itemIconLib = _loc4_.dynaLibName;
                                                                                             if(_loc6_ || Boolean(param1))
                                                                                             {
                                                                                                _loc3_.itemIcon = _loc4_.dynaBmpName;
                                                                                                if(_loc6_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   _loc3_.size = param2;
                                                                                                   if(_loc6_ || Boolean(_loc3_))
                                                                                                   {
                                                                                                      _loc3_.useNew = false;
                                                                                                      if(_loc6_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                _loc3_.price = param1.amount;
                                                                                                if(_loc6_)
                                                                                                {
                                                                                                }
                                                                                                break;
                                                                                             }
                                                                                             _loc3_.quality = param1.improvementConfig.quality;
                                                                                          }
                                                                                          break;
                                                                                       case 1:
                                                                                          _loc4_ = ImprovementLayerProxy.improvementGfx(param1.improvementConfig,ImprovementLayerProxy.SIZE_BIG);
                                                                                          §§goto(addr1500);
                                                                                       default:
                                                                                          §§goto(addr1500);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr1705:
                                                                                    switch(§§pop())
                                                                                    {
                                                                                       case 0:
                                                                                          §§push(§§findproperty(BriskDynaVo));
                                                                                          §§push("gui_popups_rentCollector");
                                                                                          §§push("rentCollector_small_");
                                                                                          if(!_loc7_)
                                                                                          {
                                                                                             §§push(§§pop() + param1.assistConfig.gfxId);
                                                                                          }
                                                                                          _loc4_ = new §§pop().BriskDynaVo(§§pop(),§§pop());
                                                                                          if(_loc6_ || QuestGUIProxy)
                                                                                          {
                                                                                             §§goto(addr1708);
                                                                                          }
                                                                                          §§goto(addr1719);
                                                                                       case 1:
                                                                                          §§push(§§findproperty(BriskDynaVo));
                                                                                          §§push("gui_popups_rentCollector");
                                                                                          §§push("rentCollector_big_");
                                                                                          if(_loc6_)
                                                                                          {
                                                                                             §§push(§§pop() + param1.assistConfig.gfxId);
                                                                                          }
                                                                                          _loc4_ = new §§pop().BriskDynaVo(§§pop(),§§pop());
                                                                                          §§goto(addr1708);
                                                                                       default:
                                                                                          §§goto(addr1708);
                                                                                    }
                                                                                    §§goto(addr1744);
                                                                                 }
                                                                                 §§goto(addr1762);
                                                                              }
                                                                              §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                              if(!_loc7_)
                                                                              {
                                                                                 §§push(_loc5_);
                                                                                 if(_loc6_ || QuestGUIProxy)
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          §§push(0);
                                                                                          if(!_loc6_)
                                                                                          {
                                                                                             addr464:
                                                                                          }
                                                                                          addr471:
                                                                                          if(_loc6_ || Boolean(param2))
                                                                                          {
                                                                                             switch(§§pop())
                                                                                             {
                                                                                                case 0:
                                                                                                   _loc3_.itemIcon = "pp_icon_medium";
                                                                                                   if(!(_loc7_ && Boolean(param1)))
                                                                                                   {
                                                                                                      §§goto(addr401);
                                                                                                   }
                                                                                                   addr1339:
                                                                                                   _loc3_.size = param2;
                                                                                                   if(!(_loc7_ && Boolean(param2)))
                                                                                                   {
                                                                                                      §§goto(addr1349);
                                                                                                   }
                                                                                                   §§goto(addr1621);
                                                                                                case 1:
                                                                                                   _loc3_.itemIcon = "ressource_pp_big";
                                                                                                   if(_loc6_ || Boolean(_loc3_))
                                                                                                   {
                                                                                                      break;
                                                                                                   }
                                                                                                   §§goto(addr864);
                                                                                             }
                                                                                             §§goto(addr487);
                                                                                          }
                                                                                          addr1080:
                                                                                          switch(§§pop())
                                                                                          {
                                                                                             case 0:
                                                                                                _loc3_.itemIconLib = "gui_resources_icons";
                                                                                                if(!(_loc7_ && Boolean(param1)))
                                                                                                {
                                                                                                   _loc3_.itemIcon = "ressource_" + param1.goodConfig.gfxId + "_medium";
                                                                                                   if(!(_loc7_ && Boolean(param2)))
                                                                                                   {
                                                                                                      break;
                                                                                                   }
                                                                                                   _loc3_.type = RewardItemComponentVo.TYPE_SPECIAL_PERMISSION;
                                                                                                   if(_loc7_ && Boolean(param2))
                                                                                                   {
                                                                                                   }
                                                                                                   §§goto(addr1567);
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   addr990:
                                                                                                   _loc3_.itemIcon = "large_" + param1.goodConfig.gfxId;
                                                                                                   if(_loc6_)
                                                                                                   {
                                                                                                      break;
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr1339);
                                                                                             case 1:
                                                                                                _loc3_.itemIconLib = "gui_popups_largeGoodIcons";
                                                                                                if(_loc6_)
                                                                                                {
                                                                                                   §§goto(addr990);
                                                                                                }
                                                                                                §§goto(addr1385);
                                                                                          }
                                                                                          _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                                                          if(!(_loc7_ && Boolean(_loc3_)))
                                                                                          {
                                                                                             _loc3_.size = param2;
                                                                                             if(_loc6_)
                                                                                             {
                                                                                                §§goto(addr1104);
                                                                                             }
                                                                                             §§goto(addr1349);
                                                                                          }
                                                                                          §§goto(addr1396);
                                                                                       }
                                                                                       §§goto(addr1663);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                       if(_loc7_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§push(_loc5_);
                                                                                    if(_loc6_)
                                                                                    {
                                                                                       if(§§pop() === §§pop())
                                                                                       {
                                                                                          if(_loc6_ || Boolean(param1))
                                                                                          {
                                                                                             addr1284:
                                                                                             §§push(0);
                                                                                             if(_loc6_)
                                                                                             {
                                                                                                addr1328:
                                                                                                if(_loc6_ || Boolean(param2))
                                                                                                {
                                                                                                   break loop3;
                                                                                                }
                                                                                                §§goto(addr1705);
                                                                                                addr1287:
                                                                                             }
                                                                                             §§goto(addr1699);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                          if(!(_loc7_ && Boolean(_loc3_)))
                                                                                          {
                                                                                             addr1297:
                                                                                             §§push(_loc5_);
                                                                                             if(_loc6_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr1663);
                                                                                    }
                                                                                    addr1471:
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          §§push(1);
                                                                                          if(_loc6_)
                                                                                          {
                                                                                             addr1477:
                                                                                             §§goto(addr1489);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§goto(addr1699);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr1688:
                                                                                          §§push(0);
                                                                                          if(_loc6_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(2);
                                                                                       if(!(_loc7_ && Boolean(param2)))
                                                                                       {
                                                                                          §§goto(addr1489);
                                                                                       }
                                                                                       §§goto(addr1705);
                                                                                    }
                                                                                    addr1691:
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       if(§§pop() === §§pop())
                                                                                       {
                                                                                          if(!_loc7_)
                                                                                          {
                                                                                             while(true)
                                                                                             {
                                                                                                §§push(4);
                                                                                                if(!_loc7_)
                                                                                                {
                                                                                                   continue loop3;
                                                                                                }
                                                                                                §§goto(addr1477);
                                                                                             }
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr1308:
                                                                                             §§push(1);
                                                                                             if(_loc7_ && Boolean(param1))
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr1691);
                                                                                          }
                                                                                          §§goto(addr1705);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(5);
                                                                                          if(_loc6_ || Boolean(param1))
                                                                                          {
                                                                                             continue loop3;
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§push(_loc5_);
                                                                              if(_loc6_ || Boolean(param1))
                                                                              {
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(!_loc7_)
                                                                                    {
                                                                                       §§push(1);
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          §§goto(addr464);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr582:
                                                                                          if(_loc6_)
                                                                                          {
                                                                                             §§goto(addr585);
                                                                                          }
                                                                                          §§goto(addr855);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr1663);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(2);
                                                                                    if(_loc7_)
                                                                                    {
                                                                                    }
                                                                                    addr1077:
                                                                                    if(!_loc7_)
                                                                                    {
                                                                                       §§goto(addr1080);
                                                                                    }
                                                                                    §§goto(addr1492);
                                                                                 }
                                                                              }
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(_loc6_)
                                                                                 {
                                                                                    §§push(0);
                                                                                    if(!_loc7_)
                                                                                    {
                                                                                       §§goto(addr811);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                 if(!(_loc7_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    §§push(_loc5_);
                                                                                    if(!(_loc7_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       if(§§pop() === §§pop())
                                                                                       {
                                                                                          if(_loc6_ || Boolean(param2))
                                                                                          {
                                                                                             §§push(1);
                                                                                             if(_loc6_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1284);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(2);
                                                                                          if(!(_loc6_ || Boolean(param1)))
                                                                                          {
                                                                                             addr1046:
                                                                                             §§goto(addr1077);
                                                                                          }
                                                                                          §§goto(addr1492);
                                                                                       }
                                                                                    }
                                                                                    addr1442:
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          §§push(0);
                                                                                          if(!(_loc7_ && QuestGUIProxy))
                                                                                          {
                                                                                             §§goto(addr1489);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§goto(addr1699);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§goto(addr1688);
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                       if(_loc6_ || Boolean(param1))
                                                                                       {
                                                                                          §§push(_loc5_);
                                                                                          if(_loc6_ || Boolean(param2))
                                                                                          {
                                                                                             §§goto(addr1471);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr1663);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(2);
                                                                              if(!_loc6_)
                                                                              {
                                                                                 §§goto(addr370);
                                                                              }
                                                                              §§goto(addr585);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc6_)
                                                                              {
                                                                                 §§push(1);
                                                                                 if(_loc7_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr1328);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(2);
                                                                              if(_loc7_ && Boolean(param2))
                                                                              {
                                                                              }
                                                                           }
                                                                           §§goto(addr582);
                                                                        }
                                                                        §§goto(addr852);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(_loc5_);
                                                                        if(!_loc7_)
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(!(_loc7_ && Boolean(param1)))
                                                                              {
                                                                                 §§push(0);
                                                                                 if(_loc6_ || QuestGUIProxy)
                                                                                 {
                                                                                    §§goto(addr1046);
                                                                                 }
                                                                                 §§goto(addr1699);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr1067:
                                                                                 §§push(1);
                                                                                 if(!_loc7_)
                                                                                 {
                                                                                    §§goto(addr1077);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1471);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(RewardItemComponentVo.SIZE_BIG);
                                                                              if(_loc6_ || Boolean(param1))
                                                                              {
                                                                                 §§push(_loc5_);
                                                                                 if(!(_loc7_ && Boolean(param1)))
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          §§goto(addr1067);
                                                                                       }
                                                                                       §§goto(addr1308);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(2);
                                                                                       if(!_loc7_)
                                                                                       {
                                                                                          §§goto(addr1077);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr1287);
                                                                                 }
                                                                                 §§goto(addr1442);
                                                                              }
                                                                           }
                                                                           §§goto(addr1297);
                                                                        }
                                                                     }
                                                                  }
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!(_loc7_ && Boolean(param2)))
                                                                     {
                                                                        §§goto(addr1688);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr1663);
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                  }
                                                                  §§goto(addr1660);
                                                               }
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(!(_loc7_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§goto(addr1308);
                                                                  }
                                                                  §§goto(addr1663);
                                                               }
                                                               else
                                                               {
                                                                  §§push(2);
                                                                  if(_loc6_ || Boolean(_loc3_))
                                                                  {
                                                                     §§goto(addr1328);
                                                                  }
                                                               }
                                                               §§goto(addr1471);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            while(true)
                                                            {
                                                               §§push(2);
                                                               if(!_loc6_)
                                                               {
                                                                  break;
                                                               }
                                                               while(true)
                                                               {
                                                                  continue loop3;
                                                               }
                                                            }
                                                            addr682:
                                                         }
                                                         addr1316:
                                                         §§goto(addr1328);
                                                      }
                                                      _loc5_ = §§pop();
                                                      if(_loc7_)
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§goto(addr427);
                                                   }
                                                   §§goto(addr149);
                                                case 1:
                                                   _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_VC;
                                                   if(_loc6_ || QuestGUIProxy)
                                                   {
                                                      §§push(param2);
                                                      if(_loc6_ || Boolean(param2))
                                                      {
                                                         _loc5_ = §§pop();
                                                         if(!_loc7_)
                                                         {
                                                            §§push(RewardItemComponentVo.SIZE_SMALL);
                                                            if(_loc6_)
                                                            {
                                                               §§push(_loc5_);
                                                               if(_loc6_ || Boolean(_loc3_))
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!_loc7_)
                                                                     {
                                                                        §§push(0);
                                                                        if(!(_loc7_ && QuestGUIProxy))
                                                                        {
                                                                           addr249:
                                                                           if(_loc6_ || Boolean(_loc3_))
                                                                           {
                                                                              switch(§§pop())
                                                                              {
                                                                                 case 0:
                                                                                    _loc3_.itemIcon = "vc_icon_medium";
                                                                                    if(!_loc7_)
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    §§goto(addr1209);
                                                                                 case 1:
                                                                                    _loc3_.itemIcon = "ressource_cc_big";
                                                                                    if(_loc6_ || Boolean(param1))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    §§goto(addr1176);
                                                                              }
                                                                              break;
                                                                           }
                                                                           §§goto(addr373);
                                                                        }
                                                                        else
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              continue loop3;
                                                                           }
                                                                           addr714:
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        addr533:
                                                                        §§push(RewardItemComponentVo.SIZE_SMALL);
                                                                        if(!_loc7_)
                                                                        {
                                                                           §§push(_loc5_);
                                                                           if(!(_loc7_ && Boolean(param1)))
                                                                           {
                                                                              addr545:
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(_loc7_)
                                                                                 {
                                                                                    continue loop6;
                                                                                 }
                                                                                 addr548:
                                                                                 §§push(0);
                                                                                 if(!_loc7_)
                                                                                 {
                                                                                    §§goto(addr551);
                                                                                 }
                                                                                 §§goto(addr1070);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(RewardItemComponentVo.SIZE_BIG);
                                                                                 if(!(_loc7_ && QuestGUIProxy))
                                                                                 {
                                                                                    §§push(_loc5_);
                                                                                    if(!_loc7_)
                                                                                    {
                                                                                       §§goto(addr564);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr1672);
                                                                           }
                                                                           §§goto(addr1471);
                                                                        }
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                     if(_loc6_)
                                                                     {
                                                                        §§push(_loc5_);
                                                                        if(!(_loc7_ && Boolean(_loc3_)))
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc6_)
                                                                              {
                                                                                 §§push(1);
                                                                                 if(_loc7_)
                                                                                 {
                                                                                    §§goto(addr582);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1308);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(2);
                                                                              if(!(_loc6_ || Boolean(param1)))
                                                                              {
                                                                                 §§goto(addr445);
                                                                              }
                                                                              §§goto(addr1396);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr545);
                                                                        }
                                                                        §§goto(addr1672);
                                                                     }
                                                                  }
                                                                  §§goto(addr1663);
                                                               }
                                                               §§goto(addr1064);
                                                            }
                                                            else
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(_loc5_);
                                                                  if(_loc6_)
                                                                  {
                                                                     §§goto(addr722);
                                                                  }
                                                               }
                                                               addr719:
                                                            }
                                                            §§goto(addr1442);
                                                         }
                                                         §§goto(addr567);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr389);
                                                   }
                                                   §§goto(addr1660);
                                                case 2:
                                                   _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_XP;
                                                   if(!(_loc7_ && Boolean(param1)))
                                                   {
                                                      §§push(param2);
                                                      if(!_loc7_)
                                                      {
                                                         _loc5_ = §§pop();
                                                         if(!(_loc7_ && Boolean(param1)))
                                                         {
                                                            §§push(RewardItemComponentVo.SIZE_SMALL);
                                                            if(_loc6_)
                                                            {
                                                               §§push(_loc5_);
                                                               if(!(_loc7_ && Boolean(_loc3_)))
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!(_loc7_ && Boolean(param2)))
                                                                     {
                                                                        §§push(0);
                                                                        if(_loc6_)
                                                                        {
                                                                           §§goto(addr334);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr685);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr548);
                                                                     }
                                                                     §§goto(addr1492);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(RewardItemComponentVo.SIZE_BIG);
                                                                     if(!(_loc7_ && Boolean(param2)))
                                                                     {
                                                                        §§push(_loc5_);
                                                                        if(_loc6_ || Boolean(param1))
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc6_)
                                                                              {
                                                                                 §§goto(addr355);
                                                                              }
                                                                              else
                                                                              {
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(1);
                                                                                    if(!_loc7_)
                                                                                    {
                                                                                       §§goto(addr661);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr1077);
                                                                                    }
                                                                                 }
                                                                                 addr658:
                                                                              }
                                                                              §§goto(addr1492);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(2);
                                                                              if(!_loc7_)
                                                                              {
                                                                                 §§goto(addr370);
                                                                              }
                                                                           }
                                                                           §§goto(addr1328);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr564);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr431);
                                                                     }
                                                                  }
                                                                  §§goto(addr1316);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr545);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr1067);
                                                      }
                                                      addr785:
                                                      _loc5_ = §§pop();
                                                      if(!(_loc7_ && Boolean(param1)))
                                                      {
                                                         §§push(RewardItemComponentVo.SIZE_SMALL);
                                                         if(_loc6_)
                                                         {
                                                         }
                                                         §§goto(addr1663);
                                                      }
                                                      §§goto(addr431);
                                                   }
                                                   §§goto(addr1599);
                                                case 3:
                                                   _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_PP;
                                                   if(_loc6_)
                                                   {
                                                      §§goto(addr1660);
                                                   }
                                                   §§goto(addr983);
                                                case 4:
                                                   _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_EP;
                                                   if(_loc6_)
                                                   {
                                                      _loc3_.itemIcon = "ep_icon_medium";
                                                      if(_loc6_ || Boolean(param1))
                                                      {
                                                         §§push(param2);
                                                         if(_loc6_)
                                                         {
                                                            _loc5_ = §§pop();
                                                            if(_loc6_)
                                                            {
                                                               §§goto(addr533);
                                                            }
                                                            §§goto(addr1688);
                                                         }
                                                         §§goto(addr1660);
                                                      }
                                                      else
                                                      {
                                                         addr955:
                                                         §§push(param2);
                                                         if(_loc6_ || Boolean(param2))
                                                         {
                                                            _loc5_ = §§pop();
                                                            if(_loc6_ || Boolean(param1))
                                                            {
                                                               §§push(RewardItemComponentVo.SIZE_SMALL);
                                                               if(!(_loc7_ && Boolean(param1)))
                                                               {
                                                                  §§goto(addr1027);
                                                               }
                                                               §§goto(addr1297);
                                                            }
                                                         }
                                                         addr955:
                                                      }
                                                      §§goto(addr1427);
                                                   }
                                             }
                                             §§push(param2);
                                             if(_loc6_ || Boolean(param2))
                                             {
                                                §§goto(addr785);
                                             }
                                          }
                                          switch(§§pop())
                                          {
                                             case 0:
                                                _loc3_.itemIcon = "FieldItem_" + param1.configPlayfieldItem.gfxId + "_small";
                                                if(!_loc7_)
                                                {
                                                   §§goto(addr990);
                                                }
                                                §§goto(addr1621);
                                             case 1:
                                                _loc3_.itemIcon = "FieldItem_" + param1.configPlayfieldItem.gfxId + "_level1_big";
                                                if(!(_loc7_ && Boolean(param1)))
                                                {
                                                   §§goto(addr1260);
                                                }
                                                §§goto(addr1349);
                                          }
                                          §§goto(addr1339);
                                       }
                                       §§goto(addr1705);
                                    }
                                 }
                                 addr1269:
                                 §§push(RewardItemComponentVo.SIZE_SMALL);
                                 if(_loc6_)
                                 {
                                    §§goto(addr1273);
                                 }
                                 §§goto(addr1663);
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                 if(!_loc7_)
                                 {
                                    §§push(_loc5_);
                                    if(_loc6_ || Boolean(param2))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc7_ && QuestGUIProxy))
                                          {
                                             §§goto(addr658);
                                          }
                                          §§goto(addr1269);
                                       }
                                       else
                                       {
                                          §§push(ServerResConst.RESOURCE_EXPERIENCE);
                                          if(!(_loc7_ && Boolean(param2)))
                                          {
                                             §§push(_loc5_);
                                             if(!_loc7_)
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc6_ || Boolean(param2))
                                                   {
                                                      §§goto(addr682);
                                                   }
                                                   §§goto(addr1445);
                                                }
                                                else
                                                {
                                                   §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                   if(_loc6_)
                                                   {
                                                      §§push(_loc5_);
                                                      if(_loc6_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr1056);
                                             }
                                             §§goto(addr1442);
                                          }
                                       }
                                       §§goto(addr1297);
                                    }
                                    §§goto(addr1273);
                                 }
                              }
                              addr1439:
                              §§push(_loc5_);
                              if(_loc6_)
                              {
                                 §§goto(addr1442);
                              }
                              §§goto(addr1680);
                           }
                           if(§§pop() === §§pop())
                           {
                              if(_loc6_ || Boolean(param2))
                              {
                                 §§push(3);
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§goto(addr714);
                                 }
                                 §§goto(addr1328);
                              }
                              §§goto(addr725);
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                              if(_loc6_)
                              {
                                 §§goto(addr719);
                              }
                           }
                           §§goto(addr1027);
                        }
                        §§push(_loc5_);
                        if(_loc6_ || Boolean(param2))
                        {
                           §§goto(addr427);
                        }
                        else
                        {
                           §§goto(addr1064);
                        }
                     }
                  }
                  §§push(RewardItemComponentVo.SIZE_SMALL);
                  if(!_loc7_)
                  {
                     §§goto(addr1439);
                  }
                  else
                  {
                     §§goto(addr1672);
                  }
               }
               if(§§pop() == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     _loc3_.cid = param1.assistConfig.id;
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§goto(addr1599);
                     }
                  }
                  §§goto(addr1610);
               }
               else
               {
                  §§push(null);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     _loc3_ = §§pop();
                     §§goto(addr1762);
                  }
               }
               §§goto(addr1776);
               addr53:
            }
            else
            {
               §§push(param1.goodConfig);
               if(!(_loc7_ && QuestGUIProxy))
               {
                  if(§§pop() != null)
                  {
                     if(_loc6_)
                     {
                        _loc3_.cid = param1.goodConfig.id;
                        if(!(_loc7_ && QuestGUIProxy))
                        {
                           §§push(param1.goodConfig);
                           if(_loc6_)
                           {
                           }
                           addr926:
                           §§push(§§pop().isSpecialGood);
                           if(!_loc7_)
                           {
                              if(§§pop())
                              {
                                 if(_loc6_)
                                 {
                                 }
                                 addr1599:
                                 _loc3_.type = RewardItemComponentVo.TYPE_ASSIST;
                                 if(!(_loc7_ && QuestGUIProxy))
                                 {
                                    addr1610:
                                    _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       §§goto(addr1621);
                                    }
                                 }
                                 §§goto(addr1771);
                              }
                              else
                              {
                                 _loc3_.type = RewardItemComponentVo.TYPE_NORMAL_GOOD;
                                 if(!(_loc6_ || QuestGUIProxy))
                                 {
                                    addr1145:
                                    _loc3_.type = RewardItemComponentVo.TYPE_NORMAL_PERMISSION;
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       addr1156:
                                       §§push(param1.configPlayfieldItem);
                                       if(_loc6_ || Boolean(param1))
                                       {
                                       }
                                       §§push(§§pop().isPremium);
                                    }
                                 }
                                 §§goto(addr1372);
                              }
                           }
                           addr1190:
                           if(§§pop())
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§goto(addr1198);
                              }
                              §§goto(addr1339);
                           }
                           else
                           {
                              _loc3_.priceIcon = RewardItemComponentVo.PRICE_ICON_PERMISSSON;
                              if(_loc6_)
                              {
                                 §§goto(addr1216);
                              }
                           }
                           §§goto(addr1385);
                        }
                        addr912:
                        _loc3_.type = RewardItemComponentVo.TYPE_EVENT_GOOD;
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           §§goto(addr955);
                        }
                        §§goto(addr1216);
                     }
                     _loc3_.type = RewardItemComponentVo.TYPE_SPECIAL_GOOD;
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§goto(addr955);
                     }
                     §§goto(addr1104);
                  }
                  else
                  {
                     §§push(param1.configPlayfieldItem);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        if(§§pop())
                        {
                           if(_loc6_)
                           {
                              addr1133:
                              _loc3_.cid = param1.configPlayfieldItem.id;
                              if(_loc6_ || Boolean(param2))
                              {
                                 §§goto(addr1145);
                              }
                              §§goto(addr1385);
                           }
                           §§goto(addr1156);
                        }
                        else if(param1.improvementConfig != null)
                        {
                           if(_loc6_)
                           {
                              §§goto(addr1372);
                           }
                           §§goto(addr1621);
                        }
                        else
                        {
                           §§push(param1.assistConfig);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              if(§§pop() != null)
                              {
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§goto(addr1567);
                                 }
                                 §§goto(addr1771);
                              }
                              §§goto(addr1762);
                           }
                        }
                        §§goto(addr1567);
                     }
                  }
                  §§push(§§pop().specialHighlighting);
                  if(_loc6_ || QuestGUIProxy)
                  {
                     addr1173:
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           §§goto(addr1176);
                        }
                        addr1771:
                        return new RewardItemComponentVo(_loc3_);
                     }
                  }
                  §§goto(addr1190);
               }
               §§push(§§pop().isEventGood);
               if(!(_loc7_ && QuestGUIProxy))
               {
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        §§goto(addr912);
                     }
                     else
                     {
                        §§goto(addr1133);
                     }
                  }
                  else
                  {
                     §§goto(addr926);
                     §§push(param1.goodConfig);
                  }
                  §§goto(addr926);
               }
               §§goto(addr1173);
            }
            §§goto(addr1156);
            §§push(param1.configPlayfieldItem);
         }
         _loc3_.type = RewardItemComponentVo.TYPE_RESOURCE;
         if(_loc6_)
         {
            _loc3_.size = param2;
            if(!(_loc7_ && Boolean(param1)))
            {
               §§goto(addr43);
            }
            §§goto(addr48);
         }
         §§goto(addr53);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRegister();
            if(_loc2_ || _loc2_)
            {
               this._questProxy = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
               if(_loc2_ || _loc2_)
               {
                  this._playerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  if(_loc1_)
                  {
                  }
                  addr109:
                  this._questDetailsDict = new Dictionary();
                  §§goto(addr113);
               }
            }
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(!(_loc1_ && _loc2_))
         {
            this._stockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
            if(_loc1_)
            {
            }
            addr113:
            return;
         }
         this._serverStorageProxy = facade.retrieveProxy(ServerStorageProxy.NAME) as ServerStorageProxy;
         if(_loc2_ || Boolean(this))
         {
         }
         §§goto(addr109);
      }
      
      public function getQuestDetailViewVo(param1:Number, param2:Boolean = false) : QuestDetailViewVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            if(param1)
            {
               if(_loc4_)
               {
                  if(!param2)
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr44);
               }
            }
            §§goto(addr49);
         }
         this.updateQuestTasks(this._questDetailsDict[param1]);
         if(!_loc3_)
         {
            addr44:
            return this._questDetailsDict[param1];
         }
         addr49:
         return null;
      }
      
      private function updateQuestTasks(param1:QuestDetailViewVo) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:QuestTaskVo = null;
         for each(_loc2_ in param1.tasks)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               if(_loc2_.isDepositTask)
               {
                  if(_loc6_ || Boolean(this))
                  {
                     this.setDepositTaskValues(_loc2_);
                     if(!_loc6_)
                     {
                        continue;
                     }
                  }
               }
            }
            _loc2_.currentRealCurrency = this._playerResourceProxy.realCurrency;
         }
      }
      
      public function getQuestSideDetailVo() : Vector.<QuestDetailViewVo>
      {
         var _loc27_:Boolean = true;
         var _loc28_:Boolean = false;
         var _loc2_:QuestDetailViewVo = null;
         var _loc3_:Array = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:* = null;
         var _loc7_:* = false;
         var _loc8_:* = false;
         var _loc9_:* = false;
         var _loc10_:QuestTaskVo = null;
         var _loc11_:* = false;
         var _loc12_:QuestPlayerVo = null;
         var _loc13_:QuestDetailViewVo = null;
         var _loc14_:QuestDetailViewVo = null;
         var _loc15_:QuestTaskDTO = null;
         var _loc16_:QuestVirtualTaskVo = null;
         var _loc17_:IQuestTaskItemDTO = null;
         var _loc18_:QuestTaskDTO = null;
         var _loc19_:IQuestTaskItemDTO = null;
         var _loc20_:Number = NaN;
         var _loc1_:Vector.<QuestDetailViewVo> = new Vector.<QuestDetailViewVo>(0);
         var _loc21_:* = 0;
         var _loc22_:* = this._questProxy.currentQuests;
         while(true)
         {
            §§push(§§hasnext(_loc22_,_loc21_));
            if(!_loc28_)
            {
               if(!§§pop())
               {
                  if(_loc27_ || Boolean(_loc2_))
                  {
                     if(_loc27_ || Boolean(_loc2_))
                     {
                        if(_loc27_)
                        {
                           addr1347:
                           §§push(0);
                           if(!_loc28_)
                           {
                              _loc21_ = §§pop();
                              if(_loc27_ || Boolean(_loc1_))
                              {
                              }
                              addr1307:
                              if(!_loc28_)
                              {
                                 §§push(0);
                              }
                           }
                           _loc21_ = §§pop();
                           if(_loc27_ || Boolean(this))
                           {
                              addr1326:
                              _loc22_ = _loc1_;
                              §§push(§§hasnext(_loc22_,_loc21_));
                              break;
                           }
                        }
                        return _loc1_;
                     }
                     _loc22_ = _loc1_;
                     addr1283:
                     §§push(§§hasnext(_loc22_,_loc21_));
                     if(!(_loc28_ && Boolean(_loc1_)))
                     {
                        if(§§pop())
                        {
                           _loc13_ = §§nextvalue(_loc21_,_loc22_);
                           if(_loc27_)
                           {
                              var _loc23_:int = 0;
                              if(_loc27_)
                              {
                                 var _loc24_:* = this._serverStorageProxy.uiDataDTO.viewedQuest;
                                 if(_loc27_)
                                 {
                                    addr1248:
                                    if(§§hasnext(_loc24_,_loc23_))
                                    {
                                    }
                                 }
                                 _loc13_.isNewQuest = false;
                                 §§goto(addr1248);
                              }
                              if(_loc27_)
                              {
                              }
                              §§goto(addr1283);
                           }
                           if(this._questDetailsDict[_loc13_.questID] != null)
                           {
                              if(!_loc28_)
                              {
                                 if(QuestDetailViewVo(this._questDetailsDict[_loc13_.questID]).checkChanged(_loc13_))
                                 {
                                    if(_loc27_ || Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              _loc13_.changed = true;
                           }
                           §§goto(addr1283);
                        }
                        if(!(_loc28_ && Boolean(_loc2_)))
                        {
                           if(_loc27_ || Boolean(_loc3_))
                           {
                              §§goto(addr1307);
                           }
                           §§goto(addr1326);
                        }
                     }
                     break;
                  }
                  addr1346:
                  §§goto(addr1347);
               }
               else
               {
                  _loc12_ = §§nextvalue(_loc21_,_loc22_);
                  if(_loc27_ || Boolean(_loc2_))
                  {
                     _loc11_ = false;
                  }
                  _loc3_ = [];
                  _loc2_ = new QuestDetailViewVo();
                  if(!(_loc28_ && Boolean(_loc2_)))
                  {
                     §§push(_loc2_);
                     §§push(LocaUtils);
                     §§push("rcl.quest");
                     §§push("rcl.quest.header.");
                     if(!_loc28_)
                     {
                        §§push(§§pop() + _loc12_.config.localizationIdentifier);
                     }
                     §§pop().questHeader = §§pop().getString(§§pop(),§§pop());
                  }
                  for each(_loc15_ in _loc12_.tasks)
                  {
                     §§push(_loc15_.taskConfig);
                     if(_loc27_)
                     {
                        if(§§pop().gfxId == QuestGFXIDLayerConstants.INTRODUCTION)
                        {
                           if(!_loc28_)
                           {
                              §§push(true);
                              if(!(_loc28_ && Boolean(_loc3_)))
                              {
                                 _loc11_ = §§pop();
                                 if(!(_loc28_ && Boolean(this)))
                                 {
                                    break;
                                 }
                              }
                              addr732:
                              _loc10_ = new QuestTaskVo();
                              _loc10_.taskDTO = _loc15_;
                              if(_loc27_)
                              {
                                 _loc10_.questSubType = _loc12_.questDto.config.questElementSubType;
                                 if(_loc27_)
                                 {
                                    _loc10_.questId = _loc12_.questDto.id;
                                    if(_loc27_)
                                    {
                                       _loc10_.gfxId = _loc15_.taskConfig.gfxId;
                                       if(_loc28_ && Boolean(this))
                                       {
                                       }
                                       addr815:
                                       _loc10_.instantFinishCosts = calculateCurrentSkipCosts(_loc15_);
                                       if(_loc27_ || Boolean(_loc3_))
                                       {
                                          _loc10_.currentRealCurrency = this._playerResourceProxy.realCurrency;
                                          if(_loc27_)
                                          {
                                          }
                                       }
                                       addr844:
                                       if(_loc9_)
                                       {
                                          if(_loc28_)
                                          {
                                             continue;
                                          }
                                       }
                                       _loc3_.push(_loc10_);
                                       continue;
                                    }
                                    _loc10_.taskText = _loc4_;
                                    if(_loc27_)
                                    {
                                       _loc10_.flavour = _loc6_;
                                       if(_loc27_)
                                       {
                                          _loc10_.finishedTaskText = _loc5_;
                                          if(!(_loc28_ && Boolean(this)))
                                          {
                                             _loc10_.linkParameter = this.configureLinkParameter(_loc15_);
                                             if(!(_loc28_ && Boolean(_loc1_)))
                                             {
                                                _loc10_.isActive = _loc7_;
                                                if(_loc28_ && Boolean(_loc3_))
                                                {
                                                   continue;
                                                }
                                                _loc10_.isCompleted = _loc8_;
                                                if(_loc27_)
                                                {
                                                   §§goto(addr815);
                                                }
                                             }
                                          }
                                          §§goto(addr815);
                                       }
                                    }
                                 }
                                 _loc10_.isVirtual = false;
                                 if(_loc28_ && Boolean(_loc2_))
                                 {
                                    continue;
                                 }
                                 §§goto(addr844);
                              }
                              this.setDepositTaskValues(_loc10_);
                              if(_loc28_)
                              {
                                 continue;
                              }
                              §§goto(addr815);
                           }
                           else
                           {
                              addr473:
                              §§push(_loc15_.elementState == QuestSystemStateConst.DONE);
                              if(!_loc28_)
                              {
                                 addr480:
                                 §§push(§§pop());
                                 if(_loc27_ || Boolean(_loc3_))
                                 {
                                    addr488:
                                    _loc8_ = §§pop();
                                    if(_loc27_ || Boolean(this))
                                    {
                                       addr576:
                                       §§push(_loc15_.elementState == QuestSystemStateConst.ACTIVE);
                                       if(!_loc28_)
                                       {
                                          addr503:
                                          _loc7_ = §§pop();
                                          if(_loc27_)
                                          {
                                             addr506:
                                             §§push(_loc15_.taskConfig);
                                             if(_loc27_)
                                             {
                                                §§push(§§pop().questElementSubType == QuestSystemTypeConstants.SUB_TYPE_DEPOSIT_GOOD);
                                                if(!(_loc28_ && Boolean(this)))
                                                {
                                                   addr522:
                                                   if(!§§pop())
                                                   {
                                                      if(_loc27_)
                                                      {
                                                      }
                                                   }
                                                }
                                                addr548:
                                                §§push(§§pop());
                                                if(_loc27_ || Boolean(_loc1_))
                                                {
                                                   _loc9_ = §§pop();
                                                   if(_loc27_)
                                                   {
                                                      §§push(_loc12_.state);
                                                      if(_loc27_)
                                                      {
                                                         if(§§pop() == QuestSystemStateConst.DONE)
                                                         {
                                                            if(_loc27_)
                                                            {
                                                               §§push(true);
                                                               if(_loc27_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                            addr642:
                                                            _loc15_.currentValue = _loc15_.taskConfig.questTaskTarget.target;
                                                            if(!_loc28_)
                                                            {
                                                               addr650:
                                                               §§push(QuestTextFactory);
                                                               §§push(LocaUtils);
                                                               §§push("rcl.quest");
                                                               §§push("rcl.quest.task.header.");
                                                               if(_loc27_)
                                                               {
                                                                  §§push(§§pop() + _loc15_.taskConfig.localizationIdentifier);
                                                               }
                                                               §§push(§§pop().replaceWildCards(§§pop().getString(§§pop(),§§pop()),_loc15_));
                                                               if(_loc27_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc27_ || Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                               _loc4_ = §§pop();
                                                               if(_loc27_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr707:
                                                      _loc5_ = §§pop();
                                                      if(_loc28_)
                                                      {
                                                      }
                                                      §§goto(addr732);
                                                   }
                                                   addr731:
                                                   §§push(QuestTextFactory);
                                                   §§push(LocaUtils);
                                                   §§push("rcl.quest");
                                                   §§push("rcl.quest.task.header.");
                                                   if(!_loc28_)
                                                   {
                                                      §§push(§§pop() + _loc15_.taskConfig.localizationIdentifier);
                                                   }
                                                   §§push(§§pop().replaceWildCards(§§pop().getString(§§pop(),§§pop()),_loc15_,true));
                                                   if(!_loc28_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc27_)
                                                      {
                                                         §§goto(addr707);
                                                      }
                                                      addr730:
                                                      §§push(§§pop());
                                                   }
                                                   _loc6_ = §§pop();
                                                   §§goto(addr732);
                                                }
                                                addr634:
                                                if(§§pop())
                                                {
                                                   if(!(_loc28_ && Boolean(_loc2_)))
                                                   {
                                                      §§goto(addr642);
                                                   }
                                                   §§goto(addr732);
                                                }
                                                §§goto(addr650);
                                             }
                                          }
                                          addr590:
                                          addr592:
                                          if(_loc15_.taskConfig.questElementSubType == QuestSystemTypeConstants.RESOURCE_PLAYER)
                                          {
                                             if(!_loc28_)
                                             {
                                                addr599:
                                                var _loc25_:* = 0;
                                                addr598:
                                                if(!_loc28_)
                                                {
                                                   var _loc26_:* = _loc15_.taskConfig.questTaskTarget.questTaskItem;
                                                   loop4:
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc26_,_loc25_));
                                                      addr628:
                                                      while(§§pop())
                                                      {
                                                         _loc17_ = §§nextvalue(_loc25_,_loc26_);
                                                         if(_loc17_.questTaskItemType == ServerResConst.RESOURCE_POPULATION)
                                                         {
                                                            if(_loc27_)
                                                            {
                                                               _loc15_.currentValue = this._playerResourceProxy.population;
                                                            }
                                                         }
                                                         continue loop4;
                                                      }
                                                      addr629:
                                                   }
                                                }
                                                if(_loc27_)
                                                {
                                                }
                                                §§goto(addr650);
                                             }
                                             §§goto(addr642);
                                          }
                                          §§goto(addr634);
                                          §§push(_loc8_);
                                       }
                                       _loc8_ = §§pop();
                                       if(!_loc28_)
                                       {
                                          §§push(false);
                                          if(_loc28_)
                                          {
                                          }
                                          §§goto(addr634);
                                       }
                                    }
                                    addr710:
                                    §§push(QuestTextFactory);
                                    §§push(LocaUtils);
                                    §§push("rcl.quest");
                                    §§push("rcl.quest.task.flavor.");
                                    if(!_loc28_)
                                    {
                                       §§push(§§pop() + _loc15_.taskConfig.localizationIdentifier);
                                    }
                                    §§push(§§pop().replaceWildCards(§§pop().getString(§§pop(),§§pop()),_loc15_));
                                    if(_loc27_ || Boolean(_loc1_))
                                    {
                                       §§goto(addr730);
                                    }
                                    §§goto(addr731);
                                 }
                                 _loc7_ = §§pop();
                                 if(_loc27_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr590);
                                 }
                                 §§goto(addr710);
                              }
                           }
                           §§pop();
                           if(!(_loc28_ && Boolean(_loc3_)))
                           {
                              addr533:
                              §§push(_loc15_.taskConfig);
                              if(_loc28_ && Boolean(_loc1_))
                              {
                              }
                              §§goto(addr592);
                           }
                           §§goto(addr598);
                        }
                        else
                        {
                           §§push(_loc15_.taskConfig);
                           if(_loc27_ || Boolean(this))
                           {
                              if(§§pop().questElementSubType == QuestSystemTypeConstants.SCREEN)
                              {
                                 continue;
                              }
                              if(!_loc28_)
                              {
                                 if(this._questProxy.virtualTaskDescriptor.virtualTasks[_loc15_.taskConfig.localizationIdentifier] != null)
                                 {
                                    if(_loc27_ || Boolean(this))
                                    {
                                       §§push(0);
                                       if(_loc27_)
                                       {
                                          _loc25_ = §§pop();
                                          if(!_loc28_)
                                          {
                                             _loc26_ = this._questProxy.virtualTaskDescriptor.virtualTasks[_loc15_.taskConfig.localizationIdentifier];
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc26_,_loc25_));
                                                if(_loc27_ || Boolean(_loc3_))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!_loc28_)
                                                      {
                                                         if(_loc28_)
                                                         {
                                                         }
                                                         §§goto(addr598);
                                                      }
                                                      §§goto(addr629);
                                                   }
                                                   else
                                                   {
                                                      _loc16_ = §§nextvalue(_loc25_,_loc26_);
                                                      if(_loc27_)
                                                      {
                                                         §§push(LocaUtils);
                                                         §§push("rcl.quest");
                                                         §§push("rcl.quest.task.header.");
                                                         if(!(_loc28_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop() + _loc16_.localeId);
                                                         }
                                                         §§push(§§pop().getString(§§pop(),§§pop()));
                                                         if(!(_loc28_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(§§pop());
                                                            if(!(_loc28_ && Boolean(_loc3_)))
                                                            {
                                                               _loc4_ = §§pop();
                                                               if(_loc28_ && Boolean(_loc3_))
                                                               {
                                                               }
                                                               addr317:
                                                               _loc10_ = new QuestTaskVo();
                                                               _loc10_.taskDTO = _loc15_;
                                                               if(_loc27_ || Boolean(_loc1_))
                                                               {
                                                                  _loc10_.questSubType = _loc12_.questDto.config.questElementSubType;
                                                                  if(!(_loc28_ && Boolean(_loc2_)))
                                                                  {
                                                                     _loc10_.questId = _loc12_.questDto.id;
                                                                     if(_loc27_)
                                                                     {
                                                                        _loc10_.configQuestId = _loc12_.questDto.config.id;
                                                                        if(!_loc28_)
                                                                        {
                                                                           _loc10_.gfxId = _loc16_.gfxId;
                                                                           if(_loc28_)
                                                                           {
                                                                           }
                                                                           addr385:
                                                                           _loc10_.flavour = _loc6_;
                                                                           if(_loc28_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                           addr390:
                                                                           _loc10_.linkParameter = this.configureLinkParameter(_loc15_);
                                                                           if(_loc27_ || Boolean(_loc2_))
                                                                           {
                                                                           }
                                                                           addr412:
                                                                           _loc10_.isCompleted = _loc8_;
                                                                           if(_loc28_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                        addr402:
                                                                        _loc10_.isActive = _loc7_;
                                                                        if(_loc27_ || Boolean(this))
                                                                        {
                                                                           §§goto(addr412);
                                                                        }
                                                                        _loc3_.push(_loc10_);
                                                                        continue;
                                                                     }
                                                                  }
                                                                  _loc10_.taskText = _loc4_;
                                                                  if(!(_loc28_ && Boolean(_loc2_)))
                                                                  {
                                                                     _loc10_.finishedTaskText = _loc4_;
                                                                     if(!(_loc28_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§goto(addr385);
                                                                     }
                                                                     §§goto(addr402);
                                                                  }
                                                                  §§goto(addr390);
                                                               }
                                                               _loc10_.isVirtual = true;
                                                               if(_loc28_ && Boolean(_loc3_))
                                                               {
                                                                  continue;
                                                               }
                                                               §§goto(addr402);
                                                            }
                                                            addr278:
                                                            _loc6_ = §§pop();
                                                            if(!(_loc28_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(_loc16_.isCompleted);
                                                               if(_loc27_ || Boolean(_loc1_))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc28_ && Boolean(_loc1_)))
                                                                  {
                                                                     _loc8_ = §§pop();
                                                                     if(!_loc28_)
                                                                     {
                                                                        §§push(_loc16_.isActive);
                                                                        if(!(_loc28_ && Boolean(this)))
                                                                        {
                                                                           §§push(§§pop());
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               _loc7_ = §§pop();
                                                            }
                                                            §§goto(addr317);
                                                         }
                                                         addr277:
                                                         §§goto(addr278);
                                                         §§push(§§pop());
                                                      }
                                                      §§push(LocaUtils);
                                                      §§push("rcl.quest");
                                                      §§push("rcl.quest.task.flavor.");
                                                      if(!(_loc28_ && Boolean(_loc1_)))
                                                      {
                                                         §§push(§§pop() + _loc16_.localeId);
                                                      }
                                                      §§push(§§pop().getString(§§pop(),§§pop()));
                                                      if(_loc27_ || Boolean(_loc1_))
                                                      {
                                                         §§goto(addr277);
                                                      }
                                                      §§goto(addr278);
                                                   }
                                                }
                                                break;
                                             }
                                             §§goto(addr628);
                                          }
                                          if(_loc28_)
                                          {
                                          }
                                          §§goto(addr642);
                                       }
                                       §§goto(addr599);
                                    }
                                    §§goto(addr506);
                                 }
                                 §§push(_loc15_.elementState == QuestSystemStateConst.VALID);
                                 if(!_loc28_)
                                 {
                                    §§push(§§pop());
                                    if(_loc27_ || Boolean(_loc3_))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc28_ && Boolean(_loc1_)))
                                          {
                                             §§pop();
                                             if(!_loc28_)
                                             {
                                                §§goto(addr473);
                                             }
                                             §§goto(addr533);
                                          }
                                          §§goto(addr488);
                                       }
                                       §§goto(addr480);
                                    }
                                    §§goto(addr522);
                                 }
                                 §§goto(addr503);
                              }
                              §§goto(addr650);
                           }
                        }
                     }
                     §§push(§§pop().questElementSubType == QuestSystemTypeConstants.SUB_TYPE_DEPOSIT_RESOURCE);
                     if(!_loc28_)
                     {
                        §§goto(addr548);
                     }
                     §§goto(addr576);
                  }
                  if(!(_loc28_ && Boolean(this)))
                  {
                     if(!_loc28_)
                     {
                        §§push(_loc11_);
                        if(_loc27_)
                        {
                           if(§§pop())
                           {
                              if(!_loc28_)
                              {
                                 continue;
                              }
                              addr925:
                              §§push(_loc2_);
                              §§push(LocaUtils);
                              §§push("rcl.quest");
                              §§push("rcl.quest.avatar.");
                              if(!(_loc28_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop() + _loc12_.config.questElementSubType.toLowerCase());
                              }
                              §§pop().avatarName = §§pop().getString(§§pop(),§§pop());
                              if(_loc27_)
                              {
                                 §§push(_loc2_);
                                 if(_loc27_)
                                 {
                                    addr985:
                                    if(!_loc2_.isQuestComplete)
                                    {
                                       §§push(LocaUtils);
                                       §§push("rcl.quest");
                                       §§push("rcl.quest.flavor.");
                                       if(!_loc28_)
                                       {
                                          §§push(§§pop() + _loc12_.config.localizationIdentifier);
                                       }
                                       §§push(§§pop().getString(§§pop(),§§pop()));
                                       if(!_loc28_)
                                       {
                                          addr984:
                                          §§push(§§pop());
                                       }
                                    }
                                    §§pop().bubbleText = §§pop();
                                    if(_loc27_ || Boolean(_loc2_))
                                    {
                                       _loc2_.questGfxId = _loc12_.config.gfxId;
                                       if(_loc27_ || Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    _loc1_.push(_loc2_);
                                    continue;
                                 }
                                 §§push(LocaUtils);
                                 §§push("rcl.quest");
                                 §§push("rcl.quest.completed.");
                                 if(_loc27_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop() + _loc12_.config.localizationIdentifier);
                                 }
                                 §§push(§§pop().getString(§§pop(),§§pop()));
                                 if(_loc27_)
                                 {
                                    §§push(§§pop());
                                    if(_loc28_)
                                    {
                                       §§goto(addr984);
                                    }
                                 }
                                 §§goto(addr985);
                              }
                              addr1152:
                              _loc2_.questGiverGfxId = _loc12_.questGiverGfxId;
                              if(_loc28_ && Boolean(_loc2_))
                              {
                                 continue;
                              }
                              §§goto(addr985);
                           }
                           else
                           {
                              checkTasks(_loc12_,_loc3_);
                              if(_loc27_ || Boolean(_loc2_))
                              {
                              }
                           }
                           _loc2_.lastUpdated = _loc12_.lastUpdated;
                           if(_loc27_ || Boolean(_loc1_))
                           {
                              addr1016:
                              §§push(_loc2_);
                              if(_loc27_)
                              {
                                 addr1027:
                                 if(!_loc2_.isQuestComplete)
                                 {
                                    §§push("quest");
                                 }
                                 §§pop().polaroid = §§pop();
                                 if(_loc27_ || Boolean(_loc2_))
                                 {
                                    _loc2_.questID = _loc12_.id;
                                    if(_loc27_ || Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 §§push(_loc12_.config.gfxId == GFXID_SELLING_TASK);
                              }
                              §§push("reward");
                              if(_loc27_)
                              {
                              }
                              §§goto(addr1027);
                           }
                           §§push(_loc12_.config);
                           if(!_loc28_)
                           {
                              §§push(§§pop().gfxId == GFXID_PRODUCTION_TASK);
                              if(_loc27_ || Boolean(_loc1_))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc28_)
                                    {
                                    }
                                 }
                              }
                              §§pop();
                              if(!_loc28_)
                              {
                                 §§goto(addr1027);
                              }
                              §§goto(addr1152);
                           }
                           §§goto(addr1027);
                        }
                        if(§§pop())
                        {
                           if(_loc27_ || Boolean(this))
                           {
                              _loc23_ = 0;
                              if(_loc27_ || Boolean(_loc3_))
                              {
                                 for each(_loc18_ in _loc12_.tasks)
                                 {
                                    for each(_loc19_ in _loc18_.taskConfig.questTaskTarget.questTaskItem)
                                    {
                                       if(_loc19_.questTaskItemType == QuestSystemTaskTargetTypeConstants.GOOD)
                                       {
                                          if(_loc27_ || Boolean(_loc1_))
                                          {
                                             _loc2_.targetGoodGfxId = this._configProxy.goods[_loc19_.questTaskItemID].gfxId;
                                          }
                                          break;
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr985);
                        }
                        §§goto(addr1152);
                     }
                     _loc2_.tasks = _loc3_;
                     if(!_loc27_)
                     {
                        continue;
                     }
                     _loc2_.rewards = getQuestRewards(_loc12_);
                     if(!(_loc28_ && Boolean(_loc2_)))
                     {
                        _loc2_.drops = getQuestDrops(_loc12_);
                        if(_loc27_)
                        {
                           _loc2_.isQuestComplete = _loc12_.state == QuestSystemStateConst.DONE;
                           if(_loc27_ || Boolean(_loc3_))
                           {
                              §§goto(addr925);
                           }
                           §§goto(addr1016);
                        }
                        §§goto(addr1027);
                     }
                     §§goto(addr925);
                  }
                  if(!(_loc28_ && Boolean(this)))
                  {
                     §§goto(addr925);
                  }
                  §§goto(addr985);
               }
            }
            break;
         }
         while(§§pop())
         {
            _loc14_ = §§nextvalue(_loc21_,_loc22_);
            if(!_loc28_)
            {
               this._questDetailsDict[_loc14_.questID] = _loc14_;
            }
         }
         §§goto(addr1346);
      }
      
      private function configureLinkParameter(param1:QuestTaskDTO) : Array
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:ConfigPlayfieldItemDTO = null;
         var _loc4_:IQuestTaskItemDTO = null;
         var _loc2_:Array = [];
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            if(!param1.taskConfig.questTaskTarget)
            {
            }
            §§goto(addr117);
         }
         for each(_loc4_ in param1.taskConfig.questTaskTarget.questTaskItem)
         {
            if(_loc4_.questTaskItemType != QuestSystemTaskTargetTypeConstants.PLAYFIELDITEM)
            {
               continue;
            }
            _loc3_ = this._configProxy.config.items[_loc4_.questTaskItemID];
            if(_loc8_)
            {
               §§push(Boolean(_loc3_));
               if(_loc8_)
               {
                  if(§§pop())
                  {
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        §§pop();
                        if(_loc8_)
                        {
                           §§push(_loc3_.isUpgrade);
                           if(_loc8_ || Boolean(param1))
                           {
                           }
                        }
                        addr112:
                        break;
                     }
                  }
                  addr105:
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(_loc7_)
                  {
                  }
                  §§goto(addr112);
               }
               §§goto(addr105);
               §§push(!§§pop());
            }
            _loc2_.push(_loc3_.id);
            §§goto(addr112);
         }
         addr117:
         return _loc2_;
      }
      
      private function setDepositTaskValues(param1:QuestTaskVo) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:ConfigGoodDTO = null;
         var _loc3_:ConfigResourceDTO = null;
         var _loc4_:IQuestTaskItemDTO = null;
         for each(_loc4_ in param1.taskDTO.taskConfig.questTaskTarget.questTaskItem)
         {
            §§push(_loc4_.questTaskItemType);
            if(!_loc8_)
            {
               addr92:
               §§push(QuestSystemTaskTargetTypeConstants.GOOD);
               if(_loc7_ || Boolean(_loc3_))
               {
                  addr93:
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§push(this._configProxy);
                        if(_loc7_ || Boolean(this))
                        {
                           §§push(§§pop().config);
                           if(!(_loc8_ && Boolean(this)))
                           {
                              _loc2_ = §§pop().goods[_loc4_.questTaskItemID];
                              if(!_loc8_)
                              {
                                 if(!_loc2_)
                                 {
                                    continue;
                                 }
                              }
                              break;
                           }
                        }
                        addr103:
                        _loc3_ = §§pop().resources[_loc4_.questTaskItemID];
                        if(_loc7_ || Boolean(param1))
                        {
                           if(!_loc3_)
                           {
                              continue;
                           }
                        }
                        break;
                     }
                     addr102:
                     §§goto(addr103);
                     §§push(§§pop().config);
                  }
                  else
                  {
                     §§push(_loc4_.questTaskItemType);
                  }
                  §§goto(addr102);
                  §§push(this._configProxy);
               }
               if(§§pop() != §§pop())
               {
                  continue;
               }
               §§goto(addr93);
            }
            §§goto(addr92);
            §§push(QuestSystemTaskTargetTypeConstants.RESOURCE);
         }
         if(!_loc8_)
         {
            if(_loc2_)
            {
               if(!(_loc8_ && Boolean(this)))
               {
                  param1.depositGood = _loc2_;
                  if(_loc7_)
                  {
                     param1.currentDepositStock = this._stockProxy.getGoodByConfigId(_loc2_.id).playerStock;
                     if(_loc7_)
                     {
                     }
                     §§goto(addr208);
                  }
                  addr169:
                  param1.currentDepositStock = this._playerResourceProxy.getResourceAmountByConstant(_loc3_.type);
                  if(_loc7_ || Boolean(param1))
                  {
                  }
                  §§goto(addr208);
               }
               addr200:
               param1.taskDTO.currentValue = param1.taskDTO.taskConfig.questTaskTarget.target;
               §§goto(addr208);
            }
            else if(_loc3_)
            {
               if(_loc7_ || Boolean(_loc3_))
               {
                  param1.depositResource = _loc3_;
                  if(_loc8_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr208);
               }
               §§goto(addr169);
            }
            §§goto(addr190);
         }
         addr190:
         if(param1.isCompleted)
         {
            if(!(_loc8_ && Boolean(param1)))
            {
               §§goto(addr200);
            }
         }
         addr208:
      }
   }
}

