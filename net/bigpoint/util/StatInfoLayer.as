package net.bigpoint.util
{
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.init.SystemManager;
   
   public class StatInfoLayer
   {
      public static const STEN_GAMECLIENTLOADS:int = 51300;
      
      public static const STEN_GAMECLIENTLOADED:int = 51500;
      
      public static const STEN_TUTORIAL_STARTED:int = 51530;
      
      public static const STEN_TUTORIAL_FINISHED:int = 51570;
      
      public static const STEN_USER_ENTERED_GAME:int = 51800;
      
      public static const STEN_USER_FIRST_INGAME_ACTIVITY:int = 51900;
      
      public static const STEN_USER_DISCONNECTS:int = 59100;
      
      public static const STEN_USER_RECONNECTS:int = 59200;
      
      public static const LOADER_STARTS:int = 1000000;
      
      public static const LOADER_10:int = 1000010;
      
      public static const LOADER_20:int = 1000020;
      
      public static const LOADER_30:int = 1000030;
      
      public static const LOADER_40:int = 1000040;
      
      public static const LOADER_50:int = 1000050;
      
      public static const LOADER_60:int = 1000060;
      
      public static const LOADER_70:int = 1000070;
      
      public static const LOADER_80:int = 1000080;
      
      public static const LOADER_90:int = 1000090;
      
      public static const LOADER_100:int = 1000100;
      
      public static const WELCOME_SCREEN:int = 1000200;
      
      public static const DAILY_LOGIN:int = 1000250;
      
      public static const TUTORIAL_CLICK_URBIE:int = 1000350;
      
      public static const TUTORIAL_CLICK_ENERGY:int = 1000400;
      
      public static const TUTORIAL_FIRST_REWARD_SCREEN:int = 1000450;
      
      public static const TUTORIAL_RP_CLICK_MENUE:int = 1000500;
      
      public static const TUTORIAL_RP_CLICK_SUBMENUE:int = 1000550;
      
      public static const TUTORIAL_RP_CLICK_ITEM:int = 1000600;
      
      public static const TUTORIAL_RP_PLACING_ITEM:int = 1000650;
      
      public static const URBIE_HARVEST_VISIBLE1:int = 1000700;
      
      public static const REWARDSCRREN_LEVEL1:int = 1000750;
      
      public static const LEVEL2_SCREEN_OK:int = 1000800;
      
      public static const CAMPING_CLICK_MENUE:int = 1001000;
      
      public static const CAMPING_CLICK_SUBMENUE_LEISURE:int = 1001100;
      
      public static const CAMPING_CLICK_ITEM:int = 1001200;
      
      public static const CAMPING_PLACING_ITEM:int = 1001300;
      
      public static const CAMPING_BOOST_SUCCEEDS:int = 1001400;
      
      public static const GENERATOR_CLICK_INVENTORY_MENUE:int = 1001500;
      
      public static const GENERATOR_PLACING_ITEM:int = 1001600;
      
      public static const GENERATOR_REWARD_SCREEN:int = 1001700;
      
      public static const QUEST_COTTAGE_INFOSCREEN:int = 10002000;
      
      public static const QUEST_COTTAGE_PLACING:int = 10002100;
      
      public static const QUEST_COTTAGE_REWARD_SCREEN:int = 10002200;
      
      public static const QUEST_COTTAGE_HARVEST_REWARD:int = 10002300;
      
      public static const QUEST_COTTAGE_HARVEST_INFOSCREEN:int = 10003000;
      
      public static const QUEST_SMALLFACOTRY_INFOSCREEN:int = 10003050;
      
      public static const QUEST_SMALLFACOTRY_PLACING:int = 10003100;
      
      public static const QUEST_SMALLFACOTRY_OPEN_SCREEN:int = 10003200;
      
      public static const QUEST_SMALLFACOTRY_PRODUCING_FIRSTDUCK:int = 10003300;
      
      public static const QUEST_SMALLFACOTRY_PRODUCING_SECONDDUCK:int = 10003400;
      
      public static const QUEST_SMALLFACOTRY_REWARD_SCREEN:int = 10003500;
      
      public static const QUEST_COMMERCIAL_INFOSCREEN:int = 10004000;
      
      public static const QUEST_COMMERCIAL_PLACING:int = 10004100;
      
      public static const QUEST_COMMERCIAL_SELLING_FIRSTDUCK:int = 10004200;
      
      public static const QUEST_COMMERCIAL_REWARD_SCREEN:int = 10004300;
      
      public static const QUEST_PUMPOIL_INFOSCREEN:int = 10005000;
      
      public static const QUEST_PUMPOIL_PLACING:int = 10005100;
      
      public static const QUEST_PUMPOIL_PLACING_REWARD_SCREEN:int = 10005200;
      
      public static const LEVEL3_SCREEN_OK:int = 10006000;
      
      public static const LEVEL4_SCREEN_OK:int = 10007000;
      
      public static const QUEST_PLAYGROUND_INFOSCREEN:int = 10008000;
      
      public static const QUEST_PLAYGROUND_PLACING:int = 10008100;
      
      public static const QUEST_PLAYGROUND_REWARD_SCREEN:int = 10008200;
      
      public static const QUEST_LAYER_EMPTY_INFO:int = 10009999;
      
      private static var _instance:StatInfoLayer;
      
      public static const NAME:String = "StatInfoProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         STEN_GAMECLIENTLOADS = 51300;
         if(_loc2_)
         {
            STEN_GAMECLIENTLOADED = 51500;
            if(!(_loc1_ && _loc1_))
            {
               STEN_TUTORIAL_STARTED = 51530;
               if(_loc2_ || _loc1_)
               {
                  STEN_TUTORIAL_FINISHED = 51570;
                  if(!(_loc1_ && _loc1_))
                  {
                     STEN_USER_ENTERED_GAME = 51800;
                     if(!_loc1_)
                     {
                        STEN_USER_FIRST_INGAME_ACTIVITY = 51900;
                        if(_loc2_ || _loc1_)
                        {
                           STEN_USER_DISCONNECTS = 59100;
                           if(_loc2_ || StatInfoLayer)
                           {
                              STEN_USER_RECONNECTS = 59200;
                              if(_loc2_)
                              {
                                 LOADER_STARTS = 1000000;
                                 if(_loc2_ || _loc2_)
                                 {
                                    LOADER_10 = 1000010;
                                    if(_loc2_ || _loc2_)
                                    {
                                       LOADER_20 = 1000020;
                                       if(_loc1_ && _loc1_)
                                       {
                                       }
                                       addr161:
                                       LOADER_100 = 1000100;
                                       if(!_loc1_)
                                       {
                                          WELCOME_SCREEN = 1000200;
                                          if(!(_loc1_ && _loc2_))
                                          {
                                             DAILY_LOGIN = 1000250;
                                             if(_loc1_ && _loc1_)
                                             {
                                             }
                                          }
                                          addr363:
                                          QUEST_SMALLFACOTRY_OPEN_SCREEN = 10003200;
                                          if(!(_loc1_ && _loc2_))
                                          {
                                             addr373:
                                             QUEST_SMALLFACOTRY_PRODUCING_FIRSTDUCK = 10003300;
                                             if(_loc2_ || _loc2_)
                                             {
                                                addr383:
                                                QUEST_SMALLFACOTRY_PRODUCING_SECONDDUCK = 10003400;
                                                if(!(_loc1_ && StatInfoLayer))
                                                {
                                                   addr393:
                                                   QUEST_SMALLFACOTRY_REWARD_SCREEN = 10003500;
                                                   if(!_loc1_)
                                                   {
                                                      QUEST_COMMERCIAL_INFOSCREEN = 10004000;
                                                      if(_loc1_ && StatInfoLayer)
                                                      {
                                                      }
                                                      QUEST_LAYER_EMPTY_INFO = 10009999;
                                                      §§goto(addr503);
                                                   }
                                                   addr498:
                                                   QUEST_PLAYGROUND_REWARD_SCREEN = 10008200;
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   §§goto(addr503);
                                                }
                                             }
                                             QUEST_PUMPOIL_PLACING = 10005100;
                                             if(_loc1_ && StatInfoLayer)
                                             {
                                             }
                                             §§goto(addr503);
                                          }
                                          addr408:
                                          QUEST_COMMERCIAL_PLACING = 10004100;
                                          if(_loc2_ || _loc1_)
                                          {
                                             addr418:
                                             QUEST_COMMERCIAL_SELLING_FIRSTDUCK = 10004200;
                                             if(!(_loc1_ && _loc1_))
                                             {
                                                addr428:
                                                QUEST_COMMERCIAL_REWARD_SCREEN = 10004300;
                                                if(_loc2_)
                                                {
                                                }
                                                §§goto(addr503);
                                             }
                                             QUEST_PLAYGROUND_PLACING = 10008100;
                                             if(_loc1_ && StatInfoLayer)
                                             {
                                             }
                                             §§goto(addr503);
                                          }
                                          §§goto(addr498);
                                       }
                                       addr520:
                                       _instance = new StatInfoLayer();
                                       if(_loc2_ || StatInfoLayer)
                                       {
                                          addr531:
                                          NAME = "StatInfoProxy";
                                       }
                                       §§goto(addr503);
                                    }
                                    addr241:
                                    URBIE_HARVEST_VISIBLE1 = 1000700;
                                    if(_loc2_)
                                    {
                                       REWARDSCRREN_LEVEL1 = 1000750;
                                       if(!_loc1_)
                                       {
                                          LEVEL2_SCREEN_OK = 1000800;
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr393);
                                       }
                                       §§goto(addr418);
                                    }
                                    addr288:
                                    GENERATOR_CLICK_INVENTORY_MENUE = 1001500;
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       GENERATOR_PLACING_ITEM = 1001600;
                                       if(!(_loc1_ && _loc1_))
                                       {
                                          GENERATOR_REWARD_SCREEN = 1001700;
                                          if(_loc1_)
                                          {
                                          }
                                          §§goto(addr393);
                                       }
                                       QUEST_COTTAGE_INFOSCREEN = 10002000;
                                       if(!(_loc1_ && _loc2_))
                                       {
                                          addr323:
                                          QUEST_COTTAGE_PLACING = 10002100;
                                          if(_loc2_)
                                          {
                                             QUEST_COTTAGE_REWARD_SCREEN = 10002200;
                                             if(!_loc1_)
                                             {
                                                QUEST_COTTAGE_HARVEST_REWARD = 10002300;
                                                if(_loc2_ || _loc1_)
                                                {
                                                   addr343:
                                                   QUEST_COTTAGE_HARVEST_INFOSCREEN = 10003000;
                                                   if(_loc1_)
                                                   {
                                                   }
                                                   §§goto(addr373);
                                                }
                                                QUEST_SMALLFACOTRY_INFOSCREEN = 10003050;
                                                if(_loc2_)
                                                {
                                                }
                                                §§goto(addr531);
                                             }
                                             §§goto(addr503);
                                          }
                                       }
                                       §§goto(addr373);
                                    }
                                    §§goto(addr520);
                                 }
                                 addr283:
                                 CAMPING_BOOST_SUCCEEDS = 1001400;
                                 if(!_loc1_)
                                 {
                                    §§goto(addr288);
                                 }
                                 §§goto(addr408);
                              }
                           }
                           QUEST_SMALLFACOTRY_PLACING = 10003100;
                           if(!(_loc1_ && _loc2_))
                           {
                              §§goto(addr363);
                           }
                           §§goto(addr383);
                        }
                        addr221:
                        TUTORIAL_RP_CLICK_SUBMENUE = 1000550;
                        if(_loc2_)
                        {
                           TUTORIAL_RP_CLICK_ITEM = 1000600;
                           if(_loc2_ || _loc1_)
                           {
                           }
                           §§goto(addr363);
                        }
                        §§goto(addr468);
                     }
                     CAMPING_CLICK_MENUE = 1001000;
                     if(_loc2_)
                     {
                        CAMPING_CLICK_SUBMENUE_LEISURE = 1001100;
                        if(!_loc1_)
                        {
                           addr273:
                           CAMPING_CLICK_ITEM = 1001200;
                           if(_loc2_)
                           {
                              CAMPING_PLACING_ITEM = 1001300;
                              if(_loc2_)
                              {
                                 §§goto(addr283);
                              }
                              §§goto(addr373);
                           }
                           §§goto(addr418);
                        }
                        §§goto(addr383);
                     }
                     §§goto(addr323);
                  }
                  TUTORIAL_RP_PLACING_ITEM = 1000650;
                  if(!_loc1_)
                  {
                     §§goto(addr241);
                  }
               }
               addr453:
               QUEST_PUMPOIL_PLACING_REWARD_SCREEN = 10005200;
               if(_loc2_)
               {
                  LEVEL3_SCREEN_OK = 10006000;
                  if(!(_loc1_ && StatInfoLayer))
                  {
                     addr468:
                     LEVEL4_SCREEN_OK = 10007000;
                     if(_loc2_ || _loc1_)
                     {
                        QUEST_PLAYGROUND_INFOSCREEN = 10008000;
                        if(!(_loc1_ && _loc1_))
                        {
                           §§goto(addr418);
                        }
                        §§goto(addr531);
                     }
                     §§goto(addr503);
                  }
                  addr503:
                  if(_loc2_ || _loc2_)
                  {
                  }
                  return;
               }
               §§goto(addr531);
            }
            QUEST_PUMPOIL_INFOSCREEN = 10005000;
            if(!(_loc1_ && StatInfoLayer))
            {
               §§goto(addr373);
            }
            §§goto(addr453);
         }
         LOADER_30 = 1000030;
         if(!_loc1_)
         {
            LOADER_40 = 1000040;
            if(_loc2_)
            {
               LOADER_50 = 1000050;
               if(_loc2_)
               {
                  LOADER_60 = 1000060;
                  if(_loc1_)
                  {
                  }
                  §§goto(addr468);
               }
               LOADER_70 = 1000070;
               if(!(_loc1_ && StatInfoLayer))
               {
                  LOADER_80 = 1000080;
                  if(!(_loc1_ && _loc1_))
                  {
                     LOADER_90 = 1000090;
                     if(_loc2_)
                     {
                        §§goto(addr161);
                     }
                     §§goto(addr428);
                  }
                  §§goto(addr221);
               }
               addr196:
               TUTORIAL_CLICK_URBIE = 1000350;
               if(_loc2_)
               {
                  TUTORIAL_CLICK_ENERGY = 1000400;
                  if(_loc2_)
                  {
                     TUTORIAL_FIRST_REWARD_SCREEN = 1000450;
                     if(!_loc1_)
                     {
                        TUTORIAL_RP_CLICK_MENUE = 1000500;
                        if(_loc2_ || StatInfoLayer)
                        {
                        }
                        §§goto(addr393);
                     }
                     §§goto(addr221);
                  }
                  §§goto(addr418);
               }
               §§goto(addr241);
            }
            §§goto(addr273);
         }
         §§goto(addr531);
      }
      
      public static const TUTORIAL_SKIP_BUT:int = 1000300;
      
      if(!(_loc1_ && StatInfoLayer))
      {
         §§goto(addr196);
      }
      §§goto(addr343);
      
      private var _stopTracking:Boolean = false;
      
      private var _url_OUT:String = "/?action=internalFlashTracking&behTrackingFunnel=";
      
      private var _url:String = "";
      
      private var _islocal:Boolean = false;
      
      private var _doneDictionary:Dictionary;
      
      public function StatInfoLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(_loc1_ || _loc1_)
            {
               this._doneDictionary = new Dictionary();
               if(_loc1_ || _loc1_)
               {
                  §§push(SystemManager.rawStage.loaderInfo.parameters.uid == null);
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(_loc1_ || _loc1_)
                           {
                           }
                           §§goto(addr130);
                        }
                     }
                  }
                  §§goto(addr75);
               }
               addr75:
               if(§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     this._islocal = true;
                     if(_loc2_)
                     {
                     }
                  }
                  addr127:
                  this._stopTracking = true;
               }
               else
               {
                  §§push(this);
                  §§push("/?action=internalFlashTracking&uId=");
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(§§pop() + SystemManager.rawStage.loaderInfo.parameters.uid);
                     if(_loc1_)
                     {
                        §§push(§§pop() + "&stepId=");
                     }
                  }
                  §§pop()._url_OUT = §§pop();
                  if(_loc2_)
                  {
                  }
               }
               addr130:
               return;
               §§push(SystemManager.rawStage.loaderInfo.parameters.sid == null);
            }
         }
         if(SystemManager.rawStage.loaderInfo.parameters.funnelTracking == null)
         {
            if(!_loc2_)
            {
               §§goto(addr127);
            }
         }
         §§goto(addr130);
      }
      
      public static function get instance() : StatInfoLayer
      {
         return _instance;
      }
      
      public function executeMustHaveStep(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.executeCall(param1);
         }
      }
      
      public function executeStep(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(this._stopTracking)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            this.executeCall(param1);
            return;
         }
      }
      
      private function executeCall(param1:int) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:String = null;
         if(_loc4_ || Boolean(_loc3_))
         {
            if(this._doneDictionary.hasOwnProperty(String(param1)))
            {
               if(_loc4_)
               {
                  return;
               }
            }
            else
            {
               this._doneDictionary[param1] = param1;
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            addr179:
            return;
            addr78:
         }
         if(this._islocal)
         {
            if(_loc4_ || Boolean(this))
            {
               §§push(CityramaLogger.logger);
               §§push("local StatInfoLayer::executeStep ");
               if(_loc4_)
               {
                  §§push(§§pop() + this._url_OUT);
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr77:
                  §§pop().debug(§§pop());
               }
               §§goto(addr77);
               §§push(§§pop() + param1);
            }
            §§goto(addr78);
         }
         else
         {
            _loc2_ = new Object();
            if(!_loc5_)
            {
               _loc2_.url = this._url_OUT;
               if(_loc4_)
               {
                  _loc2_.step = param1;
                  if(!_loc5_)
                  {
                     _loc3_ = JSON.stringify(_loc2_);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§push(DebugLayer.instance);
                        §§push("{\"header\":\"");
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§push("StatInfoLayer::executeStep ");
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc4_)
                              {
                                 §§push("\",\"message\":");
                                 if(!(_loc5_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc5_ && Boolean(_loc2_))
                                    {
                                    }
                                    addr165:
                                    §§pop().track(§§pop(),3);
                                    if(_loc5_)
                                    {
                                    }
                                 }
                              }
                              addr163:
                              §§push("}");
                           }
                           §§goto(addr165);
                           §§push(§§pop() + §§pop());
                        }
                        §§push(§§pop() + _loc3_);
                        if(_loc4_)
                        {
                           §§goto(addr163);
                        }
                        §§goto(addr165);
                     }
                  }
                  this._url = this._url_OUT + param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            this.transmit();
         }
         §§goto(addr179);
      }
      
      public function openProductionLayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(this._stopTracking)
            {
               if(_loc1_ || _loc1_)
               {
                  return;
               }
            }
            §§goto(addr69);
         }
         if(this._doneDictionary.hasOwnProperty(String(QUEST_SMALLFACOTRY_PLACING)))
         {
            if(_loc1_ || _loc1_)
            {
               this.executeStep(QUEST_SMALLFACOTRY_OPEN_SCREEN);
            }
         }
         addr69:
      }
      
      public function goodRelatedStats(param1:int) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            if(this._stopTracking)
            {
               if(_loc3_ || _loc2_)
               {
                  return;
               }
            }
         }
         §§push(param1);
         if(_loc3_ || _loc2_)
         {
            var _loc2_:* = §§pop();
            if(_loc3_ || _loc2_)
            {
               addr175:
               §§push(100031);
               if(_loc3_ || _loc2_)
               {
                  if(§§pop() !== _loc2_)
                  {
                     §§push(1);
                  }
               }
            }
            §§push(0);
            if(_loc4_ && _loc2_)
            {
            }
            §§goto(addr175);
         }
         switch(§§pop())
         {
            case 0:
               if(this._doneDictionary.hasOwnProperty(String(QUEST_SMALLFACOTRY_PLACING)))
               {
                  if(_loc3_ || _loc2_)
                  {
                     this.executeStep(QUEST_SMALLFACOTRY_PRODUCING_FIRSTDUCK);
                     if(_loc3_ || _loc2_)
                     {
                        return;
                     }
                     addr69:
                     this.executeStep(QUEST_SMALLFACOTRY_PRODUCING_SECONDDUCK);
                     if(!(_loc3_ || _loc2_))
                     {
                        addr108:
                        this.executeStep(QUEST_COMMERCIAL_SELLING_FIRSTDUCK);
                        if(_loc3_ || _loc2_)
                        {
                           return;
                        }
                     }
                  }
                  return;
               }
               if(this._doneDictionary.hasOwnProperty(String(QUEST_SMALLFACOTRY_PRODUCING_FIRSTDUCK)))
               {
                  if(_loc3_)
                  {
                     §§goto(addr69);
                  }
               }
               if(this._doneDictionary.hasOwnProperty(String(QUEST_COMMERCIAL_PLACING)))
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr108);
                  }
               }
         }
      }
      
      public function inventarRelatedStats(param1:int) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc2_)
         {
            if(this._stopTracking)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§push(param1);
            if(_loc3_)
            {
               var _loc2_:* = §§pop();
               if(!_loc4_)
               {
                  §§push(3001);
                  if(!_loc4_)
                  {
                     §§push(_loc2_);
                     if(!(_loc4_ && _loc3_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(0);
                              if(_loc4_ && Boolean(this))
                              {
                                 addr148:
                              }
                           }
                           else
                           {
                              addr163:
                              §§push(2);
                              if(_loc4_ && Boolean(param1))
                              {
                                 addr188:
                                 if(§§pop() === _loc2_)
                                 {
                                    addr189:
                                    §§push(3);
                                    if(_loc3_ || _loc3_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(4);
                                 }
                              }
                           }
                        }
                        else
                        {
                           §§push(2003);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(_loc2_);
                              if(!(_loc4_ && _loc3_))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr163);
                                 }
                                 else
                                 {
                                    §§push(6013);
                                    if(!_loc4_)
                                    {
                                       addr152:
                                       §§push(_loc2_);
                                       if(_loc4_ && _loc2_)
                                       {
                                       }
                                       §§goto(addr188);
                                    }
                                 }
                              }
                           }
                        }
                        addr202:
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc4_)
                        {
                           §§goto(addr163);
                        }
                        §§goto(addr189);
                     }
                     else
                     {
                        §§push(6011);
                        if(!(_loc4_ && _loc2_))
                        {
                           §§goto(addr188);
                        }
                     }
                  }
                  §§goto(addr202);
               }
               §§push(1);
               if(_loc3_)
               {
                  §§goto(addr148);
               }
               else
               {
                  §§goto(addr152);
               }
            }
            switch(§§pop())
            {
               case 0:
                  if(this._doneDictionary.hasOwnProperty(String(QUEST_SMALLFACOTRY_INFOSCREEN)))
                  {
                     if(!_loc3_)
                     {
                        addr63:
                        this.executeStep(QUEST_COMMERCIAL_PLACING);
                        if(!_loc4_)
                        {
                           addr68:
                        }
                        break;
                     }
                     this.executeStep(QUEST_SMALLFACOTRY_PLACING);
                     if(_loc4_ && Boolean(this))
                     {
                        addr82:
                        break;
                     }
                  }
                  break;
               case 1:
                  if(this._doneDictionary.hasOwnProperty(String(QUEST_COMMERCIAL_INFOSCREEN)))
                  {
                     if(!_loc3_)
                     {
                        addr75:
                        break;
                     }
                     §§goto(addr63);
                  }
                  §§goto(addr68);
               case 2:
                  this.executeStep(QUEST_PUMPOIL_PLACING);
                  if(_loc3_)
                  {
                     §§goto(addr75);
                  }
                  break;
               case 3:
                  this.executeStep(GENERATOR_PLACING_ITEM);
                  if(!_loc4_)
                  {
                     §§goto(addr82);
                  }
            }
            return;
         }
      }
      
      public function buildingRelatedStats(param1:int) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(this._stopTracking)
            {
               if(_loc4_)
               {
               }
            }
            §§push(param1);
            if(!_loc4_)
            {
               var _loc2_:* = §§pop();
               if(_loc3_ || Boolean(this))
               {
                  addr132:
                  §§push(1002);
                  if(!_loc4_)
                  {
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(0);
                              if(_loc4_ && _loc3_)
                              {
                                 addr117:
                                 §§push(_loc2_);
                              }
                           }
                        }
                        else
                        {
                           §§push(4022);
                           if(!_loc4_)
                           {
                              §§goto(addr117);
                           }
                        }
                        addr127:
                     }
                     if(§§pop() !== §§pop())
                     {
                        §§push(2);
                     }
                  }
               }
               §§push(1);
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr127);
               }
               §§goto(addr132);
            }
            switch(§§pop())
            {
               case 0:
                  if(this._doneDictionary.hasOwnProperty(String(QUEST_COTTAGE_INFOSCREEN)))
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        this.executeStep(QUEST_COTTAGE_PLACING);
                        if(_loc4_ && Boolean(param1))
                        {
                           addr70:
                           this.executeStep(QUEST_PLAYGROUND_PLACING);
                           if(!_loc4_)
                           {
                              addr75:
                           }
                           break;
                        }
                     }
                  }
                  break;
               case 1:
                  if(this._doneDictionary.hasOwnProperty(String(QUEST_PLAYGROUND_INFOSCREEN)))
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr70);
                     }
                  }
                  §§goto(addr75);
            }
            return;
         }
      }
      
      private function transmit() : void
      {
         var loader:URLLoader;
         var request:URLRequest;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc1_)
         {
            if(this._stopTracking)
            {
               if(!_loc4_)
               {
                  return;
               }
            }
         }
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§pop().§§slot[1] = new URLLoader();
            if(!_loc4_)
            {
               §§push(§§newactivation());
            }
            try
            {
               addr58:
               loader.load(request);
            }
            catch(error:Error)
            {
               if(_loc3_ || _loc1_)
               {
                  §§push(CityramaLogger.logger);
                  §§push("StatInfoLayer::executeStep ");
                  if(!(_loc4_ && _loc1_))
                  {
                     §§push(§§pop() + _url);
                  }
                  §§pop().debug(§§pop());
               }
            }
            return;
         }
         §§pop().§§slot[2] = new URLRequest(this._url);
         §§goto(addr58);
      }
      
      public function get stopTracking() : Boolean
      {
         return this._stopTracking;
      }
      
      public function set stopTracking(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._stopTracking = param1;
         }
      }
   }
}

