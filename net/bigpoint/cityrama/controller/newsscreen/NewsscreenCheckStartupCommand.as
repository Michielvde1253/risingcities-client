package net.bigpoint.cityrama.controller.newsscreen
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.LocalStorage.vo.LocalStorageNewsscreenVO;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.newsscreen.NewsscreenLayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.view.newsscreen.vo.NewsScreenSlideVo;
   import net.bigpoint.cityrama.view.newsscreen.vo.NewsscreenPopupVo;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class NewsscreenCheckStartupCommand extends SimpleCommand implements ICommand
   {
      public function NewsscreenCheckStartupCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc6_:LocalStorageNewsscreenVO = null;
         var _loc7_:Date = null;
         var _loc8_:Date = null;
         var _loc2_:FlashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
         var _loc3_:LocalStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
         var _loc4_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         var _loc5_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§push(_loc5_.userLevel);
         if(!(_loc11_ && Boolean(param1)))
         {
            if(§§pop() >= 3)
            {
               §§push(0);
            }
            else
            {
               sendNotification(ApplicationNotificationConstants.CHECK_PLAYER_PAYMENTPACKS);
            }
            §§goto(addr238);
         }
         var _loc9_:* = §§pop();
         var _loc10_:* = _loc3_.userdata.viewedNewsscreens;
         while(true)
         {
            for each(_loc6_ in _loc10_)
            {
               _loc7_ = new Date(_loc4_.userTimeStamp);
               _loc8_ = new Date(_loc6_.timestamp);
               §§push(_loc8_.date == _loc7_.date);
               if(_loc12_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(!(_loc11_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(!_loc11_)
                        {
                           §§pop();
                           addr151:
                           if(!_loc11_)
                           {
                              §§push(_loc8_.getMonth() == _loc7_.getMonth());
                              if(_loc12_)
                              {
                              }
                              addr163:
                              §§push(§§pop());
                           }
                           §§push(_loc8_.getFullYear() == _loc7_.getFullYear());
                           if(_loc12_ || Boolean(param1))
                           {
                              §§goto(addr163);
                           }
                           if(§§pop())
                           {
                              if(!_loc12_)
                              {
                                 break;
                              }
                              sendNotification(ApplicationNotificationConstants.CHECK_PLAYER_PAYMENTPACKS);
                              if(!_loc11_)
                              {
                                 break;
                              }
                           }
                           continue;
                        }
                        addr143:
                        §§pop();
                        if(_loc11_ && Boolean(this))
                        {
                           continue;
                        }
                        §§goto(addr151);
                     }
                     §§push(§§pop());
                     if(_loc12_)
                     {
                        if(§§pop())
                        {
                           if(_loc12_ || Boolean(_loc2_))
                           {
                              §§goto(addr143);
                           }
                        }
                        §§goto(addr163);
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc11_ && Boolean(param1)))
                     {
                        §§pop();
                        if(_loc11_)
                        {
                           continue;
                        }
                        §§push(this.isEkomiUser());
                        if(_loc11_ && Boolean(_loc3_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr151);
               §§push(!§§pop());
            }
            if(!_loc11_)
            {
               _loc3_.userdata.viewedNewsscreens.push(new LocalStorageNewsscreenVO({"timestamp":_loc4_.userTimeStamp}));
               if(_loc12_)
               {
               }
               addr233:
               §§goto(addr238);
            }
            _loc3_.flush();
            if(_loc12_ || Boolean(this))
            {
               this.openNewsscreen();
               if(_loc11_)
               {
               }
               addr238:
               return;
            }
            §§goto(addr233);
         }
      }
      
      private function openNewsscreen() : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc4_:NewsScreenSlideVo = null;
         var _loc5_:FileRuntimeLoadServiceDynamic = null;
         var _loc6_:* = null;
         var _loc7_:Array = null;
         var _loc1_:NewsscreenLayerProxy = facade.retrieveProxy(NewsscreenLayerProxy.NAME) as NewsscreenLayerProxy;
         var _loc2_:NewsscreenPopupVo = _loc1_.getNewsscreenLayerVo();
         var _loc3_:Vector.<String> = new <String>["gui_popups_newsScreenPopup","gui_popups_paperPopup","gui_infield_gui_mainmenue"];
         for each(_loc4_ in _loc2_.slides)
         {
            if(_loc11_ || Boolean(_loc1_))
            {
               _loc3_.push(_loc4_.gfxId.toString());
            }
         }
         _loc5_ = FileRuntimeLoadServiceDynamic.getInstance();
         if(_loc11_ || Boolean(_loc1_))
         {
            var _loc8_:int = 0;
            if(!_loc10_)
            {
               var _loc9_:* = _loc3_;
               if(!_loc10_)
               {
                  loop1:
                  while(true)
                  {
                     if(§§hasnext(_loc9_,_loc8_))
                     {
                        §§push(§§nextvalue(_loc8_,_loc9_));
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           _loc6_ = §§pop();
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              if(_loc5_.libAllReadyLoaded(_loc6_))
                              {
                                 continue;
                              }
                           }
                        }
                        while(true)
                        {
                           _loc7_ = null;
                           if(_loc10_ && Boolean(_loc1_))
                           {
                              break loop1;
                           }
                           _loc5_.checkSWFArrayLoaded(_loc7_,"dfsacfasd");
                           if(!_loc11_)
                           {
                              break loop1;
                           }
                           TweenMax.delayedCall(0.5,this.openNewsscreen);
                           if(_loc11_)
                           {
                              break loop1;
                           }
                           continue loop1;
                        }
                        addr140:
                     }
                  }
                  return;
               }
               while(true)
               {
                  §§goto(addr140);
               }
            }
            if(_loc11_ || Boolean(_loc2_))
            {
               sendNotification(ApplicationNotificationConstants.OPEN_NEWSSCREEN_POPUP,true);
            }
         }
      }
      
      private function isEkomiUser() : Boolean
      {
         var _loc1_:NewsscreenLayerProxy = facade.retrieveProxy(NewsscreenLayerProxy.NAME) as NewsscreenLayerProxy;
         return _loc1_.isEkomiUser;
      }
   }
}

