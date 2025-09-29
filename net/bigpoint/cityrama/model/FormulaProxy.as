package net.bigpoint.cityrama.model
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.vo.AcademyFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FormulaProxy extends Proxy
   {
      public static const NAME:String = "FormulaProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && FormulaProxy))
      {
         NAME = "FormulaProxy";
      }
      
      private var _timerProxy:TimerProxy;
      
      private var _configProxy:GameConfigProxy;
      
      public function FormulaProxy(param1:String)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super(param1);
         }
      }
      
      public static function calculateEmergencyRateForPatrol(param1:int) : int
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(100);
         §§push(6);
         §§push(5 * (1 + param1 / 1000));
         if(!(_loc3_ && FormulaProxy))
         {
            §§push(§§pop() + 1);
         }
         §§push(§§pop() / §§pop());
         if(!_loc3_)
         {
            §§push(§§pop() - 1);
         }
         return §§pop() * §§pop();
      }
      
      public function getInstantFinishCostForAcademyPhase(param1:AcademyFieldObjectVo) : Number
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc2_:* = NaN;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc3_:* = 1;
         var _loc4_:* = 1;
         for each(_loc5_ in param1.educationPhase.config.listEntryOutputs)
         {
            §§push(_loc5_.tagConfig);
            if(!(_loc11_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  continue;
               }
               if(!(_loc10_ || Boolean(_loc2_)))
               {
                  continue;
               }
               §§push(_loc5_.tagConfig);
            }
            if(§§pop().tagName == ServerTagConstants.INSTANT_FINISH)
            {
               if(_loc10_)
               {
                  §§push(_loc5_.outputAmount);
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop());
                  }
                  _loc3_ = §§pop();
               }
            }
         }
         if(_loc10_)
         {
            §§push(Number(this.configProxy.config.balanceParameters[ServerBalanceParameterConstants.EDUCATION_EXTENSION_TIME].value));
            if(!(_loc11_ && Boolean(param1)))
            {
               _loc6_ = §§pop();
               if(_loc10_ || Boolean(param1))
               {
                  §§push(param1.buildingDTO.config.educationBasicTime);
                  if(_loc10_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        _loc7_ = §§pop();
                        if(_loc10_ || Boolean(this))
                        {
                           §§push(_loc6_);
                           if(_loc10_ || Boolean(_loc3_))
                           {
                              §§push(§§pop() * param1.educationPhase.educationStep);
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc10_ || Boolean(this))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc11_ && Boolean(param1)))
                                    {
                                       §§push(§§pop());
                                       if(_loc11_)
                                       {
                                       }
                                    }
                                    addr320:
                                    _loc4_ = §§pop();
                                    if(_loc10_ || Boolean(_loc2_))
                                    {
                                       addr328:
                                       §§push(Math.round(Math.abs(_loc3_ * Math.ceil(5 * Math.pow(_loc4_,0.4)))));
                                       if(_loc10_)
                                       {
                                          addr352:
                                          _loc2_ = §§pop();
                                          if(!_loc11_)
                                          {
                                             addr355:
                                             §§push(_loc2_);
                                             if(_loc10_)
                                             {
                                             }
                                             §§goto(addr370);
                                          }
                                          addr369:
                                          addr370:
                                          return §§pop();
                                          §§push(_loc2_);
                                       }
                                       if(§§pop() < 1)
                                       {
                                          if(_loc10_ || Boolean(_loc3_))
                                          {
                                          }
                                       }
                                       §§goto(addr369);
                                    }
                                 }
                                 addr281:
                                 §§push(param1.educationPhase.behaviourInitialTime);
                              }
                              _loc7_ = §§pop();
                              if(!(_loc11_ && Boolean(param1)))
                              {
                                 §§push(§§pop());
                                 if(_loc10_ || Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr320);
                           }
                        }
                        _loc4_ = §§pop();
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           §§push(param1.educationPhase);
                           if(_loc10_)
                           {
                              §§push(§§pop().behaviourInitialTime);
                              if(!_loc11_)
                              {
                                 §§push(0);
                                 if(_loc10_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc10_)
                                    {
                                       §§push(!§§pop());
                                       if(!_loc11_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc10_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                       }
                                       §§pop();
                                       if(!_loc11_)
                                       {
                                          §§push(param1.educationPhase);
                                          if(!(_loc11_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop().behaviourEndTime);
                                             if(_loc10_)
                                             {
                                             }
                                             §§goto(addr281);
                                          }
                                       }
                                       §§goto(addr328);
                                    }
                                    addr268:
                                    if(§§pop())
                                    {
                                       if(_loc10_ || Boolean(param1))
                                       {
                                       }
                                       §§goto(addr355);
                                    }
                                 }
                                 §§goto(addr328);
                              }
                           }
                           addr278:
                           §§push(§§pop().behaviourEndTime);
                           if(_loc10_)
                           {
                              §§goto(addr281);
                           }
                           §§goto(addr328);
                        }
                        addr293:
                        §§push(_loc4_);
                        if(_loc10_)
                        {
                           §§push(1000);
                           if(_loc10_ || Boolean(this))
                           {
                              addr304:
                              §§push(§§pop() / §§pop());
                              if(!(_loc11_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop());
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr320);
                                 }
                              }
                              §§goto(addr355);
                           }
                           §§goto(addr328);
                        }
                        §§goto(addr352);
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc11_)
                     {
                     }
                     addr290:
                     _loc4_ = §§pop();
                     if(!_loc11_)
                     {
                        §§goto(addr293);
                     }
                     §§goto(addr328);
                  }
                  §§push(0);
                  if(_loc10_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc10_ || Boolean(this))
                     {
                        §§push(!§§pop());
                     }
                     §§goto(addr268);
                  }
                  §§goto(addr304);
               }
               §§goto(addr278);
               §§push(param1.educationPhase);
            }
            §§push(§§pop());
            if(_loc10_)
            {
               §§goto(addr290);
            }
            §§goto(addr355);
         }
         return 1;
      }
      
      public function getInstantFinishCostForProductionPhase(param1:ConfigPhaseDTO, param2:PhaseDTO = null) : Number
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:* = NaN;
         var _loc6_:ConfigOutputDTO = null;
         var _loc4_:* = 1;
         var _loc5_:* = 1;
         for each(_loc6_ in param1.listEntryOutputs)
         {
            §§push(_loc6_.tagConfig);
            if(_loc10_ || Boolean(_loc3_))
            {
               if(§§pop())
               {
                  addr68:
                  if(_loc10_ || Boolean(param1))
                  {
                     §§push(_loc6_.tagConfig);
                  }
                  §§push(_loc6_.outputAmount);
                  if(!_loc9_)
                  {
                     §§push(§§pop());
                  }
                  _loc4_ = §§pop();
               }
               continue;
            }
            if(§§pop().tagName != ServerTagConstants.INSTANT_FINISH)
            {
               continue;
            }
            if(_loc9_ && Boolean(param1))
            {
               continue;
            }
            §§goto(addr68);
         }
         if(!_loc9_)
         {
            §§push(Boolean(param2));
            if(!_loc9_)
            {
               if(§§pop())
               {
                  if(_loc9_ && Boolean(param2))
                  {
                  }
               }
               §§goto(addr106);
            }
            §§pop();
            if(_loc10_ || Boolean(param1))
            {
               addr106:
               if(§§pop())
               {
                  if(_loc9_ && Boolean(this))
                  {
                  }
                  addr250:
                  §§push(Math.round(Math.abs(_loc4_ * Math.round(5 * Math.pow(_loc5_,0.4)))));
                  if(_loc10_ || Boolean(_loc3_))
                  {
                     addr232:
                     _loc3_ = §§pop();
                     if(!(_loc9_ && Boolean(param2)))
                     {
                        addr240:
                        §§push(_loc3_);
                        if(_loc10_)
                        {
                           addr243:
                           if(§§pop() < 1)
                           {
                              if(!_loc9_)
                              {
                                 §§goto(addr247);
                              }
                           }
                        }
                     }
                     §§push(_loc3_);
                  }
                  return §§pop();
                  addr170:
               }
               else
               {
                  §§push(param1.durationConfig.duration);
                  if(_loc10_ || Boolean(param2))
                  {
                     §§push(1000);
                     if(!(_loc9_ && Boolean(param2)))
                     {
                        addr189:
                        §§push(§§pop() / §§pop());
                        if(_loc10_ || Boolean(param2))
                        {
                           §§push(§§pop());
                           if(_loc10_)
                           {
                           }
                           §§goto(addr243);
                        }
                        §§goto(addr250);
                     }
                     §§goto(addr243);
                  }
               }
               _loc5_ = §§pop();
               if(!_loc9_)
               {
                  §§goto(addr250);
               }
               addr247:
               return 1;
               §§push(!isNaN(param2.timeLeft));
            }
            §§goto(addr240);
         }
         §§push(this.timerProxy.currentTimeStamp);
         if(_loc10_)
         {
            §§push(param2.expirationTime);
            if(!_loc9_)
            {
               if(§§pop() < §§pop())
               {
                  if(_loc10_ || Boolean(_loc3_))
                  {
                     §§push(param2.expirationTime);
                     if(_loc10_)
                     {
                        §§push(this.timerProxy.currentTimeStamp);
                     }
                  }
                  §§goto(addr247);
               }
               §§goto(addr170);
            }
            §§push(§§pop() - §§pop());
            if(_loc9_ && Boolean(_loc3_))
            {
            }
            §§goto(addr106);
         }
         §§push(1000);
         if(!_loc9_)
         {
            §§push(§§pop() / §§pop());
            if(!(_loc9_ && Boolean(param2)))
            {
               §§push(§§pop());
               if(_loc9_)
               {
               }
               §§goto(addr232);
            }
            _loc5_ = §§pop();
            if(!_loc9_)
            {
               §§goto(addr250);
            }
            §§goto(addr247);
         }
         else
         {
            §§goto(addr189);
         }
      }
      
      public function getInstantFinishCostForMysteryBuilding(param1:Vector.<PhaseDTO>) : Number
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:* = NaN;
         var _loc5_:PhaseDTO = null;
         var _loc6_:ConfigOutputDTO = null;
         var _loc3_:* = 1;
         var _loc4_:* = 1;
         for each(_loc5_ in param1)
         {
            if(_loc5_.config.phaseType != ServerPhaseTypes.MYSTERY_CONSTRUCTION)
            {
               continue;
            }
            for each(_loc6_ in _loc5_.config.listEntryOutputs)
            {
               §§push(_loc6_.tagConfig);
               if(_loc11_)
               {
                  §§push(§§pop() == null);
                  if(!(_loc12_ && Boolean(_loc2_)))
                  {
                     §§push(!§§pop());
                     if(!_loc12_)
                     {
                        if(§§pop())
                        {
                           if(_loc12_ && Boolean(_loc2_))
                           {
                           }
                        }
                        addr93:
                        if(§§pop())
                        {
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              §§push(_loc6_.outputAmount);
                              if(!(_loc12_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                              }
                              _loc3_ = §§pop();
                           }
                           addr119:
                           break;
                        }
                        continue;
                     }
                  }
                  §§pop();
                  if(_loc11_)
                  {
                     §§push(_loc6_.tagConfig);
                  }
                  §§goto(addr119);
               }
               §§goto(addr93);
               §§push(§§pop().tagName == ServerTagConstants.INSTANT_FINISH);
            }
            if(!_loc12_)
            {
               §§push(this.timerProxy.currentTimeStamp);
               if(!(_loc12_ && Boolean(_loc3_)))
               {
                  §§push(_loc5_.expirationTime);
                  if(!_loc12_)
                  {
                     if(§§pop() < §§pop())
                     {
                        if(_loc11_)
                        {
                           §§push(_loc5_.expirationTime);
                           if(_loc11_ || Boolean(this))
                           {
                           }
                           addr175:
                           _loc4_ = §§pop();
                           if(_loc11_)
                           {
                           }
                           addr182:
                           break;
                        }
                     }
                     else
                     {
                        §§push(0);
                     }
                     addr181:
                     _loc4_ = §§pop();
                     §§goto(addr182);
                  }
                  addr155:
                  §§push(§§pop() - §§pop());
                  if(_loc11_)
                  {
                     §§push(§§pop() / 1000);
                     if(_loc11_ || Boolean(_loc3_))
                     {
                        §§push(§§pop());
                        if(_loc12_ && Boolean(this))
                        {
                        }
                        §§goto(addr182);
                     }
                     §§goto(addr175);
                  }
                  §§goto(addr181);
               }
               §§goto(addr155);
               §§push(this.timerProxy.currentTimeStamp);
            }
            §§goto(addr175);
         }
         if(_loc11_ || Boolean(_loc3_))
         {
            §§push(Math.ceil(Math.abs(_loc3_ * Math.ceil(5 * Math.pow(_loc4_,0.4)))));
            if(_loc11_)
            {
               _loc2_ = §§pop();
               if(_loc11_)
               {
                  §§push(_loc2_);
                  if(_loc11_ || Boolean(_loc3_))
                  {
                     if(§§pop() < 1)
                     {
                        if(_loc12_)
                        {
                        }
                     }
                  }
               }
               §§push(_loc2_);
            }
            return §§pop();
         }
         return 1;
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._timerProxy);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._timerProxy);
            }
            return §§pop();
         }
         this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§goto(addr43);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._configProxy);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || _loc1_)
                  {
                     this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
            }
            §§goto(addr62);
         }
         addr62:
         this._configProxy;
         return §§pop();
      }
   }
}

