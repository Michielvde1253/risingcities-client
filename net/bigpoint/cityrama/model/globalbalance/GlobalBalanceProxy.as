package net.bigpoint.cityrama.model.globalbalance
{
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.needsSystem.GlobalModifiersVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class GlobalBalanceProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "GlobalBalanceProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "GlobalBalanceProxy";
      }
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _gameconfigProxy:GameConfigProxy;
      
      public function GlobalBalanceProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      public function get energyPercental() : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.playfieldProxy.energyProduced);
            if(!_loc2_)
            {
               §§push(§§pop() / this.playfieldProxy.energyConsumed);
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     _loc1_ = §§pop();
                     if(_loc3_)
                     {
                        §§push(_loc1_);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr72:
                  _loc1_ = §§pop();
                  if(_loc3_)
                  {
                     addr105:
                     §§push(_loc1_);
                     addr75:
                  }
                  else
                  {
                     addr100:
                     §§push(1);
                     if(!_loc2_)
                     {
                        _loc1_ = §§pop();
                        §§goto(addr105);
                     }
                  }
               }
               §§push(0);
               if(_loc3_)
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr75);
                  }
                  else
                  {
                     §§push(_loc1_);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr91:
                        §§push(1);
                     }
                  }
               }
               if(§§pop() > §§pop())
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr100);
                  }
               }
               §§goto(addr105);
            }
            return §§pop();
         }
         §§push(0);
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§push(§§pop());
            if(_loc3_)
            {
               §§goto(addr72);
            }
            else
            {
               §§goto(addr91);
            }
         }
         §§goto(addr100);
      }
      
      public function get happinessPercental() : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(_loc3_ || _loc2_)
         {
            §§push(this.playfieldProxy.happynessProduced);
            if(_loc3_)
            {
               §§push(§§pop() / this.playfieldProxy.happynessConsumed);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(§§pop());
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr119:
                  _loc1_ = §§pop();
                  §§goto(addr121);
               }
               _loc1_ = §§pop();
               if(!_loc2_)
               {
                  §§push(_loc1_);
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc2_)
                     {
                        if(§§pop() < §§pop())
                        {
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        else
                        {
                           §§push(_loc1_);
                           if(_loc2_ && _loc3_)
                           {
                           }
                        }
                        §§goto(addr121);
                     }
                     §§goto(addr107);
                  }
                  §§goto(addr119);
               }
               addr90:
               §§goto(addr119);
            }
            addr106:
            addr107:
            if(§§pop() > §§pop())
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr116:
                  §§push(1);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr121);
               }
            }
            addr121:
            return _loc1_;
            §§push(1);
         }
         §§push(0);
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§push(§§pop());
            if(!_loc2_)
            {
               _loc1_ = §§pop();
               if(!_loc2_)
               {
                  §§goto(addr90);
               }
            }
            else
            {
               §§goto(addr106);
            }
            §§goto(addr119);
         }
         §§goto(addr116);
      }
      
      public function get energyOutputModifier() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.energyPercental);
            if(!_loc1_)
            {
               §§push(0.25);
               if(_loc2_ || _loc2_)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(!_loc1_)
                     {
                        §§push(0.25);
                        if(_loc2_ || Boolean(this))
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        addr116:
                        §§push(0.5);
                        if(!(_loc2_ || _loc2_))
                        {
                           addr136:
                           §§push(0.5);
                           if(_loc1_)
                           {
                           }
                           addr176:
                           if(§§pop() <= §§pop())
                           {
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§push(0.75);
                                 if(!_loc1_)
                                 {
                                    return §§pop();
                                 }
                              }
                              addr209:
                              §§push(1);
                              if(_loc2_ || _loc1_)
                              {
                                 return §§pop();
                              }
                              §§goto(addr219);
                           }
                           else
                           {
                              addr203:
                              return this.energyPercental;
                           }
                        }
                     }
                     return §§pop();
                  }
                  §§push(this.energyPercental);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(0.25);
                     if(!_loc1_)
                     {
                        §§push(§§pop() > §§pop());
                        if(!(_loc1_ && Boolean(this)))
                        {
                           addr148:
                           §§push(§§pop());
                           if(!_loc1_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§pop();
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§push(this.energyPercental);
                                       if(_loc2_)
                                       {
                                       }
                                       addr173:
                                       §§push(0.75);
                                       if(_loc2_)
                                       {
                                          §§goto(addr176);
                                       }
                                    }
                                    addr218:
                                    addr219:
                                    return §§pop();
                                    §§push(0);
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc2_ || _loc1_)
                              {
                                 addr156:
                                 §§pop();
                                 if(_loc1_ && _loc1_)
                                 {
                                 }
                                 §§goto(addr203);
                              }
                           }
                           §§goto(addr176);
                        }
                        addr113:
                        if(§§pop())
                        {
                           if(!_loc1_)
                           {
                              §§goto(addr116);
                           }
                        }
                        §§push(this.energyPercental);
                        if(!_loc1_)
                        {
                           §§goto(addr136);
                        }
                     }
                  }
                  §§push(0.5);
                  if(_loc2_)
                  {
                     §§push(§§pop() <= §§pop());
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr113);
                     }
                     addr147:
                     §§goto(addr148);
                     §§push(§§pop());
                  }
                  §§push(§§pop() > §§pop());
                  if(!(_loc1_ && _loc2_))
                  {
                     §§goto(addr147);
                  }
                  §§goto(addr156);
               }
               addr206:
               if(§§pop() > §§pop())
               {
                  if(_loc2_)
                  {
                     §§goto(addr209);
                  }
                  §§goto(addr219);
               }
               §§goto(addr218);
            }
            addr205:
            §§goto(addr206);
            §§push(0.75);
         }
         §§push(this.energyPercental);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr173);
         }
         §§goto(addr205);
      }
      
      public function get happinessOutputModifier() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.happinessPercental);
            if(_loc1_)
            {
               §§goto(addr220);
            }
            return §§pop();
         }
         §§push(this.happinessPercental);
         if(_loc1_)
         {
            §§push(0.25);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop() > §§pop());
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§pop();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(this.happinessPercental);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(0.5);
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(§§pop() <= §§pop());
                                    if(_loc1_)
                                    {
                                    }
                                    addr165:
                                    §§pop();
                                    if(_loc1_)
                                    {
                                       addr168:
                                       §§push(this.happinessPercental);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§push(0.75);
                                          if(_loc2_ && Boolean(this))
                                          {
                                          }
                                          §§goto(addr220);
                                       }
                                    }
                                 }
                                 addr148:
                                 §§push(§§pop() > §§pop());
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr165);
                              }
                              addr140:
                              §§push(0.5);
                              if(_loc1_ || _loc1_)
                              {
                                 §§goto(addr148);
                              }
                           }
                           addr217:
                           §§goto(addr219);
                           §§push(this.happinessPercental);
                        }
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(0.5);
                           if(!_loc2_)
                           {
                              return §§pop();
                           }
                           §§goto(addr219);
                        }
                        else
                        {
                           §§goto(addr168);
                        }
                        addr220:
                        §§push(0.25);
                        if(!_loc2_)
                        {
                           if(§§pop() <= §§pop())
                           {
                              if(_loc1_)
                              {
                                 §§push(0.25);
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr228);
                           }
                           addr219:
                           §§push(0.75);
                        }
                        if(§§pop() > §§pop())
                        {
                           if(_loc1_)
                           {
                              §§push(1);
                              if(_loc1_)
                              {
                                 return §§pop();
                              }
                           }
                        }
                        §§goto(addr228);
                     }
                     else
                     {
                        §§push(this.happinessPercental);
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr140);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                        §§goto(addr165);
                     }
                  }
               }
               addr186:
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(0.75);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr228:
                  return 0;
               }
               §§goto(addr217);
               §§goto(addr219);
            }
            §§goto(addr186);
            return §§pop() <= §§pop();
         }
      }
      
      override public function onRemove() : void
      {
      }
      
      private function get playfieldProxy() : PlayfieldProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._playfieldProxy);
            if(_loc2_ || _loc1_)
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._playfieldProxy;
         return §§pop();
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._gameconfigProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr44:
               §§push(this._gameconfigProxy);
            }
            return §§pop();
         }
         this._gameconfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr44);
      }
      
      public function get eventOutPutModifier() : Number
      {
         return 0;
      }
      
      public function get allGlobalModifiers() : GlobalModifiersVo
      {
         return new GlobalModifiersVo(this.energyOutputModifier,this.happinessOutputModifier,this.eventOutPutModifier);
      }
   }
}

