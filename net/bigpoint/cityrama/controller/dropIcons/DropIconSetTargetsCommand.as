package net.bigpoint.cityrama.controller.dropIcons
{
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.view.assistants.RentCollectorSideMenuMediator;
   import net.bigpoint.cityrama.view.dropIcons.DropIconsMediator;
   import net.bigpoint.cityrama.view.hud.HUDMediator;
   import net.bigpoint.cityrama.view.mainMenu.MainMenuMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DropIconSetTargetsCommand extends SimpleCommand
   {
      public function DropIconSetTargetsCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:DropIconVO = param1.getBody() as DropIconVO;
         var _loc3_:DropIconsMediator = facade.retrieveMediator(DropIconsMediator.NAME) as DropIconsMediator;
         var _loc4_:HUDMediator = facade.retrieveMediator(HUDMediator.NAME) as HUDMediator;
         var _loc5_:MainMenuMediator = facade.retrieveMediator(MainMenuMediator.NAME) as MainMenuMediator;
         var _loc6_:RentCollectorSideMenuMediator = facade.retrieveMediator(RentCollectorSideMenuMediator.NAME) as RentCollectorSideMenuMediator;
         if(!_loc8_)
         {
            if(_loc2_.destinationElement)
            {
            }
            §§goto(addr424);
         }
         var _loc7_:* = _loc2_.type;
         if(_loc9_ || Boolean(_loc3_))
         {
            §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
            if(!_loc8_)
            {
               §§push(_loc7_);
               if(_loc9_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc9_)
                     {
                        §§push(0);
                        if(_loc8_ && Boolean(param1))
                        {
                           addr270:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerResConst.RESOURCE_REALCURRENCY);
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§push(_loc7_);
                        if(_loc9_ || Boolean(_loc2_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc8_)
                              {
                                 §§push(1);
                                 if(_loc8_)
                                 {
                                 }
                              }
                              addr390:
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 §§push(_loc7_);
                                 if(_loc8_)
                                 {
                                 }
                                 addr331:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc8_ && Boolean(_loc2_)))
                                    {
                                       §§push(6);
                                       if(!(_loc9_ || Boolean(_loc2_)))
                                       {
                                          §§goto(addr390);
                                       }
                                       else
                                       {
                                          addr347:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_ACADEMICS);
                                    if(_loc8_)
                                    {
                                    }
                                    addr376:
                                    §§push(_loc7_);
                                    if(!_loc8_)
                                    {
                                       addr379:
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc8_ && Boolean(_loc3_)))
                                          {
                                             addr387:
                                             §§push(8);
                                             if(!_loc8_)
                                             {
                                                §§goto(addr390);
                                             }
                                             else
                                             {
                                                addr410:
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr393:
                                          §§push(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
                                          §§push(_loc7_);
                                       }
                                    }
                                    addr394:
                                    if(§§pop() !== §§pop())
                                    {
                                       §§push(10);
                                    }
                                 }
                                 §§push(9);
                                 if(!(_loc8_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr410);
                                 }
                              }
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc8_ && Boolean(this)))
                           {
                              §§push(2);
                              if(!(_loc9_ || Boolean(_loc2_)))
                              {
                                 §§goto(addr347);
                              }
                           }
                           else
                           {
                              addr267:
                              §§push(3);
                              if(_loc9_)
                              {
                                 §§goto(addr270);
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                           if(_loc9_ || Boolean(param1))
                           {
                              §§push(_loc7_);
                              if(_loc8_ && Boolean(param1))
                              {
                              }
                              §§goto(addr394);
                           }
                        }
                     }
                     addr275:
                     §§push(_loc7_);
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc8_)
                           {
                              §§push(4);
                              if(_loc8_)
                              {
                                 §§goto(addr347);
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_RICHMEN);
                           if(_loc9_ || Boolean(this))
                           {
                              addr299:
                              §§push(_loc7_);
                              if(!_loc8_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc9_ || Boolean(_loc2_))
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_WORKERS);
                                    if(!(_loc8_ && Boolean(param1)))
                                    {
                                       §§push(_loc7_);
                                       if(_loc9_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr331);
                                       }
                                       §§goto(addr379);
                                    }
                                 }
                              }
                           }
                           §§goto(addr376);
                        }
                        §§goto(addr331);
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc8_)
                        {
                           §§push(7);
                           if(_loc9_ || Boolean(_loc3_))
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr387);
                        }
                        §§goto(addr410);
                     }
                     else
                     {
                        §§push(ServerImprovementConstants.IMPROVEMENT);
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           §§goto(addr376);
                        }
                        §§goto(addr393);
                     }
                  }
                  §§goto(addr415);
               }
               if(§§pop() === §§pop())
               {
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§goto(addr267);
                  }
                  §§goto(addr415);
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_EXPERIENCE);
                  if(!_loc8_)
                  {
                     §§goto(addr275);
                  }
                  §§goto(addr299);
               }
            }
            §§push(_loc7_);
            if(!_loc8_)
            {
               §§goto(addr275);
            }
            §§goto(addr376);
         }
         §§push(5);
         if(_loc8_)
         {
            §§goto(addr390);
         }
         addr415:
         switch(§§pop())
         {
            case 0:
               _loc2_.destinationElement = _loc4_.vcElementSparkleSprite;
               if(!(_loc9_ || Boolean(this)))
               {
                  addr91:
               }
               §§goto(addr424);
            case 1:
               _loc2_.destinationElement = _loc4_.rcElementSparkleSprite;
               if(!_loc9_)
               {
                  addr151:
               }
               §§goto(addr424);
            case 2:
            case 3:
               _loc2_.destinationElement = _loc4_.resourceElementSparkleSprite;
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  §§goto(addr91);
               }
               else
               {
                  addr138:
               }
               §§goto(addr424);
            case 4:
               _loc2_.destinationElement = _loc4_.xpElementSparkleSprite;
               if(_loc8_ && Boolean(param1))
               {
                  §§goto(addr138);
               }
               §§goto(addr424);
            case 5:
            case 6:
            case 7:
               _loc2_.destinationElement = _loc4_.residentElementSparkleSprite;
               if(_loc9_ || Boolean(this))
               {
                  §§goto(addr424);
               }
               break;
            case 8:
               _loc2_.destinationElement = _loc5_.inventoryElement;
               if(_loc8_ && Boolean(this))
               {
               }
               §§goto(addr424);
            case 9:
               _loc2_.destinationElement = _loc6_.rentCollectorSparkleSprite;
               if(!_loc8_)
               {
                  §§goto(addr138);
               }
               §§goto(addr424);
            default:
               _loc2_.destinationElement = _loc5_.inventoryElement;
               if(!(_loc8_ && Boolean(this)))
               {
                  §§goto(addr151);
               }
               §§goto(addr424);
         }
         addr424:
         _loc3_.dropIcon(_loc2_,param1.getName());
      }
   }
}

