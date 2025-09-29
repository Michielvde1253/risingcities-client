package net.bigpoint.cityrama.model.detailViews
{
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class QuestTextFactory
   {
      private static const BUILDINGNAME:String = "{buildingname}";
      
      private static const PROGRESSTOCOMPLETE:String = "{quantityToReach}";
      
      private static const PROGRESSCURRENT:String = "{quantityReached}";
      
      private static const PLAYERNAME:String = "{PLAYERNAME}";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         BUILDINGNAME = "{buildingname}";
         if(_loc1_ || _loc2_)
         {
         }
         §§goto(addr54);
      }
      
      private static const GOODNAME:String = "{goodname}";
      
      if(!_loc2_)
      {
         PROGRESSTOCOMPLETE = "{quantityToReach}";
         if(_loc1_ || _loc1_)
         {
            §§goto(addr54);
         }
         addr54:
         PROGRESSCURRENT = "{quantityReached}";
         if(_loc1_)
         {
            addr59:
            PLAYERNAME = "{PLAYERNAME}";
         }
         return;
      }
      §§goto(addr59);
      
      public function QuestTextFactory()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      public static function replaceWildCards(param1:String, param2:QuestTaskDTO = null, param3:Boolean = false) : String
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:* = null;
         var _loc6_:RegExp = null;
         var _loc7_:* = null;
         if(!_loc9_)
         {
            §§push(param1);
            if(_loc8_ || Boolean(param1))
            {
               if(§§pop() == null)
               {
                  if(_loc9_ && QuestTextFactory)
                  {
                  }
                  addr59:
                  var _loc4_:* = §§pop();
                  if(!_loc9_)
                  {
                     if(param2 != null)
                     {
                        if(_loc9_)
                        {
                        }
                        addr329:
                        _loc6_ = /{quantityToReach}/g;
                        if(!(_loc9_ && QuestTextFactory))
                        {
                           §§push(param2.taskConfig.questTaskTarget.target.toString());
                           if(_loc8_ || Boolean(param2))
                           {
                              _loc5_ = §§pop();
                              if(_loc8_)
                              {
                                 §§push(_loc4_);
                                 if(!(_loc9_ && Boolean(param1)))
                                 {
                                    §§push(§§pop().replace(_loc6_,_loc5_));
                                 }
                              }
                           }
                           _loc4_ = §§pop();
                        }
                        addr371:
                        §§push(_loc4_);
                        if(_loc8_ || Boolean(param2))
                        {
                           §§push(PROGRESSCURRENT);
                           if(_loc8_)
                           {
                              addr382:
                              if(§§pop().indexOf(§§pop()) != -1)
                              {
                                 if(!(_loc9_ && QuestTextFactory))
                                 {
                                    addr392:
                                    _loc6_ = /{quantityReached}/g;
                                    if(!(_loc9_ && param3))
                                    {
                                       §§push(param2.currentValue.toString());
                                       if(!(_loc9_ && QuestTextFactory))
                                       {
                                          _loc5_ = §§pop();
                                          if(_loc8_)
                                          {
                                          }
                                          addr423:
                                          §§push(param2.taskConfig.questTaskTarget.target.toString());
                                          if(_loc8_)
                                          {
                                             _loc5_ = §§pop();
                                             if(_loc8_ || param3)
                                             {
                                                addr439:
                                                §§push(_loc4_);
                                                if(_loc8_)
                                                {
                                                }
                                                addr446:
                                                _loc4_ = §§pop();
                                             }
                                          }
                                       }
                                       §§goto(addr446);
                                       §§push(§§pop().replace(_loc6_,_loc5_));
                                    }
                                    if(param3)
                                    {
                                       if(!_loc9_)
                                       {
                                          §§goto(addr423);
                                       }
                                    }
                                    §§goto(addr439);
                                 }
                                 §§goto(addr454);
                              }
                           }
                           §§goto(addr451);
                        }
                        addr450:
                        addr451:
                        if(§§pop().indexOf(§§pop()) != -1)
                        {
                           §§goto(addr454);
                        }
                        addr454:
                        _loc6_ = /{PLAYERNAME}/g;
                        if(!(_loc9_ && Boolean(param2)))
                        {
                           §§push((Facade.getInstance().retrieveProxy(PlayerProxy.NAME) as PlayerProxy).player.playerName);
                           if(!_loc9_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(param2))
                              {
                                 _loc5_ = §§pop();
                                 if(!(_loc9_ && param3))
                                 {
                                    §§push(_loc4_);
                                    if(_loc9_)
                                    {
                                    }
                                 }
                              }
                              addr508:
                              _loc4_ = §§pop();
                           }
                           §§goto(addr508);
                           §§push(§§pop().replace(_loc6_,_loc5_));
                        }
                        return _loc4_;
                        §§push(PLAYERNAME);
                     }
                     §§push(_loc4_);
                     if(!_loc9_)
                     {
                        §§goto(addr450);
                     }
                     §§goto(addr454);
                  }
                  §§push(_loc4_);
                  if(_loc8_ || Boolean(param1))
                  {
                     §§push(BUILDINGNAME);
                     if(_loc8_)
                     {
                        if(§§pop().indexOf(§§pop()) != -1)
                        {
                           if(!(_loc9_ && QuestTextFactory))
                           {
                              _loc6_ = /{buildingname}/g;
                              if(!(_loc9_ && Boolean(param2)))
                              {
                                 §§push(ConfigPlayfieldItemDTO(configProxy.config.items[param2.taskConfig.questTaskTarget.questTaskItem[0].questTaskItemID]).localeId);
                                 if(_loc8_ || Boolean(param2))
                                 {
                                    §§push(§§pop());
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       _loc7_ = §§pop();
                                       if(!(_loc9_ && QuestTextFactory))
                                       {
                                          §§push(ResourceManager.getInstance());
                                          §§push("rcl.playfielditems.name");
                                          if(_loc8_ || param3)
                                          {
                                             addr162:
                                             §§push("");
                                             if(!_loc9_)
                                             {
                                                §§push(§§pop() + §§pop());
                                             }
                                             §§push(§§pop().getString(§§pop(),§§pop()));
                                             if(!(_loc9_ && QuestTextFactory))
                                             {
                                                §§push(§§pop());
                                                if(!(_loc9_ && param3))
                                                {
                                                   _loc5_ = §§pop();
                                                   if(!_loc9_)
                                                   {
                                                      §§push(_loc4_);
                                                      if(_loc8_)
                                                      {
                                                      }
                                                   }
                                                }
                                                §§push(§§pop().replace(_loc6_,_loc5_));
                                             }
                                          }
                                          §§push("rcl.playfielditems.name.");
                                          if(!(_loc9_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() + _loc7_);
                                          }
                                          §§goto(addr162);
                                       }
                                    }
                                 }
                                 _loc4_ = §§pop();
                              }
                           }
                           §§goto(addr392);
                        }
                        §§push(_loc4_);
                        if(_loc8_ || param3)
                        {
                           §§push(GOODNAME);
                           if(_loc8_)
                           {
                              if(§§pop().indexOf(§§pop()) != -1)
                              {
                                 if(_loc8_ || Boolean(param1))
                                 {
                                    _loc6_ = /{goodname}/g;
                                    if(_loc8_)
                                    {
                                       §§push(ConfigGoodDTO(configProxy.config.goods[param2.taskConfig.questTaskTarget.questTaskItem[0].questTaskItemID]).localeId);
                                       if(!(_loc9_ && QuestTextFactory))
                                       {
                                          §§push(§§pop());
                                          if(_loc8_)
                                          {
                                             _loc7_ = §§pop();
                                             if(!(_loc9_ && QuestTextFactory))
                                             {
                                                §§push(ResourceManager.getInstance());
                                                §§push("rcl.goods.goodname");
                                                if(!(_loc9_ && param3))
                                                {
                                                   addr286:
                                                   §§push("");
                                                   if(!(_loc9_ && QuestTextFactory))
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                   }
                                                   §§push(§§pop().getString(§§pop(),§§pop()));
                                                   if(!(_loc9_ && Boolean(param1)))
                                                   {
                                                      §§push(§§pop());
                                                      if(!_loc9_)
                                                      {
                                                         _loc5_ = §§pop();
                                                         if(_loc9_ && QuestTextFactory)
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                §§push("rcl.goods.goodname.");
                                                if(!(_loc9_ && param3))
                                                {
                                                   §§push(§§pop() + _loc7_);
                                                }
                                                §§goto(addr286);
                                             }
                                          }
                                          addr317:
                                          _loc4_ = §§pop();
                                       }
                                       addr313:
                                       §§goto(addr317);
                                       §§push(§§pop().replace(_loc6_,_loc5_));
                                    }
                                    §§push(_loc4_);
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       §§goto(addr313);
                                    }
                                    §§goto(addr317);
                                 }
                                 §§goto(addr392);
                              }
                              §§push(_loc4_);
                              if(!_loc9_)
                              {
                                 §§push(PROGRESSTOCOMPLETE);
                                 if(_loc8_)
                                 {
                                    if(§§pop().indexOf(§§pop()) != -1)
                                    {
                                       if(_loc8_)
                                       {
                                          §§goto(addr329);
                                       }
                                       §§goto(addr392);
                                    }
                                    §§goto(addr371);
                                 }
                              }
                           }
                        }
                        §§goto(addr454);
                     }
                     §§goto(addr382);
                  }
                  §§goto(addr329);
               }
               §§push(param1);
               if(!(_loc9_ && Boolean(param2)))
               {
                  §§push(§§pop());
               }
               §§goto(addr59);
            }
            §§goto(addr49);
         }
         §§push(param1);
         if(!(_loc9_ && QuestTextFactory))
         {
            addr49:
            return §§pop();
         }
         §§goto(addr59);
      }
      
      private static function get configProxy() : GameConfigProxy
      {
         return Facade.getInstance().retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
      }
   }
}

