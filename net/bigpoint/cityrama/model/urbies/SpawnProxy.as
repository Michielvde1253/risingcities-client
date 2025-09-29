package net.bigpoint.cityrama.model.urbies
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.UserLevelProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SpawnProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "SpawnProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "SpawnProxy";
      }
      
      private var _userLevelProxy:UserLevelProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _enabled:Boolean = true;
      
      public function SpawnProxy(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(NAME,param1);
            if(!(_loc2_ && Boolean(this)))
            {
               this._resourceProxy = PlayerResourceProxy(facade.retrieveProxy(PlayerResourceProxy.NAME));
               if(_loc2_)
               {
               }
               §§goto(addr52);
            }
         }
         this._userLevelProxy = facade.retrieveProxy(UserLevelProxy.NAME) as UserLevelProxy;
         addr52:
      }
      
      public function get maxAllowed() : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:int = 0;
         var _loc2_:* = 0;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(!this._enabled)
            {
               if(_loc4_ || Boolean(this))
               {
                  §§push(0);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     return §§pop();
                  }
                  §§goto(addr367);
               }
               else
               {
                  addr324:
                  §§push(2);
                  if(_loc3_)
                  {
                     §§goto(addr369);
                  }
               }
            }
            §§goto(addr327);
         }
         §§push(this._userLevelProxy);
         if(_loc4_)
         {
            if(§§pop())
            {
               if(!_loc3_)
               {
                  §§push(0);
                  if(!_loc3_)
                  {
                     _loc2_ = §§pop();
                     §§goto(addr255);
                  }
                  addr136:
                  §§push(25);
                  if(!_loc3_)
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(!(_loc4_ || Boolean(this)))
                        {
                           addr255:
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(this._userLevelProxy);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(_loc1_);
                                 if(_loc4_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop().getConfigByLevelId(§§pop()));
                                    if(!_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          addr230:
                                          if(!_loc3_)
                                          {
                                             §§push(this._userLevelProxy);
                                          }
                                          §§push(_loc2_);
                                          if(!_loc3_)
                                          {
                                             §§push(10);
                                             if(_loc4_)
                                             {
                                                addr236:
                                                if(§§pop() >= §§pop())
                                                {
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(5);
                                                      if(_loc4_ || Boolean(_loc1_))
                                                      {
                                                         §§goto(addr252);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr327);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr359:
                                                      §§push(1);
                                                      if(_loc4_ || Boolean(_loc2_))
                                                      {
                                                         §§goto(addr367);
                                                      }
                                                   }
                                                }
                                                §§goto(addr369);
                                             }
                                             addr321:
                                             if(§§pop() >= §§pop())
                                             {
                                                if(_loc4_)
                                                {
                                                   §§goto(addr324);
                                                }
                                             }
                                             else
                                             {
                                                §§push(_loc2_);
                                                if(_loc4_ || Boolean(_loc2_))
                                                {
                                                   addr351:
                                                   if(§§pop() >= 2)
                                                   {
                                                      if(_loc4_ || Boolean(_loc1_))
                                                      {
                                                         §§goto(addr359);
                                                      }
                                                   }
                                                }
                                             }
                                             §§goto(addr369);
                                          }
                                          §§goto(addr263);
                                       }
                                    }
                                    §§goto(addr96);
                                 }
                                 addr95:
                                 addr96:
                                 §§push(int(§§pop().level));
                                 if(_loc4_ || _loc3_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr285);
                                 }
                                 addr327:
                                 return §§pop();
                                 §§push(§§pop().getConfigByLevelId(§§pop()));
                              }
                           }
                           §§push(_loc2_);
                           if(!(_loc3_ && _loc3_))
                           {
                              addr263:
                              §§push(8);
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 addr271:
                                 if(§§pop() >= §§pop())
                                 {
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§push(4);
                                       if(_loc4_)
                                       {
                                          return §§pop();
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr324);
                                    }
                                    §§goto(addr327);
                                 }
                                 else
                                 {
                                    addr285:
                                    §§push(_loc2_);
                                    if(_loc4_)
                                    {
                                       §§push(6);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    §§goto(addr351);
                                 }
                              }
                              if(§§pop() >= §§pop())
                              {
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    addr299:
                                    §§push(3);
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr307);
                                    }
                                    else
                                    {
                                       addr318:
                                       §§push(4);
                                       if(!_loc3_)
                                       {
                                          §§goto(addr321);
                                       }
                                       §§goto(addr351);
                                    }
                                 }
                                 §§goto(addr359);
                              }
                              else
                              {
                                 §§push(_loc2_);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr318);
                                 }
                              }
                              §§goto(addr369);
                           }
                           addr307:
                           return §§pop();
                        }
                        §§push(15);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           return §§pop();
                        }
                        §§goto(addr369);
                     }
                     else
                     {
                        §§push(_loc2_);
                        if(_loc4_)
                        {
                           addr166:
                           §§push(20);
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              if(§§pop() >= §§pop())
                              {
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    §§push(12);
                                    if(!_loc3_)
                                    {
                                       return §§pop();
                                    }
                                    §§goto(addr222);
                                 }
                                 else
                                 {
                                    §§goto(addr299);
                                 }
                              }
                              else
                              {
                                 §§push(_loc2_);
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    §§push(15);
                                    if(!(_loc3_ && Boolean(_loc2_)))
                                    {
                                       if(§§pop() >= §§pop())
                                       {
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§push(8);
                                             if(_loc4_)
                                             {
                                                addr222:
                                                return §§pop();
                                             }
                                             §§goto(addr351);
                                          }
                                          else
                                          {
                                             §§goto(addr299);
                                          }
                                          §§goto(addr351);
                                       }
                                       else
                                       {
                                          §§goto(addr230);
                                       }
                                    }
                                    §§goto(addr236);
                                 }
                              }
                              §§goto(addr318);
                           }
                        }
                     }
                     addr367:
                     return §§pop();
                  }
                  §§goto(addr321);
               }
               §§push(_loc2_);
               if(_loc4_)
               {
                  §§push(30);
                  if(!_loc3_)
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(20);
                           if(_loc4_)
                           {
                              return §§pop();
                           }
                           addr252:
                           return §§pop();
                        }
                        §§goto(addr324);
                     }
                     else
                     {
                        §§push(_loc2_);
                        if(_loc4_ || _loc3_)
                        {
                           §§goto(addr136);
                        }
                     }
                     §§goto(addr327);
                  }
                  §§goto(addr271);
               }
               §§goto(addr166);
            }
            addr369:
            return §§pop();
            §§push(0);
         }
         §§goto(addr95);
         §§push(_loc1_);
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._enabled = param1;
            if(!(_loc3_ && param1))
            {
               if(!this._enabled)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr46);
            }
         }
         facade.sendNotification(ApplicationNotificationConstants.REMOVE_ALL_URBIES);
         addr46:
      }
   }
}

