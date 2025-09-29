package net.bigpoint.cityrama.controller.uiInfolayer
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerConfigElementCategory;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.vo.BestsellerVo;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowItemInUiInfolayerCommand extends SimpleCommand
   {
      public function ShowItemInUiInfolayerCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc2_:Number = Number(param1.getBody().cid);
         var _loc3_:Point = Point(param1.getBody().pt);
         var _loc4_:uint = uint(param1.getBody().lineId);
         var _loc5_:String = param1.getBody().type;
         var _loc6_:BuildingDTO = param1.getBody().bDTO;
         var _loc7_:DecorationVo = param1.getBody().dVo;
         var _loc8_:* = _loc5_;
         if(_loc10_ || Boolean(param1))
         {
            §§push(ServerTagConstants.GOOD_NORMAL);
            if(_loc10_)
            {
               if(§§pop() + "Production" === _loc8_)
               {
                  if(_loc10_)
                  {
                     §§push(0);
                     if(!_loc10_)
                     {
                        addr469:
                     }
                  }
                  else
                  {
                     addr485:
                     §§push(9);
                     if(_loc9_)
                     {
                        addr776:
                     }
                  }
               }
               else
               {
                  §§push(ServerConfigElementCategory.GOOD);
                  if(_loc10_)
                  {
                  }
                  addr786:
                  §§push(_loc8_);
                  if(!_loc9_)
                  {
                     addr789:
                     if(§§pop() === §§pop())
                     {
                        if(_loc10_)
                        {
                           addr792:
                           §§push(22);
                           if(_loc10_ || Boolean(param1))
                           {
                           }
                        }
                        else
                        {
                           addr816:
                           §§push(23);
                           if(_loc9_ && Boolean(this))
                           {
                              addr860:
                           }
                        }
                     }
                     else
                     {
                        §§push(UIInfolayerDispatcherEvent.CALLER_TYPE_BOOSTER);
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           addr810:
                           §§push(_loc8_);
                           if(!_loc9_)
                           {
                              addr813:
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc9_)
                                 {
                                    §§goto(addr816);
                                 }
                              }
                              else
                              {
                                 §§push(RewardItemComponentVo.TYPE_ASSIST);
                                 if(_loc10_ || Boolean(_loc3_))
                                 {
                                 }
                                 addr863:
                                 §§push(_loc8_);
                              }
                              addr865:
                              §§push(25);
                              if(!_loc9_)
                              {
                                 addr868:
                              }
                           }
                           addr837:
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 §§push(24);
                                 if(!(_loc9_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr860);
                                 }
                              }
                           }
                           else
                           {
                              §§goto(addr863);
                              §§push(ServerOutputConstants.ASSIST);
                           }
                           §§goto(addr865);
                        }
                        addr834:
                        §§push(_loc8_);
                        if(!_loc9_)
                        {
                           §§goto(addr837);
                        }
                     }
                  }
                  addr864:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr865);
                  }
                  else
                  {
                     §§push(26);
                  }
               }
               §§goto(addr873);
            }
            §§push(_loc8_);
            if(_loc10_ || Boolean(param1))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc10_ || Boolean(this))
                  {
                     §§push(1);
                     if(_loc9_ && Boolean(_loc3_))
                     {
                        addr651:
                     }
                  }
                  else
                  {
                     §§goto(addr485);
                  }
               }
               else
               {
                  §§push(ServerTagConstants.GOOD_NORMAL);
                  if(_loc10_)
                  {
                     §§push(_loc8_);
                     if(_loc10_ || Boolean(_loc2_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc10_ || Boolean(param1))
                           {
                              §§push(2);
                              if(!_loc10_)
                              {
                                 addr594:
                              }
                           }
                           else
                           {
                              addr730:
                              §§push(19);
                              if(_loc10_)
                              {
                                 addr733:
                              }
                              else
                              {
                                 addr757:
                              }
                           }
                        }
                        else
                        {
                           §§push(RewardItemComponentVo.TYPE_SPECIAL_GOOD);
                           if(_loc10_)
                           {
                              §§push(_loc8_);
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc10_)
                                    {
                                       §§push(3);
                                       if(_loc9_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       addr377:
                                       §§push(5);
                                       if(!_loc10_)
                                       {
                                          §§goto(addr860);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(RewardItemComponentVo.TYPE_NORMAL_GOOD);
                                    if(_loc9_ && Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr810);
                                 }
                              }
                           }
                           §§push(_loc8_);
                           if(!_loc9_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc10_)
                                 {
                                    §§push(4);
                                    if(_loc9_)
                                    {
                                       §§goto(addr757);
                                    }
                                 }
                                 else
                                 {
                                    addr701:
                                    §§push(18);
                                    if(!(_loc9_ && Boolean(_loc3_)))
                                    {
                                       addr709:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(RewardItemComponentVo.TYPE_EVENT_GOOD);
                                 if(_loc10_)
                                 {
                                    §§push(_loc8_);
                                    if(!(_loc9_ && Boolean(_loc3_)))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc10_)
                                          {
                                             §§goto(addr377);
                                          }
                                          else
                                          {
                                             addr754:
                                             §§push(20);
                                             if(_loc10_)
                                             {
                                                §§goto(addr757);
                                             }
                                             else
                                             {
                                                §§goto(addr776);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(UIInfolayerDispatcherEvent.CALLER_TYPE_GOOD);
                                          if(_loc10_ || Boolean(param1))
                                          {
                                          }
                                          §§goto(addr863);
                                       }
                                    }
                                    §§goto(addr864);
                                 }
                                 §§goto(addr810);
                              }
                           }
                           §§goto(addr813);
                        }
                     }
                     §§goto(addr810);
                  }
                  §§push(_loc8_);
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc9_)
                        {
                           §§push(6);
                           if(!(_loc10_ || Boolean(this)))
                           {
                              addr618:
                           }
                        }
                     }
                     else
                     {
                        §§push(RewardItemComponentVo.TYPE_RESOURCE);
                        if(!_loc9_)
                        {
                           §§push(_loc8_);
                           if(!_loc9_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc10_ || Boolean(param1))
                                 {
                                    §§push(7);
                                    if(!(_loc10_ || Boolean(param1)))
                                    {
                                       §§goto(addr776);
                                    }
                                 }
                                 else
                                 {
                                    addr538:
                                    §§push(11);
                                    if(_loc9_)
                                    {
                                       §§goto(addr651);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerConfigElementCategory.RESOURCE);
                                 if(_loc10_ || Boolean(_loc3_))
                                 {
                                    §§push(_loc8_);
                                    if(_loc10_ || Boolean(this))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc10_)
                                          {
                                             §§push(8);
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr469);
                                             }
                                             else
                                             {
                                                §§goto(addr733);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr754);
                                          }
                                       }
                                       else
                                       {
                                          §§push(RewardItemComponentVo.TYPE_NORMAL_PERMISSION);
                                          if(!_loc9_)
                                          {
                                             §§push(_loc8_);
                                             if(_loc9_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                    addr559:
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc10_)
                                       {
                                          §§push(12);
                                          if(!_loc10_)
                                          {
                                             §§goto(addr733);
                                          }
                                       }
                                       else
                                       {
                                          addr615:
                                          §§push(14);
                                          if(!_loc9_)
                                          {
                                             §§goto(addr618);
                                          }
                                          else
                                          {
                                             addr675:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(RewardItemComponentVo.TYPE_IMPROVEMENT);
                                       if(_loc10_)
                                       {
                                          §§push(_loc8_);
                                          if(!(_loc9_ && Boolean(_loc2_)))
                                          {
                                             addr578:
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc10_ || Boolean(_loc3_))
                                                {
                                                   §§push(13);
                                                   if(_loc10_ || Boolean(param1))
                                                   {
                                                      §§goto(addr594);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr757);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerConfigElementCategory.PLAYFIELD_ITEM_IMPROVEMENT);
                                                if(_loc10_)
                                                {
                                                   §§push(_loc8_);
                                                   if(_loc9_ && Boolean(param1))
                                                   {
                                                   }
                                                   addr693:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc10_ || Boolean(_loc3_))
                                                      {
                                                         §§goto(addr701);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr792);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(BestsellerVo.GUI_INFOLAYER_BUYRC);
                                                      if(_loc10_)
                                                      {
                                                      }
                                                   }
                                                }
                                                addr767:
                                                §§push(_loc8_);
                                                if(_loc10_)
                                                {
                                                   addr770:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc9_)
                                                      {
                                                         addr773:
                                                         §§push(21);
                                                         if(!_loc9_)
                                                         {
                                                            §§goto(addr776);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr792);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT_BOOSTER);
                                                      if(!(_loc9_ && Boolean(_loc2_)))
                                                      {
                                                         §§goto(addr786);
                                                      }
                                                      §§goto(addr810);
                                                   }
                                                }
                                             }
                                          }
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc9_ && Boolean(param1)))
                                             {
                                                §§goto(addr615);
                                             }
                                             else
                                             {
                                                §§goto(addr816);
                                             }
                                          }
                                          else
                                          {
                                             §§push(BestsellerVo.GUI_INFOLAYER_STARTER);
                                             if(!_loc9_)
                                             {
                                                §§push(_loc8_);
                                                if(!_loc9_)
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc10_)
                                                      {
                                                         §§push(15);
                                                         if(_loc9_ && Boolean(param1))
                                                         {
                                                            §§goto(addr757);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr816);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(BestsellerVo.GUI_INFOLAYER_PROD_STARTER);
                                                      if(_loc9_)
                                                      {
                                                      }
                                                      §§goto(addr834);
                                                   }
                                                }
                                                addr645:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc10_)
                                                   {
                                                      §§push(16);
                                                      if(!_loc9_)
                                                      {
                                                         §§goto(addr651);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr868);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(BestsellerVo.GUI_INFOLAYER_EDU_STARTER);
                                                   if(_loc10_)
                                                   {
                                                      §§push(_loc8_);
                                                      if(_loc10_ || Boolean(param1))
                                                      {
                                                         if(§§pop() === §§pop())
                                                         {
                                                            if(!_loc9_)
                                                            {
                                                               §§push(17);
                                                               if(_loc10_ || Boolean(_loc2_))
                                                               {
                                                                  §§goto(addr675);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr860);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr701);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(BestsellerVo.GUI_INFOLAYER_EMERG_STARTER);
                                                            if(_loc10_ || Boolean(_loc2_))
                                                            {
                                                               §§push(_loc8_);
                                                               if(_loc9_ && Boolean(_loc2_))
                                                               {
                                                               }
                                                               §§goto(addr770);
                                                            }
                                                            §§goto(addr834);
                                                         }
                                                      }
                                                      §§goto(addr693);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       §§push(_loc8_);
                                       if(!_loc9_)
                                       {
                                          §§goto(addr645);
                                       }
                                       §§goto(addr693);
                                    }
                                 }
                                 §§push(_loc8_);
                                 if(!(_loc9_ && Boolean(_loc2_)))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc10_ || Boolean(param1))
                                       {
                                          §§goto(addr730);
                                       }
                                       else
                                       {
                                          §§goto(addr773);
                                       }
                                    }
                                    else
                                    {
                                       §§push(BestsellerVo.GUI_INFOLAYER_CFA);
                                       if(_loc10_ || Boolean(_loc2_))
                                       {
                                       }
                                       §§goto(addr834);
                                    }
                                 }
                                 §§goto(addr810);
                              }
                           }
                        }
                        §§push(_loc8_);
                        if(!_loc9_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc10_ || Boolean(_loc3_))
                              {
                                 §§goto(addr754);
                              }
                              else
                              {
                                 §§goto(addr792);
                              }
                           }
                           else
                           {
                              §§push(BestsellerVo.GUI_INFOLAYER_SOON);
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 §§goto(addr767);
                              }
                              §§goto(addr810);
                           }
                        }
                        §§goto(addr786);
                     }
                     §§goto(addr813);
                  }
                  §§goto(addr789);
               }
               §§goto(addr873);
            }
            if(§§pop() === §§pop())
            {
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§goto(addr485);
               }
            }
            else
            {
               §§push(RewardItemComponentVo.TYPE_SPECIAL_PERMISSION);
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§push(_loc8_);
                  if(_loc10_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc9_ && Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        §§push(ServerConfigElementCategory.PLAYFIELD_ITEM_PERMISSION);
                        if(!_loc9_)
                        {
                           §§push(_loc8_);
                           if(!(_loc9_ && Boolean(param1)))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc9_ && Boolean(param1)))
                                 {
                                    §§goto(addr538);
                                 }
                                 else
                                 {
                                    §§goto(addr754);
                                 }
                              }
                              else
                              {
                                 §§push(UIInfolayerDispatcherEvent.CALLER_TYPE_PFI);
                                 if(_loc10_ || Boolean(param1))
                                 {
                                    §§push(_loc8_);
                                    if(_loc10_ || Boolean(param1))
                                    {
                                       §§goto(addr559);
                                    }
                                    §§goto(addr693);
                                 }
                              }
                           }
                           §§goto(addr786);
                        }
                        §§goto(addr834);
                     }
                     §§goto(addr813);
                  }
                  §§goto(addr578);
               }
               §§goto(addr810);
            }
            §§goto(addr873);
         }
         §§push(10);
         if(_loc9_ && Boolean(this))
         {
            §§goto(addr709);
         }
         addr873:
         switch(§§pop())
         {
            case 0:
               sendNotification(ApplicationNotificationConstants.SHOW_GOOD_IN_UI_INFOLAYER,{
                  "showLocked":true,
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(!(_loc9_ && Boolean(this)))
               {
                  break;
               }
               addr218:
               break;
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
               sendNotification(ApplicationNotificationConstants.SHOW_GOOD_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(_loc10_ || Boolean(_loc3_))
               {
                  break;
               }
               addr182:
               break;
            case 7:
            case 8:
               sendNotification(ApplicationNotificationConstants.SHOW_RESSOURCE_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(!(_loc9_ && Boolean(param1)))
               {
                  break;
               }
               addr199:
               break;
            case 9:
            case 10:
            case 11:
               sendNotification(ApplicationNotificationConstants.SHOW_PLAYFIELDITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_,
                  "isReward":true,
                  "bDTO":_loc6_,
                  "dVo":_loc7_
               },param1.getType());
               if(!_loc9_)
               {
                  break;
               }
               §§goto(addr182);
               break;
            case 12:
               sendNotification(ApplicationNotificationConstants.SHOW_PLAYFIELDITEM_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_,
                  "isReward":false
               },param1.getType());
               if(_loc9_ && Boolean(_loc3_))
               {
               }
               break;
            case 13:
            case 14:
               sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(_loc10_)
               {
                  §§goto(addr182);
               }
               break;
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
            case 21:
               sendNotification(ApplicationNotificationConstants.SHOW_TREASAURY_ITEM_IN_UI_INFOLAYER,{
                  "type":_loc5_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(!_loc9_)
               {
                  §§goto(addr199);
               }
               break;
            case 22:
            case 23:
               sendNotification(ApplicationNotificationConstants.SHOW_BOOSTER_PACK_IN_UI_INFOLAYER,{
                  "type":_loc5_,
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(_loc10_)
               {
                  §§goto(addr218);
               }
               break;
            case 24:
            case 25:
               sendNotification(ApplicationNotificationConstants.SHOW_ASSISTANT_IN_UI_INFOLAYER,{
                  "cid":_loc2_,
                  "lineId":_loc4_,
                  "pt":_loc3_
               },param1.getType());
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  break;
               }
         }
      }
   }
}

