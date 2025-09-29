package net.bigpoint.cityrama.model.player
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PlayerResourceProxy extends Proxy
   {
      public static const NAME:String = "PlayerResourceProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "PlayerResourceProxy";
      }
      
      private var _globalBalanceProxy:GlobalBalanceProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _experience:Number = 0;
      
      private var _maxExperience:Number = 0;
      
      private var _ingameCurrency:Number = 0;
      
      private var _realCurrency:Number = 0;
      
      private var _productionPoints:Number = 0;
      
      private var _educationPoints:Number = 0;
      
      private var _userLevel:int;
      
      private var _workers:Number = 0;
      
      private var _richMen:Number = 0;
      
      private var _academics:Number = 0;
      
      private var _desiredBuyAction:Vector.<BuyProcedureVo>;
      
      public function PlayerResourceProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(param1,param2);
            if(!(_loc4_ && Boolean(this)))
            {
               this._globalBalanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
               if(_loc4_ && Boolean(param2))
               {
               }
               §§goto(addr68);
            }
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         addr68:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._desiredBuyAction = new Vector.<BuyProcedureVo>();
         }
      }
      
      public function get experience() : Number
      {
         return this._experience;
      }
      
      public function set experience(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._experience))
            {
               if(_loc3_)
               {
                  this._experience = param1;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         sendNotification(ApplicationNotificationConstants.XP_CHANGED,param1);
         addr46:
      }
      
      public function get maxExperience() : Number
      {
         return this._maxExperience;
      }
      
      public function get realCurrency() : Number
      {
         return this._realCurrency;
      }
      
      public function set realCurrency(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._realCurrency))
            {
               if(_loc3_)
               {
                  this._realCurrency = param1;
                  if(_loc3_)
                  {
                     sendNotification(ApplicationNotificationConstants.REALCURRENCY_CHANGED,param1);
                  }
               }
            }
         }
      }
      
      public function get ingameCurrency() : Number
      {
         return this._ingameCurrency;
      }
      
      public function set ingameCurrency(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._ingameCurrency))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._ingameCurrency = param1;
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         sendNotification(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED,param1);
         addr62:
      }
      
      override public function onRemove() : void
      {
      }
      
      public function set maxExperience(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(this._maxExperience,param1))
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._maxExperience = param1;
                  if(_loc3_)
                  {
                     sendNotification(ApplicationNotificationConstants.MAXXP_CHANGED,param1);
                  }
               }
            }
         }
      }
      
      public function get desiredBuyAction() : Vector.<BuyProcedureVo>
      {
         return this._desiredBuyAction;
      }
      
      public function set desiredBuyAction(param1:Vector.<BuyProcedureVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._desiredBuyAction = param1;
         }
      }
      
      public function get userLevel() : int
      {
         return this._userLevel;
      }
      
      public function set userLevel(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(!RandomUtilities.isEqual(param1,this._userLevel))
            {
               if(_loc2_ || _loc3_)
               {
                  this._userLevel = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         sendNotification(ApplicationNotificationConstants.USERLEVEL_CHANGED,this._userLevel);
         addr63:
      }
      
      public function get population() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this.worker);
         if(_loc2_)
         {
            §§push(this.richMen);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop() + §§pop());
               if(_loc2_ || _loc1_)
               {
                  §§push(this.academics);
               }
            }
            §§push(§§pop() + §§pop());
         }
         return §§pop();
      }
      
      public function get maxPopulation() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._workers);
         if(!_loc2_)
         {
            §§push(this._richMen);
            if(_loc1_)
            {
               §§push(§§pop() + §§pop());
               if(_loc1_ || _loc1_)
               {
                  §§push(this._academics);
               }
            }
            §§push(§§pop() + §§pop());
         }
         return §§pop();
      }
      
      public function get productionPoints() : Number
      {
         return this._productionPoints;
      }
      
      public function set productionPoints(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._productionPoints))
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         this._productionPoints = param1;
         if(!(_loc3_ && _loc3_))
         {
            sendNotification(ApplicationNotificationConstants.PRODUCTIONPOINTS_CHANGED,this._productionPoints);
         }
         addr63:
      }
      
      public function get worker() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._workers);
         if(!_loc1_)
         {
            §§push(§§pop() * this._globalBalanceProxy.happinessOutputModifier);
         }
         return §§pop();
      }
      
      public function set worker(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._workers))
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr47);
         }
         this._workers = param1;
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.WORKERS_CHANGED,this._workers);
         }
         addr47:
      }
      
      public function set academics(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._academics))
            {
               if(!_loc3_)
               {
                  this._academics = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         sendNotification(ApplicationNotificationConstants.ACADEMICS_CHANGED,this._academics);
         addr46:
      }
      
      public function get richMen() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._richMen);
         if(!_loc1_)
         {
            §§push(§§pop() * this._globalBalanceProxy.happinessOutputModifier);
         }
         return §§pop();
      }
      
      public function get academics() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._academics);
         if(_loc1_ || _loc1_)
         {
            §§push(§§pop() * this._globalBalanceProxy.happinessOutputModifier);
         }
         return §§pop();
      }
      
      public function set richMen(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._richMen))
            {
               if(_loc2_ || Boolean(param1))
               {
                  this._richMen = param1;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               sendNotification(ApplicationNotificationConstants.RICHMEN_CHANGED,this._richMen);
            }
         }
      }
      
      public function get educationPoints() : Number
      {
         return this._educationPoints;
      }
      
      public function set educationPoints(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._educationPoints))
            {
               if(_loc2_)
               {
               }
               addr46:
               sendNotification(ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED,this._educationPoints);
            }
            §§goto(addr52);
         }
         this._educationPoints = param1;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr46);
         }
         addr52:
      }
      
      public function get academicsEnabled() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ConfigResourceDTO = this._configProxy.config.resources[this._configProxy.config.resourceIds[ServerResConst.RESOURCE_ACADEMICS]];
         if(_loc3_)
         {
            if(_loc1_)
            {
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr66);
            }
            addr66:
            return §§pop();
            §§push(false);
         }
         §§push(this.userLevel >= this._configProxy.getLevelById(_loc1_.levelId).level);
         if(!_loc2_)
         {
            return §§pop();
         }
         §§goto(addr66);
      }
      
      public function get richMenEnabled() : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ConfigResourceDTO = this._configProxy.config.resources[this._configProxy.config.resourceIds[ServerResConst.RESOURCE_RICHMEN]];
         if(!_loc3_)
         {
            if(_loc1_)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§push(this.userLevel >= this._configProxy.getLevelById(_loc1_.levelId).level);
                  if(_loc2_ || _loc3_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr70);
            }
         }
         addr70:
         false;
         return §§pop();
      }
      
      public function get moreThanOnePopulationTypeEnabled() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.richMenEnabled);
            if(!(_loc1_ && _loc1_))
            {
               §§push(§§pop());
               if(!(_loc1_ && Boolean(this)))
               {
                  if(!§§pop())
                  {
                     if(!(_loc1_ && _loc1_))
                     {
                        §§pop();
                     }
                  }
               }
               §§goto(addr67);
            }
            addr66:
            addr67:
            return §§pop();
            §§push(§§pop());
         }
         §§push(this.academicsEnabled);
         if(_loc2_)
         {
            §§goto(addr66);
         }
         §§goto(addr67);
      }
      
      public function getResourceAmountByConstant(param1:String) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(ServerResConst.RESOURCE_REALCURRENCY);
            if(_loc4_)
            {
               §§push(_loc2_);
               if(_loc4_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(0);
                        if(!_loc4_)
                        {
                           addr338:
                        }
                     }
                     else
                     {
                        addr224:
                        §§push(2);
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           addr314:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                     if(!_loc3_)
                     {
                        §§push(_loc2_);
                        if(_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                    §§goto(addr314);
                                 }
                              }
                              else
                              {
                                 addr248:
                                 §§push(3);
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(_loc2_);
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          §§goto(addr224);
                                       }
                                       else
                                       {
                                          addr282:
                                          §§push(4);
                                          if(!(_loc4_ || Boolean(this)))
                                          {
                                             addr364:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                       if(_loc3_)
                                       {
                                       }
                                       addr266:
                                       §§push(_loc2_);
                                       if(_loc3_ && _loc3_)
                                       {
                                       }
                                       addr303:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§push(5);
                                             if(!_loc3_)
                                             {
                                                §§goto(addr314);
                                             }
                                             else
                                             {
                                                §§goto(addr364);
                                             }
                                          }
                                          else
                                          {
                                             addr361:
                                             §§push(7);
                                             if(_loc4_)
                                             {
                                                §§goto(addr364);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerResConst.RESOURCE_WORKERS);
                                          if(!_loc3_)
                                          {
                                             §§push(_loc2_);
                                             if(_loc4_ || _loc3_)
                                             {
                                                addr327:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc3_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ServerResConst.RESOURCE_RICHMEN);
                                                   if(!_loc3_)
                                                   {
                                                      addr343:
                                                      §§push(_loc2_);
                                                      if(_loc4_)
                                                      {
                                                      }
                                                   }
                                                }
                                                addr369:
                                                §§push(8);
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                             if(§§pop() === §§pop())
                                             {
                                                if(!(_loc3_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr361);
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerResConst.RESOURCE_ACADEMICS);
                                             }
                                             §§goto(addr369);
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        addr368:
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr369);
                        }
                        else
                        {
                           §§push(9);
                        }
                     }
                     §§goto(addr368);
                     §§push(_loc2_);
                  }
                  §§goto(addr377);
               }
               if(§§pop() === §§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr282);
                  }
                  else
                  {
                     §§goto(addr361);
                  }
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_POPULATION);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(_loc2_);
                     if(!_loc3_)
                     {
                        §§goto(addr303);
                     }
                     §§goto(addr327);
                  }
                  §§goto(addr343);
               }
               §§goto(addr377);
            }
            §§push(_loc2_);
            if(_loc4_ || _loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                     §§goto(addr248);
                  }
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_EXPERIENCE);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr266);
                  }
                  §§goto(addr343);
               }
               §§goto(addr377);
            }
            §§goto(addr327);
         }
         §§push(6);
         if(!_loc3_)
         {
            §§goto(addr338);
         }
         else
         {
            §§goto(addr364);
         }
         return §§pop();
      }
   }
}

