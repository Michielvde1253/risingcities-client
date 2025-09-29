package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.StreetObjectVo;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.view.field.ground.ui.components.StreetObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GroundGeneratStreetsTexturesCommand extends SimpleCommand
   {
      private var _pathwalkProxy:PathWalkProxy;
      
      private var playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      public function GroundGeneratStreetsTexturesCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(_loc5_)
         {
            this.playfieldObjectsProxy = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME));
         }
         var _loc4_:StreetObject = StreetObject(param1.getBody());
         §§push(_loc4_.streetObjectVo);
         if(_loc5_ || Boolean(_loc2_))
         {
            §§push(int(§§pop().matrix3dCoordinates.x));
            if(_loc5_ || Boolean(param1))
            {
               _loc2_ = §§pop();
               if(_loc5_ || Boolean(this))
               {
                  §§push(_loc4_.streetObjectVo);
                  if(!_loc6_)
                  {
                     §§push(int(§§pop().matrix3dCoordinates.y));
                     if(_loc5_ || Boolean(param1))
                     {
                     }
                     addr234:
                     _loc2_ = §§pop();
                     if(_loc5_)
                     {
                        addr237:
                        §§push(_loc4_.streetObjectVo);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           §§push(int(§§pop().matrix3dCoordinates.y + 1));
                           if(!(_loc6_ && Boolean(_loc2_)))
                           {
                              _loc3_ = §§pop();
                              if(_loc5_ || Boolean(_loc3_))
                              {
                              }
                              addr277:
                              §§push(_loc4_.streetObjectVo);
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 addr286:
                                 §§push(int(§§pop().matrix3dCoordinates.x));
                                 if(_loc6_ && Boolean(_loc2_))
                                 {
                                 }
                                 addr317:
                                 _loc3_ = §§pop();
                                 if(_loc5_)
                                 {
                                    this.renewByCoordinates(_loc2_,_loc3_);
                                 }
                                 §§goto(addr324);
                              }
                           }
                           §§goto(addr303);
                        }
                     }
                  }
                  addr126:
                  §§push(int(§§pop().matrix3dCoordinates.y));
                  if(_loc5_ || Boolean(this))
                  {
                     _loc3_ = §§pop();
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        this.renewByCoordinates(_loc2_,_loc3_);
                        if(_loc5_ || Boolean(param1))
                        {
                           addr162:
                           §§push(_loc4_.streetObjectVo);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§push(§§pop().matrix3dCoordinates.x - 1);
                              if(_loc5_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    addr184:
                                    _loc2_ = §§pop();
                                    if(_loc5_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc4_.streetObjectVo);
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          addr201:
                                          §§push(int(§§pop().matrix3dCoordinates.y));
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr303);
                                       }
                                    }
                                    §§goto(addr237);
                                 }
                                 §§goto(addr317);
                              }
                              addr316:
                              §§goto(addr317);
                              §§push(§§pop());
                           }
                        }
                        §§goto(addr286);
                     }
                  }
                  _loc3_ = §§pop();
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     this.renewByCoordinates(_loc2_,_loc3_);
                     if(_loc5_)
                     {
                        §§push(_loc4_.streetObjectVo);
                        if(_loc5_)
                        {
                           §§push(int(§§pop().matrix3dCoordinates.x));
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              §§goto(addr234);
                           }
                           addr303:
                           _loc2_ = §§pop();
                           if(!(_loc6_ && Boolean(this)))
                           {
                              addr311:
                              §§push(_loc4_.streetObjectVo);
                           }
                           addr324:
                           return;
                        }
                     }
                     §§goto(addr286);
                  }
                  §§goto(addr311);
               }
               addr266:
               this.renewByCoordinates(_loc2_,_loc3_);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§goto(addr277);
               }
               §§goto(addr286);
            }
            _loc3_ = §§pop();
            if(_loc5_)
            {
               this.renewByCoordinates(_loc2_,_loc3_);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(_loc4_.streetObjectVo);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(int(§§pop().matrix3dCoordinates.x + 1));
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        _loc2_ = §§pop();
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§push(_loc4_.streetObjectVo);
                           if(_loc6_ && Boolean(this))
                           {
                           }
                           §§goto(addr201);
                        }
                     }
                     §§goto(addr184);
                  }
                  §§goto(addr126);
               }
               §§goto(addr266);
            }
            §§goto(addr162);
         }
         §§goto(addr316);
         §§push(§§pop().matrix3dCoordinates.y - 1);
      }
      
      private function getStreetAt(param1:int, param2:int) : StreetObjectVo
      {
         return this.playfieldObjectsProxy.getGameObjectByCuboid(new Cuboid(param1,param2,0,1,1,1)) as StreetObjectVo;
      }
      
      private function renewByCoordinates(param1:int, param2:int) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:StreetObject = null;
         if(!_loc4_)
         {
            §§push(this.getStreetAt(param1,param2));
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(§§pop() == null);
               if(_loc5_ || Boolean(param1))
               {
                  §§push(!§§pop());
                  if(_loc5_ || Boolean(param1))
                  {
                  }
                  addr58:
                  §§pop();
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(this.getStreetAt(param1,param2));
                  }
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr58);
                  }
               }
               §§goto(addr72);
            }
            addr72:
            if(!§§pop())
            {
            }
            return;
            §§push(§§pop() is StreetObjectVo);
         }
         _loc3_ = this.playfieldObjectsProxy.getStreetObjectByVo(this.getStreetAt(param1,param2)) as StreetObject;
         if(_loc5_ || Boolean(this))
         {
            if(_loc3_ != null)
            {
               if(_loc5_)
               {
                  this.selectTextureByNeighbours(_loc3_);
                  if(_loc5_)
                  {
                  }
                  addr113:
                  sendNotification(ApplicationNotificationConstants.GROUND_REDRAW_GROUNDOBJECT,_loc3_);
               }
            }
            §§goto(addr72);
         }
         this.chooseTexture(_loc3_);
         if(!_loc4_)
         {
            §§goto(addr113);
         }
         §§goto(addr72);
      }
      
      private function selectTextureByNeighbours(param1:StreetObject) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(param1.streetObjectVo);
            if(_loc5_)
            {
               §§push(int(§§pop().matrix3dCoordinates.x));
               if(!_loc4_)
               {
                  _loc2_ = §§pop();
                  if(_loc5_)
                  {
                     §§push(param1.streetObjectVo);
                     if(_loc5_)
                     {
                        §§push(int(§§pop().matrix3dCoordinates.y));
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        addr408:
                        _loc2_ = §§pop();
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           addr416:
                           §§push(param1.streetObjectVo);
                           if(_loc4_ && Boolean(param1))
                           {
                           }
                           addr459:
                           §§push(true);
                           if(_loc5_ || Boolean(param1))
                           {
                              addr467:
                              §§pop().s = §§pop();
                              if(_loc5_)
                              {
                              }
                           }
                           else
                           {
                              addr474:
                              §§pop().s = §§pop();
                           }
                        }
                     }
                     addr429:
                     _loc3_ = §§pop().matrix3dCoordinates.y - 1;
                     if(!_loc4_)
                     {
                        addr434:
                        addr432:
                        addr443:
                        addr452:
                        if(this.playfieldObjectsProxy.getGameObjectByCuboid(new Cuboid(_loc2_,_loc3_,0,1,1,1)) is StreetObjectVo)
                        {
                           if(_loc5_)
                           {
                           }
                        }
                        else
                        {
                           §§push(param1.streetObjectVo);
                        }
                        addr473:
                        §§goto(addr474);
                        §§push(false);
                     }
                     §§push(param1.streetObjectVo);
                     if(_loc5_)
                     {
                        §§goto(addr459);
                     }
                     else
                     {
                        §§goto(addr473);
                     }
                  }
                  addr399:
                  §§push(param1.streetObjectVo);
                  if(_loc5_)
                  {
                     addr403:
                     §§push(int(§§pop().matrix3dCoordinates.x));
                     if(!_loc4_)
                     {
                        §§goto(addr408);
                     }
                     §§goto(addr429);
                  }
                  §§goto(addr459);
                  addr378:
               }
               _loc3_ = §§pop();
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push(param1.streetObjectVo);
                  if(!_loc4_)
                  {
                     §§push(int(§§pop().matrix3dCoordinates.x + 1));
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        _loc2_ = §§pop();
                        if(!_loc4_)
                        {
                           §§push(param1.streetObjectVo);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(int(§§pop().matrix3dCoordinates.y));
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 _loc3_ = §§pop();
                                 if(!_loc4_)
                                 {
                                    §§push(this.playfieldObjectsProxy);
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop().getGameObjectByCuboid(new Cuboid(_loc2_,_loc3_,0,1,1,1)));
                                       if(!_loc4_)
                                       {
                                          §§push(§§pop() is StreetObjectVo);
                                          if(_loc5_ || Boolean(this))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   §§push(param1.streetObjectVo);
                                                   if(_loc5_ || Boolean(_loc2_))
                                                   {
                                                   }
                                                   addr207:
                                                   §§push(int(§§pop().matrix3dCoordinates.y));
                                                   if(_loc4_)
                                                   {
                                                   }
                                                   addr304:
                                                   _loc2_ = §§pop();
                                                   if(_loc5_)
                                                   {
                                                      §§push(param1.streetObjectVo);
                                                      if(_loc5_ || Boolean(_loc3_))
                                                      {
                                                         addr316:
                                                         §§push(int(§§pop().matrix3dCoordinates.y + 1));
                                                         if(!_loc4_)
                                                         {
                                                            addr323:
                                                            _loc3_ = §§pop();
                                                            if(_loc5_ || Boolean(this))
                                                            {
                                                               addr331:
                                                               §§push(this.playfieldObjectsProxy);
                                                               if(_loc5_ || Boolean(_loc2_))
                                                               {
                                                               }
                                                               §§goto(addr434);
                                                            }
                                                            §§goto(addr416);
                                                         }
                                                         §§goto(addr408);
                                                      }
                                                      addr367:
                                                      §§push(true);
                                                      if(!(_loc4_ && Boolean(_loc2_)))
                                                      {
                                                         addr375:
                                                         §§pop().n = §§pop();
                                                         if(_loc4_)
                                                         {
                                                         }
                                                         §§goto(addr416);
                                                      }
                                                      §§goto(addr467);
                                                   }
                                                   §§goto(addr432);
                                                }
                                                addr363:
                                                §§push(param1.streetObjectVo);
                                                if(_loc5_)
                                                {
                                                   §§goto(addr367);
                                                }
                                                §§goto(addr429);
                                             }
                                             else
                                             {
                                                §§push(param1.streetObjectVo);
                                                if(_loc5_)
                                                {
                                                }
                                             }
                                             §§goto(addr416);
                                          }
                                          addr251:
                                          if(§§pop())
                                          {
                                             if(!_loc4_)
                                             {
                                                §§push(param1.streetObjectVo);
                                                if(!(_loc4_ && Boolean(_loc3_)))
                                                {
                                                   §§push(true);
                                                   if(_loc5_)
                                                   {
                                                      §§pop().w = §§pop();
                                                      if(_loc5_ || Boolean(param1))
                                                      {
                                                         addr290:
                                                         §§push(param1.streetObjectVo);
                                                         if(!(_loc4_ && Boolean(param1)))
                                                         {
                                                            §§push(int(§§pop().matrix3dCoordinates.x));
                                                            if(!_loc4_)
                                                            {
                                                               §§goto(addr304);
                                                            }
                                                            §§goto(addr408);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr375);
                                                }
                                                §§goto(addr367);
                                             }
                                             §§goto(addr408);
                                          }
                                          else
                                          {
                                             §§push(param1.streetObjectVo);
                                             if(_loc5_)
                                             {
                                             }
                                          }
                                          §§goto(addr316);
                                       }
                                       §§goto(addr443);
                                    }
                                    addr340:
                                    §§push(§§pop().getGameObjectByCuboid(new Cuboid(_loc2_,_loc3_,0,1,1,1)));
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop() is StreetObjectVo);
                                       if(!(_loc4_ && Boolean(_loc3_)))
                                       {
                                          if(§§pop())
                                          {
                                             if(!_loc4_)
                                             {
                                                §§goto(addr363);
                                             }
                                          }
                                          else
                                          {
                                             §§push(param1.streetObjectVo);
                                             if(_loc5_)
                                             {
                                                §§push(false);
                                                if(_loc5_ || Boolean(param1))
                                                {
                                                   addr391:
                                                   §§pop().n = §§pop();
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      §§goto(addr399);
                                                   }
                                                   §§goto(addr416);
                                                }
                                                §§goto(addr474);
                                             }
                                          }
                                          §§goto(addr434);
                                       }
                                       §§goto(addr452);
                                    }
                                    §§goto(addr434);
                                 }
                              }
                              _loc3_ = §§pop();
                              if(!_loc4_)
                              {
                                 addr215:
                                 §§push(this.playfieldObjectsProxy);
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop().getGameObjectByCuboid(new Cuboid(_loc2_,_loc3_,0,1,1,1)));
                                    if(!(_loc4_ && Boolean(_loc3_)))
                                    {
                                       §§push(§§pop() is StreetObjectVo);
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§goto(addr251);
                                       }
                                    }
                                    §§goto(addr434);
                                 }
                                 §§goto(addr340);
                              }
                              §§goto(addr434);
                           }
                           §§push(true);
                           if(_loc5_ || Boolean(param1))
                           {
                              §§pop().o = §§pop();
                              if(!_loc4_)
                              {
                                 addr168:
                                 §§push(param1.streetObjectVo);
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop().matrix3dCoordinates.x - 1);
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(!_loc4_)
                                       {
                                          _loc2_ = §§pop();
                                          if(_loc4_ && Boolean(this))
                                          {
                                          }
                                          §§goto(addr416);
                                       }
                                       §§goto(addr323);
                                    }
                                    §§goto(addr429);
                                 }
                                 §§goto(addr416);
                              }
                              §§goto(addr399);
                           }
                           §§goto(addr474);
                        }
                        §§goto(addr378);
                     }
                     §§goto(addr429);
                  }
                  §§push(false);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§pop().w = §§pop();
                     if(!_loc4_)
                     {
                        §§goto(addr290);
                     }
                     §§goto(addr331);
                  }
                  §§goto(addr375);
               }
               §§push(param1.streetObjectVo);
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr207);
               }
               §§goto(addr403);
            }
            §§push(false);
            if(!_loc4_)
            {
               §§pop().o = §§pop();
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  §§goto(addr168);
               }
               §§goto(addr215);
            }
            §§goto(addr391);
         }
      }
      
      private function chooseTexture(param1:StreetObject) : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 2921
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
   }
}

