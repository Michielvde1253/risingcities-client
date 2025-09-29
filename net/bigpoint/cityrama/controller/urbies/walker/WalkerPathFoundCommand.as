package net.bigpoint.cityrama.controller.urbies.walker
{
   import flash.geom.Point;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.UrbiesLifeProxy;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.UrbieObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WalkerPathFoundCommand extends SimpleCommand
   {
      public function WalkerPathFoundCommand()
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
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc6_:UrbieObject = null;
         var _loc7_:Point = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc2_:IWalker = param1.getBody() as IWalker;
         var _loc3_:UrbiesLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
         var _loc4_:UrbieLifeVo = _loc3_.dictionary[_loc2_.id];
         var _loc5_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         if(!_loc10_)
         {
            if(!_loc3_.urbieObjectDictionary[_loc2_.id])
            {
               if(_loc10_)
               {
               }
            }
            §§goto(addr68);
         }
         facade.sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc4_);
         addr68:
         _loc6_ = _loc3_.urbieObjectDictionary[_loc2_.id];
         if(_loc6_)
         {
            _loc7_ = new Point(_loc2_.path[0].x,_loc2_.path[0].y);
            _loc7_ = _loc7_.subtract(new Point(_loc2_.path[1].x,_loc2_.path[1].y));
            if(!(_loc10_ && Boolean(this)))
            {
               §§push(0);
               if(_loc11_)
               {
                  §§push(§§pop());
                  if(_loc11_ || Boolean(this))
                  {
                     _loc8_ = §§pop();
                     if(_loc11_)
                     {
                        §§push(0);
                        if(!_loc10_)
                        {
                           §§push(§§pop());
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              _loc9_ = §§pop();
                              addr401:
                              if(!_loc10_)
                              {
                                 §§push(_loc6_.urbieLifeVo);
                                 if(!(_loc10_ && Boolean(_loc2_)))
                                 {
                                    addr263:
                                    §§push(§§pop().config);
                                    if(!(_loc10_ && Boolean(param1)))
                                    {
                                       §§push(§§pop().id);
                                       if(_loc11_ || Boolean(this))
                                       {
                                          addr265:
                                          §§push("_bottom");
                                          if(!(_loc10_ && Boolean(param1)))
                                          {
                                             if(§§pop().split(§§pop()).length >= 2)
                                             {
                                                if(_loc11_ || Boolean(this))
                                                {
                                                   §§push(_loc5_.pathwalkManager);
                                                   if(!_loc10_)
                                                   {
                                                      §§push(§§pop().terrain);
                                                      if(!(_loc10_ && Boolean(param1)))
                                                      {
                                                         §§push(§§pop().tileSize);
                                                         if(!_loc10_)
                                                         {
                                                            §§push(_loc6_.isoBounds.width / 2);
                                                            if(_loc11_)
                                                            {
                                                               §§push(§§pop() - §§pop());
                                                               if(!(_loc10_ && Boolean(this)))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc11_)
                                                                  {
                                                                     _loc8_ = §§pop();
                                                                     addr350:
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§push(_loc5_.pathwalkManager);
                                                                     }
                                                                     §§push(_loc6_);
                                                                     §§push(_loc2_.x);
                                                                     if(_loc11_)
                                                                     {
                                                                        addr382:
                                                                        §§push(_loc8_);
                                                                        if(!(_loc10_ && Boolean(param1)))
                                                                        {
                                                                           §§push(§§pop() + §§pop());
                                                                        }
                                                                        §§pop().moveTo(§§pop(),§§pop(),0);
                                                                        if(_loc11_)
                                                                        {
                                                                           addr386:
                                                                           _loc6_.container.visible = false;
                                                                           if(!_loc10_)
                                                                           {
                                                                              addr392:
                                                                              _loc6_.invalidatePosition();
                                                                              if(_loc11_ || Boolean(_loc2_))
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     §§push(_loc2_.y);
                                                                     if(!(_loc10_ && Boolean(param1)))
                                                                     {
                                                                        §§push(§§pop() + _loc9_);
                                                                     }
                                                                     §§goto(addr382);
                                                                  }
                                                                  addr248:
                                                                  §§push(§§pop());
                                                                  if(_loc11_ || Boolean(this))
                                                                  {
                                                                     _loc9_ = §§pop();
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§goto(addr350);
                                                                     }
                                                                     §§goto(addr386);
                                                                  }
                                                               }
                                                               addr296:
                                                               _loc8_ = §§pop();
                                                               if(!(_loc10_ && Boolean(this)))
                                                               {
                                                                  addr304:
                                                                  §§push(-_loc6_.isoBounds.length);
                                                                  if(!(_loc10_ && Boolean(_loc3_)))
                                                                  {
                                                                     addr315:
                                                                     §§push(§§pop() / 2);
                                                                     if(_loc11_ || Boolean(this))
                                                                     {
                                                                        addr324:
                                                                        §§push(§§pop());
                                                                        if(_loc11_ || Boolean(param1))
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr392);
                                                            }
                                                            addr240:
                                                            §§push(§§pop() - §§pop());
                                                            if(_loc11_ || Boolean(_loc2_))
                                                            {
                                                               §§goto(addr248);
                                                            }
                                                            §§push(§§pop());
                                                            if(_loc11_)
                                                            {
                                                               §§goto(addr296);
                                                            }
                                                            §§goto(addr315);
                                                         }
                                                         addr347:
                                                         _loc9_ = §§pop();
                                                         if(!_loc10_)
                                                         {
                                                            §§goto(addr350);
                                                         }
                                                         §§goto(addr386);
                                                      }
                                                      addr232:
                                                      §§push(§§pop().tileSize);
                                                      if(!_loc10_)
                                                      {
                                                         §§goto(addr240);
                                                         §§push(_loc6_.isoBounds.length / 2);
                                                      }
                                                   }
                                                   §§goto(addr232);
                                                   §§push(§§pop().terrain);
                                                }
                                             }
                                             else
                                             {
                                                §§push(_loc6_.urbieLifeVo);
                                             }
                                          }
                                          if(§§pop().split(§§pop()).length >= 2)
                                          {
                                             if(_loc10_ && Boolean(_loc3_))
                                             {
                                             }
                                             §§goto(addr304);
                                          }
                                          else
                                          {
                                             §§push(0);
                                             if(_loc11_)
                                             {
                                             }
                                          }
                                       }
                                       addr264:
                                       §§goto(addr265);
                                       §§push("_top");
                                    }
                                    §§goto(addr264);
                                    §§push(§§pop().id);
                                 }
                                 §§goto(addr263);
                                 §§push(§§pop().config);
                              }
                              _loc6_.directionStrategy.playDirectionAnimation(_loc7_);
                           }
                           addr282:
                           §§push(2);
                           if(!(_loc10_ && Boolean(this)))
                           {
                              §§push(§§pop() / §§pop());
                              if(!_loc10_)
                              {
                                 §§goto(addr240);
                              }
                           }
                           §§goto(addr315);
                        }
                        addr346:
                        §§goto(addr347);
                        §§push(§§pop());
                     }
                     §§push(-_loc6_.isoBounds.width);
                     if(!_loc10_)
                     {
                        §§goto(addr282);
                     }
                     §§goto(addr324);
                  }
                  _loc9_ = §§pop();
                  if(!_loc10_)
                  {
                     §§goto(addr350);
                  }
                  §§goto(addr386);
               }
               §§push(§§pop());
               if(_loc11_)
               {
                  _loc8_ = §§pop();
                  if(_loc10_)
                  {
                  }
                  §§goto(addr401);
               }
               §§goto(addr347);
            }
            §§goto(addr346);
            §§push(0);
         }
      }
   }
}

