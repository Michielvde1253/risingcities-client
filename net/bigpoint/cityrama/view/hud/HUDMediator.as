package net.bigpoint.cityrama.view.hud
{
   import flash.display.Sprite;
   import flash.display.StageDisplayState;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.LayoutProxy;
   import net.bigpoint.cityrama.model.menu.HUDProxy;
   import net.bigpoint.cityrama.model.menu.vo.HUDVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.hud.ui.components.HUDBar;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HUDMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "HUDMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "HUDMediator";
      }
      
      private var component:HUDBar;
      
      private var _hudProxy:HUDProxy;
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _hudData:HUDVo;
      
      private var _oldEnergyMod:Number = -1;
      
      private var _oldMoodMod:Number = -1;
      
      private var _layoutProxy:LayoutProxy;
      
      private var dead:Boolean;
      
      public function HUDMediator(param1:String, param2:HUDBar)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super(param1);
            if(_loc3_)
            {
               this.component = param2;
               if(_loc3_ || Boolean(param2))
               {
               }
               §§goto(addr99);
            }
            this._hudProxy = facade.retrieveProxy(HUDProxy.NAME) as HUDProxy;
            if(!(_loc4_ && Boolean(param1)))
            {
               this._flashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
               if(_loc3_)
               {
                  this._layoutProxy = super.facade.retrieveProxy(LayoutProxy.NAME) as LayoutProxy;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr97);
         }
         this._hudData = this._hudProxy.hudVo;
         if(!_loc4_)
         {
            addr97:
            this.setHUDData();
            §§goto(addr99);
         }
         addr99:
      }
      
      private function setHUDData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.component.data = this._hudData;
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(_loc1_ || _loc2_)
            {
               §§push(this.component);
               if(!_loc2_)
               {
                  §§push("addCC");
                  if(!_loc2_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleAddCC);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(this.component);
                        if(!_loc2_)
                        {
                           addr191:
                           §§push("addDD");
                           if(!_loc2_)
                           {
                              §§pop().addEventListener(§§pop(),this.handleAddDD);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(this.component);
                                 if(_loc2_)
                                 {
                                 }
                              }
                              addr188:
                              §§push(this.component);
                              §§push("openLevelPreview");
                           }
                           §§pop().addEventListener(§§pop(),this.handleOpenLevelPreview);
                           §§goto(addr194);
                        }
                        §§push("addPP");
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop().addEventListener(§§pop(),this.handleAddPP);
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        addr110:
                        §§pop().addEventListener(§§pop(),this.handleLogout);
                        if(!_loc2_)
                        {
                           §§push(this.component);
                           if(_loc1_)
                           {
                           }
                           addr163:
                           §§push("forum");
                           if(!(_loc2_ && _loc1_))
                           {
                              §§goto(addr178);
                           }
                           §§goto(addr191);
                        }
                        §§goto(addr188);
                     }
                     addr132:
                     §§push(this.component);
                     if(_loc1_ || _loc1_)
                     {
                        §§push("news");
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        §§goto(addr191);
                     }
                     §§goto(addr188);
                  }
                  addr149:
                  §§pop().addEventListener(§§pop(),this.handleNews);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr191);
               }
               §§push("support");
               if(!_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.handleSupport);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§goto(addr132);
                  }
                  §§goto(addr191);
               }
               §§goto(addr149);
            }
            §§push(this.component);
            if(!_loc2_)
            {
               §§push("logout");
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr110);
               }
               addr178:
               §§pop().addEventListener(§§pop(),this.handleForum);
               if(_loc2_ && _loc2_)
               {
               }
               addr194:
               return;
            }
            §§goto(addr188);
         }
         §§push(this.component);
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr163);
         }
         §§goto(addr188);
      }
      
      private function handleNews(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(this)))
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYER_REQUEST_NEWSSCREEN);
            }
         }
      }
      
      private function handleForum(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr24);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_EXTERNAL_FORUM);
         addr24:
      }
      
      private function handleAddPP(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            param1.stopPropagation();
            if(!_loc2_)
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_PRODUCTIONPOINTS);
            }
         }
      }
      
      private function handleLogout(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr29);
         }
         sendNotification(MiniLayerConstants.OPEN_MINI_LOGOUT);
         addr29:
      }
      
      private function handleSupport(param1:Event) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && Boolean(param1)))
         {
            param1.stopPropagation();
         }
         §§push(this._flashVarsProxy.supportURL);
         if(_loc5_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:URLRequest = new URLRequest(_loc2_);
         try
         {
            navigateToURL(_loc3_,"_blank");
         }
         catch(e:Error)
         {
         }
      }
      
      private function handleAddCC(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(param1)))
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_VIRTUALCURRENCY);
            }
         }
      }
      
      private function handleAddDD(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         addr26:
      }
      
      private function handleOpenLevelPreview(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(this)))
            {
               sendNotification(MiniLayerConstants.OPEN_MINI_LEVEL);
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               addr102:
               §§push("addCC");
               if(_loc1_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleAddCC);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(this.component);
                     if(_loc1_)
                     {
                        §§push("addDD");
                        if(_loc1_)
                        {
                           §§pop().removeEventListener(§§pop(),this.handleAddDD);
                           if(_loc1_ || _loc1_)
                           {
                              §§push(this.component);
                              if(_loc1_)
                              {
                                 §§push("logout");
                                 if(_loc1_ || _loc2_)
                                 {
                                 }
                              }
                           }
                           addr78:
                           §§push(this.component);
                           if(!_loc2_)
                           {
                              §§push("addPP");
                              if(!_loc2_)
                              {
                                 §§pop().removeEventListener(§§pop(),this.handleAddPP);
                                 if(_loc1_)
                                 {
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        §§pop().removeEventListener(§§pop(),this.handleLogout);
                        if(_loc1_ || Boolean(this))
                        {
                           §§goto(addr78);
                        }
                     }
                     addr114:
                     §§pop().levelBar.removeEventListener("openLevelPreview",this.handleOpenLevelPreview);
                  }
                  addr112:
                  §§goto(addr114);
                  §§push(this.component);
               }
               §§pop().removeEventListener(§§pop(),this.handleSupport);
               if(_loc1_ || _loc2_)
               {
                  §§goto(addr112);
               }
            }
            §§goto(addr102);
            §§push("support");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.SHOW_GUI,ApplicationNotificationConstants.HUD_SWITCH_RESCOURCE,ApplicationNotificationConstants.LAYOUT_DISPLAYSTATE_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.INGAMECURRENCY_CHANGED,ApplicationNotificationConstants.MAXXP_CHANGED,ApplicationNotificationConstants.XP_CHANGED,ApplicationNotificationConstants.USERLEVEL_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.HAPPYNESS_PRODUCED_CHANGED,ApplicationNotificationConstants.ENERGY_CONSUMED_CHANGED,ApplicationNotificationConstants.ENERGY_PRODUCED_CHANGED,ApplicationNotificationConstants.HAPPYNESS_CONSUMED_CHANGED,ApplicationNotificationConstants.PRODUCTIONPOINTS_CHANGED,ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED,ApplicationNotificationConstants.RICHMEN_CHANGED,ApplicationNotificationConstants.WORKERS_CHANGED,ApplicationNotificationConstants.ACADEMICS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§push(0);
                        if(!(_loc3_ || _loc3_))
                        {
                           addr415:
                        }
                     }
                     else
                     {
                        addr431:
                        §§push(11);
                        if(!(_loc3_ || _loc3_))
                        {
                           addr511:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr339:
                     §§push(_loc2_);
                     if(_loc3_ || Boolean(param1))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§push(7);
                              if(_loc4_ && Boolean(this))
                              {
                                 addr487:
                              }
                           }
                           else
                           {
                              addr374:
                              §§push(8);
                              if(_loc4_)
                              {
                                 §§goto(addr415);
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.RICHMEN_CHANGED);
                           if(!_loc4_)
                           {
                              addr368:
                              §§push(_loc2_);
                              if(!_loc4_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§goto(addr374);
                                    }
                                    else
                                    {
                                       addr592:
                                       §§push(17);
                                       if(_loc3_)
                                       {
                                          addr595:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.ACADEMICS_CHANGED);
                                    if(!_loc4_)
                                    {
                                       §§push(_loc2_);
                                       if(!_loc4_)
                                       {
                                          addr385:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc3_ || Boolean(_loc2_))
                                             {
                                                §§push(9);
                                                if(_loc4_)
                                                {
                                                   §§goto(addr415);
                                                }
                                             }
                                             else
                                             {
                                                addr527:
                                                §§push(15);
                                                if(!(_loc3_ || Boolean(param1)))
                                                {
                                                   §§goto(addr595);
                                                }
                                                else
                                                {
                                                   addr535:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.HAPPYNESS_PRODUCED_CHANGED);
                                             if(_loc3_)
                                             {
                                                addr401:
                                                §§push(_loc2_);
                                                if(!_loc4_)
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc4_ && Boolean(param1))
                                                      {
                                                         §§goto(addr431);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.HAPPYNESS_CONSUMED_CHANGED);
                                                      if(_loc4_ && Boolean(this))
                                                      {
                                                      }
                                                      addr444:
                                                      §§push(_loc2_);
                                                      if(_loc3_ || Boolean(param1))
                                                      {
                                                      }
                                                   }
                                                }
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!(_loc4_ && Boolean(param1)))
                                                   {
                                                      addr460:
                                                      §§push(12);
                                                      if(!(_loc3_ || Boolean(param1)))
                                                      {
                                                         addr608:
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr527);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ApplicationNotificationConstants.ENERGY_PRODUCED_CHANGED);
                                                   if(_loc3_)
                                                   {
                                                      addr473:
                                                      §§push(_loc2_);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                      }
                                                      addr500:
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc3_)
                                                         {
                                                            §§push(14);
                                                            if(_loc3_ || Boolean(_loc2_))
                                                            {
                                                               §§goto(addr511);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr535);
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ApplicationNotificationConstants.APPLICATION_MODE_MOVE_DEINITIALIZE);
                                                         if(_loc3_)
                                                         {
                                                            addr516:
                                                            §§push(_loc2_);
                                                            if(_loc4_ && Boolean(this))
                                                            {
                                                            }
                                                            addr582:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!_loc4_)
                                                               {
                                                                  §§goto(addr592);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr598:
                                                               §§push(ApplicationNotificationConstants.HUD_SWITCH_RESCOURCE);
                                                               §§push(_loc2_);
                                                            }
                                                         }
                                                         addr540:
                                                         §§push(_loc2_);
                                                         if(!(_loc4_ && _loc3_))
                                                         {
                                                            addr548:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!(_loc4_ && Boolean(_loc2_)))
                                                               {
                                                                  addr556:
                                                                  §§push(16);
                                                                  if(_loc4_ && Boolean(param1))
                                                                  {
                                                                     §§goto(addr595);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr592);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(ApplicationNotificationConstants.SHOW_GUI);
                                                               if(_loc4_ && _loc3_)
                                                               {
                                                               }
                                                               §§goto(addr598);
                                                            }
                                                         }
                                                         §§goto(addr582);
                                                      }
                                                      addr600:
                                                      §§push(18);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§goto(addr608);
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       addr524:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc3_)
                                          {
                                             §§goto(addr527);
                                          }
                                       }
                                       else
                                       {
                                          §§push(ApplicationNotificationConstants.LAYOUT_DISPLAYSTATE_CHANGED);
                                          if(_loc3_)
                                          {
                                             §§goto(addr540);
                                          }
                                       }
                                       §§goto(addr600);
                                    }
                                    addr425:
                                    §§push(_loc2_);
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr582);
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                    addr484:
                                    §§push(13);
                                    if(!_loc4_)
                                    {
                                       §§goto(addr487);
                                    }
                                    else
                                    {
                                       §§goto(addr608);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr527);
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationNotificationConstants.APPLICATION_MODE_MOVE_INITIALIZE);
                                 if(_loc3_ || Boolean(param1))
                                 {
                                    §§push(_loc2_);
                                    if(!_loc4_)
                                    {
                                       §§goto(addr500);
                                    }
                                    §§goto(addr524);
                                 }
                                 §§goto(addr598);
                              }
                           }
                           §§push(_loc2_);
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              §§goto(addr582);
                           }
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        §§goto(addr500);
                     }
                     else
                     {
                        §§push(19);
                     }
                  }
                  §§goto(addr613);
               }
               §§goto(addr428);
            }
            §§push(_loc2_);
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§push(1);
                     if(_loc4_)
                     {
                        §§goto(addr415);
                     }
                  }
                  else
                  {
                     §§goto(addr592);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.MAXXP_CHANGED);
                  if(_loc3_)
                  {
                     §§push(_loc2_);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(2);
                              if(_loc4_)
                              {
                                 addr305:
                              }
                           }
                           else
                           {
                              §§goto(addr556);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.XP_CHANGED);
                           if(_loc3_)
                           {
                              §§push(_loc2_);
                              if(_loc3_ || Boolean(param1))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(3);
                                       if(_loc4_)
                                       {
                                          §§goto(addr511);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr484);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.USERLEVEL_CHANGED);
                                    if(_loc3_)
                                    {
                                       §§push(_loc2_);
                                       if(!(_loc4_ && Boolean(param1)))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§push(4);
                                                if(_loc4_)
                                                {
                                                   §§goto(addr535);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr556);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.PRODUCTIONPOINTS_CHANGED);
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr368);
                                          }
                                       }
                                       §§goto(addr548);
                                    }
                                    §§push(_loc2_);
                                    if(_loc4_)
                                    {
                                    }
                                    addr428:
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          §§goto(addr431);
                                       }
                                       else
                                       {
                                          §§goto(addr460);
                                       }
                                    }
                                    else
                                    {
                                       §§push(ApplicationNotificationConstants.ENERGY_CONSUMED_CHANGED);
                                       if(_loc3_)
                                       {
                                          §§goto(addr444);
                                       }
                                       §§goto(addr473);
                                    }
                                    §§goto(addr613);
                                 }
                              }
                              §§goto(addr385);
                           }
                           addr315:
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(6);
                                    if(_loc4_)
                                    {
                                       §§goto(addr511);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr556);
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationNotificationConstants.WORKERS_CHANGED);
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§goto(addr339);
                                 }
                                 §§goto(addr401);
                              }
                           }
                           §§goto(addr385);
                        }
                     }
                     §§goto(addr401);
                  }
                  §§goto(addr425);
               }
               §§goto(addr613);
            }
            if(§§pop() === §§pop())
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§push(5);
                  if(_loc3_)
                  {
                     §§goto(addr305);
                  }
                  else
                  {
                     §§goto(addr415);
                  }
               }
               else
               {
                  §§goto(addr484);
               }
            }
            else
            {
               §§push(ApplicationNotificationConstants.EDUCATIONPOINTS_CHANGED);
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr315);
               }
               §§goto(addr516);
            }
            §§goto(addr613);
         }
         §§push(10);
         if(!_loc4_)
         {
            §§goto(addr415);
         }
         else
         {
            §§goto(addr487);
         }
      }
      
      private function checkChanges() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._oldEnergyMod);
            if(!_loc1_)
            {
               §§push(-1);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop() == §§pop());
                  if(_loc2_)
                  {
                     addr60:
                     §§push(!§§pop());
                     if(!(_loc1_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(!(_loc1_ && _loc1_))
                           {
                              §§pop();
                              addr195:
                              if(!_loc1_)
                              {
                                 addr147:
                                 §§push(this._oldMoodMod);
                                 if(_loc2_)
                                 {
                                    §§push(-1);
                                 }
                                 §§push(this._hudData);
                                 if(_loc2_ || _loc1_)
                                 {
                                    addr156:
                                    §§push(§§pop().happinessModifier);
                                    if(!_loc1_)
                                    {
                                       if(§§pop() > §§pop())
                                       {
                                          if(_loc2_ || Boolean(this))
                                          {
                                             addr167:
                                             §§push(this._soundProxy);
                                             if(_loc2_)
                                             {
                                                addr178:
                                                §§pop().playMoodDown();
                                                if(_loc1_ && _loc2_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                addr197:
                                                §§pop().playMoodUp();
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr189:
                                          §§push(this._oldMoodMod);
                                          §§push(this._hudData);
                                       }
                                       §§goto(addr198);
                                    }
                                    §§goto(addr192);
                                 }
                                 addr192:
                                 if(§§pop() < §§pop())
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 addr198:
                                 return;
                                 §§push(§§pop().happinessModifier);
                              }
                              §§goto(addr197);
                              §§push(this._soundProxy);
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§push(this._oldEnergyMod);
                           if(!_loc1_)
                           {
                              §§push(this._hudData);
                              if(!_loc1_)
                              {
                                 §§push(§§pop().energyModifier);
                                 if(!_loc1_)
                                 {
                                    if(§§pop() > §§pop())
                                    {
                                       if(!_loc1_)
                                       {
                                          §§push(this._soundProxy);
                                          if(!(_loc1_ && _loc1_))
                                          {
                                             §§pop().playEnergyDown();
                                             if(_loc2_ || Boolean(this))
                                             {
                                             }
                                             §§goto(addr167);
                                          }
                                          else
                                          {
                                             addr135:
                                             §§pop().playEnergyUp();
                                             if(_loc2_ || _loc2_)
                                             {
                                             }
                                          }
                                          §§goto(addr195);
                                       }
                                    }
                                    else
                                    {
                                       §§push(this._oldEnergyMod);
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr192);
                              }
                              addr115:
                              §§push(§§pop().energyModifier);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 if(§§pop() < §§pop())
                                 {
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr195);
                                 }
                              }
                              §§goto(addr192);
                           }
                           §§goto(addr147);
                        }
                        §§push(this._soundProxy);
                        if(!_loc1_)
                        {
                           §§goto(addr135);
                        }
                        §§goto(addr178);
                     }
                     §§goto(addr198);
                  }
                  addr59:
                  §§goto(addr60);
                  §§push(!§§pop());
               }
               §§push(§§pop() == §§pop());
               if(_loc2_)
               {
                  §§goto(addr59);
               }
               §§goto(addr60);
            }
            §§push(this._hudData);
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr115);
            }
            §§goto(addr156);
         }
         §§push(this._oldMoodMod);
         if(!_loc1_)
         {
            §§goto(addr147);
         }
         §§goto(addr189);
      }
      
      private function updateHUDData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._oldEnergyMod = this._hudData.energyModifier;
            if(!_loc2_)
            {
               this._oldMoodMod = this._hudData.happinessModifier;
               if(_loc2_ && _loc2_)
               {
               }
               addr60:
               this.setHUDData();
            }
            §§goto(addr62);
         }
         this._hudData = this._hudProxy.hudVo;
         if(_loc1_ || _loc2_)
         {
            §§goto(addr60);
         }
         addr62:
      }
      
      public function get vcElementSparkleSprite() : Sprite
      {
         return this.component.virtualCurrencySparkleSprite;
      }
      
      public function get rcElementSparkleSprite() : Sprite
      {
         return this.component.realCurrencySparkleSprite;
      }
      
      public function get xpElementSparkleSprite() : Sprite
      {
         return this.component.levelSparkleSprite;
      }
      
      public function get levelBarRectangle() : Rectangle
      {
         return this.component.levelBar.pixelBounds;
      }
      
      public function get residentElementSparkleSprite() : Sprite
      {
         return this.component.residentsSparkleSprite;
      }
      
      public function get resourceElementSparkleSprite() : Sprite
      {
         return this.component.resourcesSparkleSprite;
      }
      
      public function kill() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.component.visible = false;
            if(_loc1_)
            {
               this.dead = true;
            }
         }
      }
      
      public function visible(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!this.dead)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr25);
         }
         this.component.visible = param1;
         addr25:
      }
   }
}

