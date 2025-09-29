package net.bigpoint.cityrama.controller.uiInfolayer
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowRessourceInUiInfolayerCommand extends SimpleCommand
   {
      public function ShowRessourceInUiInfolayerCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc7_:* = null;
         var _loc8_:* = null;
         var _loc2_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc3_:Number = Number(param1.getBody().cid);
         var _loc4_:Point = Point(param1.getBody().pt);
         var _loc5_:uint = uint(param1.getBody().lineId);
         var _loc6_:ConfigResourceDTO = ConfigResourceDTO(param1.getBody().cpidto);
         if(!_loc6_)
         {
            _loc6_ = _loc2_.config.resources[_loc3_];
         }
         §§push(_loc6_.type);
         loop0:
         while(true)
         {
            var _loc10_:* = §§pop();
            if(_loc12_)
            {
               §§push(ServerResConst.RESOURCE_EXPERIENCE);
               if(!(_loc11_ && Boolean(param1)))
               {
                  §§push(_loc10_);
                  if(!_loc11_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc12_)
                        {
                           §§push(0);
                           if(_loc12_)
                           {
                           }
                        }
                        else
                        {
                           addr333:
                           §§push(2);
                           if(_loc12_)
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                        if(_loc12_)
                        {
                           §§push(_loc10_);
                           if(_loc12_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc12_)
                                 {
                                    §§push(1);
                                    if(!(_loc12_ || Boolean(_loc3_)))
                                    {
                                       addr365:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_REALCURRENCY);
                                 if(_loc11_)
                                 {
                                 }
                                 addr341:
                                 §§push(_loc10_);
                                 if(!(_loc11_ && Boolean(this)))
                                 {
                                    addr349:
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc11_ && Boolean(_loc3_)))
                                       {
                                          §§push(3);
                                          if(_loc12_ || Boolean(this))
                                          {
                                             §§goto(addr365);
                                          }
                                          else
                                          {
                                             addr373:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                    }
                                 }
                              }
                           }
                        }
                        §§push(_loc10_);
                        if(_loc12_ || Boolean(_loc3_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc12_ || Boolean(_loc2_))
                              {
                                 §§goto(addr333);
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                              if(!_loc11_)
                              {
                                 §§goto(addr341);
                              }
                           }
                        }
                        §§goto(addr349);
                     }
                     addr378:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(LocaUtils.getString("rcl.guiinfolayer.resources","rcl.guiinfolayer.resources.xp.flavor"));
                           if(_loc12_)
                           {
                              §§push(§§pop());
                              if(_loc12_)
                              {
                                 _loc7_ = §§pop();
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.experience.capital"));
                                    if(!_loc11_)
                                    {
                                       §§push(§§pop());
                                       if(_loc11_)
                                       {
                                          addr206:
                                          _loc7_ = §§pop();
                                          if(_loc12_ || Boolean(this))
                                          {
                                          }
                                          break loop0;
                                       }
                                       _loc8_ = §§pop();
                                       if(!_loc11_)
                                       {
                                          break loop0;
                                       }
                                       addr161:
                                       §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.realcurrency.capital"));
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                          addr172:
                                          §§push(§§pop());
                                          if(!(_loc11_ && Boolean(_loc3_)))
                                          {
                                             addr180:
                                             _loc8_ = §§pop();
                                             if(_loc12_)
                                             {
                                                break loop0;
                                             }
                                          }
                                          addr261:
                                          §§push(§§pop());
                                          if(_loc12_)
                                          {
                                             addr264:
                                             _loc8_ = §§pop();
                                             if(_loc11_)
                                             {
                                             }
                                             break loop0;
                                          }
                                          continue;
                                       }
                                       addr214:
                                       §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.productionpoints.capital"));
                                       if(!_loc12_)
                                       {
                                          break;
                                       }
                                       §§push(§§pop());
                                       if(!(_loc12_ || Boolean(_loc3_)))
                                       {
                                          continue;
                                       }
                                    }
                                    addr267:
                                    break loop0;
                                 }
                                 addr142:
                                 break loop0;
                              }
                              addr228:
                              _loc8_ = §§pop();
                              if(_loc12_)
                              {
                                 break loop0;
                              }
                              addr250:
                              §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.educationpoints.capital"));
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 §§goto(addr261);
                              }
                              §§goto(addr264);
                           }
                           addr139:
                           _loc8_ = §§pop();
                           if(!_loc11_)
                           {
                              §§goto(addr142);
                           }
                           else
                           {
                              §§goto(addr267);
                           }
                        case 1:
                           §§push(LocaUtils.getString("rcl.guiinfolayer.resources","rcl.guiinfolayer.resources.vc.flavor"));
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(§§pop());
                              if(_loc12_ || Boolean(this))
                              {
                                 _loc7_ = §§pop();
                                 if(_loc12_ || Boolean(_loc2_))
                                 {
                                    §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.virtualcurrency.capital"));
                                    if(!(_loc12_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                    §§push(§§pop());
                                    if(!_loc11_)
                                    {
                                       §§goto(addr139);
                                    }
                                    else
                                    {
                                       §§goto(addr172);
                                    }
                                 }
                              }
                              §§goto(addr264);
                           }
                           else
                           {
                              §§goto(addr206);
                           }
                        case 2:
                           §§push(LocaUtils.getString("rcl.guiinfolayer.resources","rcl.guiinfolayer.resources.rc.flavor"));
                           if(_loc12_)
                           {
                              §§push(§§pop());
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 _loc7_ = §§pop();
                                 if(_loc12_)
                                 {
                                    §§goto(addr161);
                                 }
                                 §§goto(addr250);
                              }
                           }
                           §§goto(addr180);
                        case 3:
                           §§push(LocaUtils.getString("rcl.guiinfolayer.resources","rcl.guiinfolayer.resources.pp.flavor"));
                           if(_loc12_)
                           {
                              §§push(§§pop());
                              if(!(_loc11_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr206);
                              }
                              else
                              {
                                 addr239:
                                 §§push(§§pop());
                                 if(_loc12_ || Boolean(_loc3_))
                                 {
                                    break;
                                 }
                              }
                              §§goto(addr264);
                           }
                           §§goto(addr228);
                        case 4:
                           §§push(LocaUtils.getString("rcl.guiinfolayer.resources","rcl.guiinfolayer.resources.ep.flavor"));
                           if(!_loc11_)
                           {
                              §§goto(addr239);
                           }
                           §§goto(addr264);
                     }
                     _loc7_ = §§pop();
                     if(_loc12_)
                     {
                        §§goto(addr250);
                     }
                     break;
                  }
                  addr369:
                  if(§§pop() !== §§pop())
                  {
                     §§push(5);
                  }
                  §§goto(addr378);
               }
               §§goto(addr369);
               §§push(_loc10_);
            }
            §§push(4);
            if(!_loc11_)
            {
               §§goto(addr373);
            }
            §§goto(addr378);
         }
         var _loc9_:SimpleTextUiInfolayerContentVo = new SimpleTextUiInfolayerContentVo(_loc5_,_loc4_,_loc7_,_loc8_);
         _loc9_.width = 230;
         if(!(_loc11_ && Boolean(_loc3_)))
         {
            sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc9_,param1.getType());
         }
      }
   }
}

