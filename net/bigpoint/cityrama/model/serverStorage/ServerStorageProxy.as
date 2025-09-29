package net.bigpoint.cityrama.model.serverStorage
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ClientUIDataDTO;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServerStorageProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ServerStorageProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "ServerStorageProxy";
      }
      
      private var _uiDataDTO:ClientUIDataDTO;
      
      public function ServerStorageProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRegister();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr28);
         }
         TweenMax.killDelayedCallsTo(this.handleServerNotification());
         addr28:
      }
      
      public function updateUIData(param1:ClientUIDataDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._uiDataDTO = param1;
         }
      }
      
      public function updateState(param1:String, param2:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            TweenMax.killDelayedCallsTo(this.handleServerNotification());
         }
         var _loc3_:* = param1;
         if(_loc5_)
         {
            §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_SPARSE_TRAFFIC);
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               §§push(_loc3_);
               if(_loc5_ || Boolean(_loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(0);
                        if(_loc4_)
                        {
                        }
                     }
                     else
                     {
                        addr380:
                        §§push(1);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_LOW_QUALITY_GRAPHICS);
                     if(!_loc4_)
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§goto(addr380);
                              }
                              else
                              {
                                 addr418:
                                 §§push(3);
                                 if(_loc4_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_INCREASING_TIPS);
                              if(!_loc4_)
                              {
                                 §§push(_loc3_);
                                 if(_loc4_ && Boolean(_loc3_))
                                 {
                                 }
                                 addr434:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§push(4);
                                       if(!_loc5_)
                                       {
                                          addr489:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_DELAY_NOTIFICATION);
                                    if(_loc5_)
                                    {
                                    }
                                 }
                                 §§push(6);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§goto(addr489);
                                 }
                              }
                              addr412:
                              §§push(_loc3_);
                              if(!_loc4_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§goto(addr418);
                                    }
                                    else
                                    {
                                       addr461:
                                       §§push(5);
                                       if(_loc5_ || Boolean(this))
                                       {
                                          addr469:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_RC_VERIFICATION);
                                    if(!_loc4_)
                                    {
                                       §§push(_loc3_);
                                       if(_loc5_)
                                       {
                                          §§goto(addr434);
                                       }
                                       addr480:
                                       if(§§pop() === §§pop())
                                       {
                                          §§goto(addr434);
                                       }
                                       else
                                       {
                                          §§push(7);
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        addr453:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§goto(addr461);
                           }
                        }
                        else
                        {
                           §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_FULLSCREEN_ACTIVE);
                        }
                        §§goto(addr434);
                     }
                     addr472:
                     §§goto(addr480);
                     §§push(_loc3_);
                  }
                  §§goto(addr494);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc4_ && Boolean(_loc3_))
                  {
                     §§goto(addr461);
                  }
               }
               else
               {
                  §§push(OptionsMenuNavigationConstants.OPTIONS_LIST_INCREASING_SIMBOLS);
                  if(!_loc4_)
                  {
                     §§goto(addr412);
                  }
                  §§goto(addr472);
               }
               §§goto(addr494);
            }
            §§push(_loc3_);
            if(_loc5_ || Boolean(this))
            {
               §§goto(addr453);
            }
            §§goto(addr480);
         }
         §§push(2);
         if(!_loc5_)
         {
            §§goto(addr469);
         }
         addr494:
         switch(§§pop())
         {
            case 0:
               §§push(this.uiDataDTO);
               if(_loc5_)
               {
                  §§push(param2);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§pop().lowTraffic = §§pop();
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        §§push(OptionsGlobalVariables.getInstance());
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(param2);
                           if(_loc5_)
                           {
                              §§push(!§§pop());
                              if(_loc5_)
                              {
                                 §§pop().normalCitizenAmount = §§pop();
                                 if(!(_loc5_ || param2))
                                 {
                                    addr110:
                                    §§push(FileRuntimeLoadServiceDynamic.getInstance());
                                    §§push(param2);
                                    if(!(_loc4_ && param2))
                                    {
                                       §§push(!§§pop());
                                    }
                                    §§pop().optionSmoothing = §§pop();
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       facade.sendNotification(ApplicationNotificationConstants.QUALITY_CHANGED);
                                       if(!_loc5_)
                                       {
                                          addr199:
                                          §§push(OptionsGlobalVariables.getInstance());
                                          if(!(_loc4_ && Boolean(param1)))
                                          {
                                             §§push(param2);
                                             if(_loc5_ || param2)
                                             {
                                                addr216:
                                                §§pop().showDropIcons = §§pop();
                                                if(_loc4_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             addr278:
                                          }
                                          §§push(param2);
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             addr312:
                                             §§pop().fasterNotification = §§pop();
                                             if(_loc4_)
                                             {
                                             }
                                             break;
                                          }
                                          addr331:
                                          §§pop().fullscreenActive = §§pop();
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           addr270:
                           §§pop().showRCVerification = §§pop();
                           if(_loc5_ || Boolean(param1))
                           {
                              §§goto(addr278);
                           }
                        }
                        addr330:
                        §§goto(addr331);
                        §§push(param2);
                     }
                  }
                  else
                  {
                     addr250:
                     §§pop().rcVerification = §§pop();
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(OptionsGlobalVariables.getInstance());
                        if(!(_loc4_ && param2))
                        {
                           §§push(param2);
                           if(_loc5_)
                           {
                              §§goto(addr270);
                           }
                           §§goto(addr312);
                        }
                        §§goto(addr330);
                     }
                  }
                  addr498:
                  TweenMax.delayedCall(0.3,this.handleServerNotification);
                  break;
               }
               addr188:
               §§push(param2);
               if(!_loc5_)
               {
                  addr287:
                  §§pop().fasterNotification = §§pop();
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  break;
               }
               §§pop().increasingSimbols = §§pop();
               if(_loc5_ || Boolean(param1))
               {
                  §§goto(addr199);
               }
               else
               {
                  addr328:
                  §§push(OptionsGlobalVariables.getInstance());
               }
               §§goto(addr330);
               addr295:
               §§push(OptionsGlobalVariables.getInstance());
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§goto(addr199);
               }
               else
               {
                  §§goto(addr330);
               }
            case 1:
               §§push(this.uiDataDTO);
               if(_loc5_ || param2)
               {
                  §§push(param2);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§pop().lowGraphicsQuality = §§pop();
                     if(!_loc4_)
                     {
                        §§push(OptionsGlobalVariables.getInstance());
                        if(!_loc4_)
                        {
                           §§push(param2);
                           if(_loc5_)
                           {
                              §§push(!§§pop());
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().highQuality = §§pop();
                                 if(!(_loc4_ && param2))
                                 {
                                    §§goto(addr110);
                                 }
                                 §§goto(addr330);
                              }
                              §§goto(addr331);
                           }
                           §§goto(addr216);
                        }
                        §§goto(addr199);
                     }
                     §§goto(addr328);
                  }
                  else
                  {
                     addr154:
                     §§pop().increasingTips = §§pop();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(OptionsGlobalVariables.getInstance());
                        if(!_loc4_)
                        {
                           §§push(param2);
                           if(!_loc4_)
                           {
                              §§pop().showFloater = §§pop();
                              if(_loc4_ && Boolean(_loc3_))
                              {
                              }
                           }
                        }
                        §§goto(addr331);
                     }
                     §§goto(addr330);
                  }
               }
               else
               {
                  addr284:
                  §§push(param2);
                  if(!_loc4_)
                  {
                     §§goto(addr287);
                  }
                  else
                  {
                     addr320:
                     §§pop().fullscreenActive = §§pop();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§goto(addr328);
                     }
                  }
               }
               §§goto(addr498);
            case 2:
               §§push(this.uiDataDTO);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(param2);
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr154);
                  }
                  else
                  {
                     §§goto(addr287);
                  }
               }
               else
               {
                  addr319:
                  §§goto(addr320);
                  §§push(param2);
               }
               §§goto(addr498);
            case 3:
               §§push(this.uiDataDTO);
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr188);
               }
               else
               {
                  §§goto(addr319);
               }
            case 4:
               §§push(this.uiDataDTO);
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  §§push(param2);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr250);
                  }
                  §§goto(addr295);
               }
               else
               {
                  §§goto(addr284);
               }
            case 5:
               §§push(this.uiDataDTO);
               if(_loc5_)
               {
                  §§goto(addr284);
               }
               else
               {
                  §§goto(addr319);
               }
            case 6:
               §§goto(addr319);
               §§push(this.uiDataDTO);
            default:
               §§goto(addr498);
         }
      }
      
      private function handleServerNotification() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_UPDATE_CLIENT_UI_DATA);
         }
      }
      
      public function get uiDataDTO() : ClientUIDataDTO
      {
         return this._uiDataDTO;
      }
      
      public function set uiDataDTO(param1:ClientUIDataDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._uiDataDTO = param1;
            if(!_loc3_)
            {
               facade.sendNotification(ServerNotificationConstants.SET_USER_OPTIONS);
            }
         }
      }
      
      public function isPlayfieldItemConfigIdViewed(param1:uint) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = true;
         if(_loc4_ || _loc3_)
         {
            §§push(this._uiDataDTO);
            if(_loc4_)
            {
               §§push(§§pop() == null);
               if(_loc4_ || Boolean(param1))
               {
                  §§push(!§§pop());
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr96:
                  §§pop();
                  if(_loc4_)
                  {
                     addr99:
                     §§push(this._uiDataDTO);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr163);
                     }
                     addr148:
                     if(§§pop().viewedPlayfieldItemConfigIds == null)
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                     addr162:
                     addr163:
                     §§push(§§pop().viewedPlayfieldItemConfigIds.indexOf(param1) == -1);
                     if(_loc4_)
                     {
                        addr115:
                        if(§§pop())
                        {
                           if(_loc4_ || _loc2_)
                           {
                              §§push(false);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 addr131:
                                 _loc2_ = §§pop();
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                        }
                        §§push(this._uiDataDTO);
                     }
                     return §§pop();
                     §§push(_loc2_);
                  }
                  §§push(false);
                  if(!_loc3_)
                  {
                     addr161:
                     _loc2_ = §§pop();
                     §§goto(addr162);
                  }
                  §§goto(addr163);
               }
               §§push(§§pop());
               if(_loc4_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc4_)
                        {
                        }
                        §§goto(addr99);
                     }
                     §§goto(addr131);
                  }
                  addr87:
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr96);
                  }
                  §§goto(addr163);
               }
               §§goto(addr115);
            }
            addr67:
            §§push(§§pop().viewedPlayfieldItemConfigIds == null);
            if(_loc4_ || _loc3_)
            {
               §§push(!§§pop());
               if(!_loc3_)
               {
                  §§goto(addr87);
               }
               §§goto(addr131);
            }
            §§goto(addr161);
         }
         §§push(this._uiDataDTO);
         if(_loc4_)
         {
            §§goto(addr67);
         }
         §§goto(addr148);
      }
      
      public function isQuestViewed(param1:uint) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._uiDataDTO);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() == null);
               if(_loc3_ || _loc3_)
               {
                  §§push(!§§pop());
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                     if(_loc3_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§pop();
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(this._uiDataDTO);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    addr89:
                                    §§push(§§pop().viewedQuest == null);
                                    if(_loc3_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc2_)
                                       {
                                       }
                                       addr113:
                                       if(§§pop())
                                       {
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§push(false);
                                             if(_loc3_ || _loc2_)
                                             {
                                             }
                                          }
                                          §§goto(addr151);
                                       }
                                       addr141:
                                       if(this._uiDataDTO.viewedQuest == null)
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr151);
                                       }
                                       addr151:
                                       return §§pop();
                                       §§push(true);
                                    }
                                    §§pop();
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(this._uiDataDTO);
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                    }
                                    §§goto(addr141);
                                 }
                              }
                           }
                        }
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                           §§goto(addr89);
                        }
                     }
                     §§goto(addr113);
                  }
               }
               return §§pop();
            }
            §§push(§§pop().viewedQuest.indexOf(param1) == -1);
            if(_loc3_)
            {
               §§goto(addr113);
            }
            §§goto(addr151);
         }
         §§push(false);
         if(!_loc2_)
         {
            return §§pop();
         }
         §§goto(addr151);
      }
      
      public function addPlayfieldItemConfigIdViewed(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this._uiDataDTO);
            if(!(_loc3_ && _loc3_))
            {
               if(§§pop().viewedPlayfieldItemConfigIds == null)
               {
                  if(_loc2_)
                  {
                     §§push(this._uiDataDTO);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop().viewedPlayfieldItemConfigIds = new Vector.<Number>();
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr74);
               }
            }
            §§goto(addr71);
         }
         addr71:
         §§pop().viewedPlayfieldItemConfigIds.push(param1);
         addr74:
         this._uiDataDTO;
      }
      
      public function addViewedQuest(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            addr66:
            §§push(this._uiDataDTO);
            if(_loc2_ || _loc2_)
            {
               if(§§pop().viewedQuest == null)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr69);
               }
               addr64:
               §§push(this._uiDataDTO);
            }
            §§pop().viewedQuest.push(param1);
            §§goto(addr69);
         }
         §§push(this._uiDataDTO);
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().viewedQuest = new Vector.<Number>();
            if(_loc2_)
            {
               §§goto(addr64);
            }
            addr69:
            return;
         }
         §§goto(addr66);
      }
   }
}

