package net.bigpoint.cityrama.view.cityWheel
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.geom.Point;
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerConfigElementCategory;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.cityWheel.CityWheelProxy;
   import net.bigpoint.cityrama.model.cityWheel.events.CityWheelItemEvent;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelRewardVo;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelTabVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedEventProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.cityWheel.ui.components.CityWheelBuffItemRenderer;
   import net.bigpoint.cityrama.view.cityWheel.ui.components.CityWheelRewardItemRenderer;
   import net.bigpoint.cityrama.view.cityWheel.ui.components.CityWheelTab;
   import net.bigpoint.cityrama.view.featuredEvent.FeaturedEventLayerMediator;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventLayer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FeaturedEventCityWheelMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "FeaturedEventCityWheelMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "FeaturedEventCityWheelMediator";
      }
      
      private var _component:CityWheelTab;
      
      private var _cWP:CityWheelProxy;
      
      private var _fEP:FeaturedEventProxy;
      
      private var _sP:SoundProxy;
      
      private var _data:CityWheelTabVo;
      
      private var _gcP:GameConfigProxy;
      
      public function FeaturedEventCityWheelMediator(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(NAME,param1);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            sendNotification(VirtualTaskNotificationInterest.CITY_WHEEL_LAYER_OPEN);
            if(_loc1_)
            {
               this.setupCityWheel();
            }
         }
      }
      
      private function setupCityWheel() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(!this.cityWheelProxy)
            {
               if(_loc2_ || _loc2_)
               {
                  return;
               }
            }
            else if(!this.component)
            {
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr66);
            }
            addr45:
            if(facade.hasMediator(UserInterfaceInfoLayerMediator.NAME + NAME))
            {
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr66);
            }
            §§goto(addr79);
         }
         this._component = new CityWheelTab();
         if(_loc2_)
         {
            §§goto(addr45);
         }
         addr66:
         facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + NAME);
         if(!(_loc1_ && _loc2_))
         {
            facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine,this.component.uiInfolayerAlignmentLine2],this));
            addr79:
            if(!_loc1_)
            {
               this.addListener();
               if(_loc2_)
               {
                  this.setComponentData();
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               §§goto(addr130);
            }
         }
         this.container.contentGroup.addElement(this.component);
         addr130:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               §§push(CityWheelItemEvent.ITEM_OVER);
               if(_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.uiInfoLayerOverHandler);
                  if(_loc1_)
                  {
                     §§push(this.component);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(CityWheelItemEvent.ITEM_OUT);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop().addEventListener(§§pop(),this.uiInfoLayerOutHandler);
                           if(!_loc2_)
                           {
                              §§push(this.component);
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(CityWheelTab.BUY_SPIN_TOKEN);
                                 if(_loc1_)
                                 {
                                    §§pop().addEventListener(§§pop(),this.buySpinTokenHandler);
                                    if(!_loc2_)
                                    {
                                       §§push(this.component);
                                       if(_loc1_)
                                       {
                                          §§push(CityWheelTab.BUY_BUFF_TOKEN);
                                          if(_loc2_)
                                          {
                                          }
                                          addr176:
                                          §§pop().addEventListener(§§pop(),this.handlePlayStopSoundMain);
                                          if(_loc2_)
                                          {
                                          }
                                          addr217:
                                          §§push(this.component);
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             §§push(CityWheelTab.PLAY_MAIN_SELECTED_SOUND);
                                             if(!(_loc2_ && _loc1_))
                                             {
                                                addr235:
                                                §§pop().addEventListener(§§pop(),this.handlePlaySelectMainSound);
                                                if(!_loc2_)
                                                {
                                                   addr290:
                                                   §§push(this.component);
                                                   if(_loc1_ || Boolean(this))
                                                   {
                                                      §§push(CityWheelTab.PLAY_BUFF_SELECTED_SOUND);
                                                      if(_loc1_ || Boolean(this))
                                                      {
                                                      }
                                                      addr281:
                                                      §§pop().addEventListener(§§pop(),this.handlePlayRewardSound);
                                                      if(_loc1_)
                                                      {
                                                      }
                                                      addr322:
                                                      §§push(this.component);
                                                      if(_loc1_ || _loc1_)
                                                      {
                                                         addr338:
                                                         §§push(CityWheelTab.SHOW_INFOLAYER_BUFF_LOCKED);
                                                         if(_loc1_)
                                                         {
                                                            addr342:
                                                            §§pop().addEventListener(§§pop(),this.showLockedUiInfoLayer);
                                                            §§goto(addr354);
                                                         }
                                                         §§goto(addr351);
                                                      }
                                                      addr351:
                                                      §§pop().addEventListener(§§pop(),this.hideLockedUiInfoLayer);
                                                      addr354:
                                                      if(_loc1_)
                                                      {
                                                         addr347:
                                                         §§push(this.component);
                                                      }
                                                      return;
                                                      §§push(CityWheelTab.HIDE_INFOLAYER);
                                                   }
                                                   §§push(CityWheelTab.SHOW_INFOLAYER_NO_SPIN);
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§pop().addEventListener(§§pop(),this.showLockedUiInfoLayer);
                                                      if(!_loc2_)
                                                      {
                                                         addr304:
                                                         §§push(this.component);
                                                         if(_loc2_ && _loc1_)
                                                         {
                                                         }
                                                         §§goto(addr338);
                                                      }
                                                      §§goto(addr322);
                                                   }
                                                   §§goto(addr338);
                                                }
                                                addr286:
                                                §§push(this.component);
                                                if(_loc1_)
                                                {
                                                   §§goto(addr290);
                                                }
                                                §§goto(addr338);
                                             }
                                          }
                                          addr313:
                                          §§push(CityWheelTab.SHOW_INFOLAYER_NO_BUFF);
                                          if(!_loc2_)
                                          {
                                             addr317:
                                             §§pop().addEventListener(§§pop(),this.showLockedUiInfoLayer);
                                             if(!_loc2_)
                                             {
                                                §§goto(addr322);
                                             }
                                             §§goto(addr354);
                                          }
                                          §§goto(addr342);
                                       }
                                    }
                                 }
                                 §§pop().addEventListener(§§pop(),this.buyBuffTokenHandler);
                                 if(_loc1_ || _loc2_)
                                 {
                                 }
                              }
                           }
                           §§push(this.component);
                           if(_loc1_)
                           {
                           }
                           §§goto(addr313);
                        }
                        addr194:
                        §§pop().addEventListener(§§pop(),this.handlePlaySpinSoundBuff);
                        if(_loc2_ && _loc1_)
                        {
                        }
                        §§push(this.component);
                        if(_loc1_)
                        {
                           addr272:
                           §§push(CityWheelTab.PLAY_REWARD_SOUND);
                           if(_loc1_ || Boolean(this))
                           {
                              §§goto(addr281);
                           }
                           §§goto(addr342);
                        }
                        §§goto(addr338);
                     }
                     §§push(CityWheelTab.SPIN_WHEEL);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop().addEventListener(§§pop(),this.spinWheelHandler);
                        if(!_loc2_)
                        {
                           §§push(this.component);
                           if(_loc1_)
                           {
                              §§push(CityWheelTab.COLLECT_REWARDS);
                              if(_loc1_ || Boolean(this))
                              {
                                 §§pop().addEventListener(§§pop(),this.handleCollectRewards);
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§push(this.component);
                                    if(!_loc2_)
                                    {
                                       §§push(CityWheelTab.PLAY_SPIN_SOUND_MAIN);
                                       if(_loc1_ || _loc2_)
                                       {
                                          §§pop().addEventListener(§§pop(),this.handlePlaySpinSoundMain);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§push(this.component);
                                             if(_loc1_)
                                             {
                                                §§push(CityWheelTab.PLAY_STOP_SOUND_MAIN);
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§goto(addr176);
                                                }
                                             }
                                             §§goto(addr290);
                                          }
                                       }
                                       §§goto(addr342);
                                    }
                                    addr185:
                                    §§push(CityWheelTab.PLAY_SPIN_SOUND_BUFF);
                                    if(_loc1_ || _loc2_)
                                    {
                                    }
                                    §§pop().addEventListener(§§pop(),this.handlePlayStopSoundBuff);
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr304);
                                 }
                                 §§goto(addr217);
                              }
                              §§goto(addr317);
                           }
                           §§goto(addr272);
                        }
                        §§goto(addr347);
                     }
                     §§goto(addr194);
                  }
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§goto(addr185);
                  }
                  §§goto(addr272);
               }
               §§pop().addEventListener(§§pop(),this.handlePlaySelectBuffSound);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr194);
               }
               §§goto(addr286);
            }
            addr208:
            §§push(CityWheelTab.PLAY_STOP_SOUND_BUFF);
            if(!_loc2_)
            {
               §§goto(addr185);
            }
            §§goto(addr235);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§goto(addr208);
         }
         §§goto(addr338);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.removeListener();
            if(_loc1_)
            {
               this.stopSound();
               if(_loc1_)
               {
               }
               addr39:
               sendNotification(VirtualTaskNotificationInterest.CITY_WHEEL_LAYER_CLOSED);
            }
            super.onRemove();
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr39);
            }
         }
      }
      
      private function stopSound() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.soundProxy);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().stopCityWheelSpinSoundMain();
               if(!_loc2_)
               {
                  §§push(this.soundProxy);
                  if(_loc2_)
                  {
                  }
                  addr62:
                  §§pop().stopCityWheelStopSoundBuff();
               }
               §§goto(addr63);
            }
            §§pop().stopCityWheelStopSoundMain();
            if(_loc1_)
            {
               §§push(this.soundProxy);
               if(!_loc2_)
               {
                  §§pop().stopCityWheelSpinSoundBuff();
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               §§goto(addr62);
            }
            addr63:
            return;
         }
         §§goto(addr62);
         §§push(this.soundProxy);
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this.component);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.component);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(CityWheelItemEvent.ITEM_OVER);
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§pop().removeEventListener(§§pop(),this.uiInfoLayerOverHandler);
                           if(!_loc1_)
                           {
                              §§push(this.component);
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§push(CityWheelItemEvent.ITEM_OUT);
                                 if(!_loc1_)
                                 {
                                    §§pop().removeEventListener(§§pop(),this.uiInfoLayerOutHandler);
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§push(this.component);
                                       if(_loc2_ || _loc1_)
                                       {
                                       }
                                       addr157:
                                       §§push(CityWheelTab.COLLECT_REWARDS);
                                       if(!(_loc1_ && _loc2_))
                                       {
                                          §§pop().removeEventListener(§§pop(),this.handleCollectRewards);
                                          if(_loc2_ || _loc2_)
                                          {
                                             addr176:
                                             §§push(this.component);
                                             if(_loc2_ || Boolean(this))
                                             {
                                                addr409:
                                                §§push(CityWheelTab.PLAY_SPIN_SOUND_MAIN);
                                                if(!(_loc1_ && _loc2_))
                                                {
                                                   §§pop().removeEventListener(§§pop(),this.handlePlaySpinSoundMain);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   addr357:
                                                   §§push(this.component);
                                                   if(!_loc1_)
                                                   {
                                                      addr361:
                                                      §§push(CityWheelTab.SHOW_INFOLAYER_NO_BUFF);
                                                      if(_loc1_)
                                                      {
                                                      }
                                                   }
                                                   addr379:
                                                   §§push(CityWheelTab.SHOW_INFOLAYER_BUFF_LOCKED);
                                                   if(_loc2_ || _loc2_)
                                                   {
                                                      addr395:
                                                      §§pop().removeEventListener(§§pop(),this.showLockedUiInfoLayer);
                                                      if(_loc2_ || _loc1_)
                                                      {
                                                         addr405:
                                                         §§push(this.component);
                                                      }
                                                   }
                                                }
                                                §§pop().removeEventListener(§§pop(),this.hideLockedUiInfoLayer);
                                             }
                                             addr407:
                                             §§goto(addr409);
                                             §§push(CityWheelTab.HIDE_INFOLAYER);
                                          }
                                       }
                                       §§pop().removeEventListener(§§pop(),this.showLockedUiInfoLayer);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          §§push(this.component);
                                          if(!_loc1_)
                                          {
                                             §§goto(addr379);
                                          }
                                          §§goto(addr407);
                                       }
                                       §§goto(addr405);
                                    }
                                 }
                                 addr329:
                                 §§pop().removeEventListener(§§pop(),this.handlePlayRewardSound);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                       addr343:
                                       §§push(CityWheelTab.SHOW_INFOLAYER_NO_SPIN);
                                       if(_loc2_)
                                       {
                                          §§pop().removeEventListener(§§pop(),this.showLockedUiInfoLayer);
                                          if(_loc1_ && _loc1_)
                                          {
                                          }
                                       }
                                       §§goto(addr395);
                                    }
                                    §§goto(addr361);
                                 }
                                 §§goto(addr357);
                              }
                              §§push(CityWheelTab.BUY_SPIN_TOKEN);
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§pop().removeEventListener(§§pop(),this.buySpinTokenHandler);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(this.component);
                                    if(_loc2_ || _loc1_)
                                    {
                                       §§push(CityWheelTab.BUY_BUFF_TOKEN);
                                       if(_loc2_ || _loc2_)
                                       {
                                       }
                                       addr288:
                                       §§pop().removeEventListener(§§pop(),this.handlePlaySelectMainSound);
                                       if(_loc2_)
                                       {
                                          §§push(this.component);
                                          if(!_loc1_)
                                          {
                                             addr297:
                                             §§push(CityWheelTab.PLAY_BUFF_SELECTED_SOUND);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§pop().removeEventListener(§§pop(),this.handlePlaySelectBuffSound);
                                                if(_loc2_ || _loc2_)
                                                {
                                                }
                                                §§goto(addr357);
                                             }
                                             §§goto(addr409);
                                          }
                                          §§goto(addr407);
                                       }
                                       §§push(this.component);
                                       if(_loc2_ || _loc2_)
                                       {
                                       }
                                       §§goto(addr361);
                                    }
                                    addr261:
                                    §§push(CityWheelTab.PLAY_STOP_SOUND_BUFF);
                                    if(_loc2_)
                                    {
                                       §§pop().removeEventListener(§§pop(),this.handlePlayStopSoundBuff);
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                    }
                                    §§goto(addr409);
                                 }
                                 §§goto(addr176);
                              }
                              addr242:
                              §§pop().removeEventListener(§§pop(),this.handlePlaySpinSoundBuff);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(this.component);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr261);
                                 }
                                 §§goto(addr297);
                              }
                           }
                           addr229:
                           §§push(this.component);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(CityWheelTab.PLAY_SPIN_SOUND_BUFF);
                              if(_loc2_)
                              {
                                 §§goto(addr242);
                              }
                              §§goto(addr409);
                           }
                           §§goto(addr261);
                        }
                        §§pop().removeEventListener(§§pop(),this.buyBuffTokenHandler);
                        if(_loc2_)
                        {
                           §§push(this.component);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§push(CityWheelTab.SPIN_WHEEL);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§pop().removeEventListener(§§pop(),this.spinWheelHandler);
                                 if(_loc2_)
                                 {
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                       §§goto(addr157);
                                    }
                                    §§goto(addr343);
                                 }
                                 §§goto(addr229);
                              }
                              addr219:
                              §§pop().removeEventListener(§§pop(),this.handlePlayStopSoundMain);
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr229);
                              }
                              §§goto(addr357);
                           }
                        }
                        §§goto(addr405);
                     }
                     addr325:
                     §§push(CityWheelTab.PLAY_REWARD_SOUND);
                     if(!_loc1_)
                     {
                        §§goto(addr329);
                     }
                     §§goto(addr157);
                  }
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr325);
               }
               return;
            }
            §§push(CityWheelTab.PLAY_MAIN_SELECTED_SOUND);
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr288);
            }
            §§goto(addr329);
         }
         §§push(this.component);
         if(_loc2_ || _loc1_)
         {
            §§push(CityWheelTab.PLAY_STOP_SOUND_MAIN);
            if(!_loc1_)
            {
               §§goto(addr219);
            }
            §§goto(addr288);
         }
         §§goto(addr297);
      }
      
      private function handleCollectRewards(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr41);
         }
         param1.stopPropagation();
         if(_loc3_)
         {
            §§goto(addr41);
         }
         addr41:
         TweenMax.delayedCall(0.2,this.collectRewardsDelayed);
      }
      
      private function collectRewardsDelayed() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:int = 0;
         if(!_loc5_)
         {
            TweenMax.killDelayedCallsTo(this.collectRewardsDelayed);
         }
         var _loc1_:* = false;
         var _loc2_:ArrayCollection = this.featuredEventProxy.cityWheelDrawnRewards;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            if(!_loc2_)
            {
               if(!_loc5_)
               {
                  return;
               }
            }
            else
            {
               §§push(this.cityWheelProxy);
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§push(§§pop().lastCollectedRewards == null);
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     §§push(§§pop());
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        if(!§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§pop();
                              addr100:
                              if(_loc4_)
                              {
                                 §§push(this.cityWheelProxy);
                              }
                              §§push(_loc2_.length == this.cityWheelProxy.lastCollectedRewards.length);
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 §§push(!§§pop());
                                 if(_loc5_)
                                 {
                                 }
                              }
                           }
                           addr124:
                           if(§§pop())
                           {
                              if(_loc5_ && _loc1_)
                              {
                              }
                              addr244:
                              addr245:
                              if(_loc1_)
                              {
                                 if(!_loc5_)
                                 {
                                    sendNotification(MiniLayerConstants.OPEN_MINI_CITY_WHEEL_REWARDS_LAYER);
                                 }
                              }
                              return;
                              addr141:
                           }
                           else
                           {
                              _loc3_ = 0;
                           }
                        }
                        addr88:
                        §§push(§§pop());
                     }
                     if(!§§pop())
                     {
                        if(!_loc5_)
                        {
                           §§pop();
                           if(_loc4_ || _loc1_)
                           {
                              §§goto(addr100);
                           }
                        }
                     }
                     §§goto(addr124);
                  }
                  addr133:
                  _loc1_ = §§pop();
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§goto(addr141);
                  }
                  §§goto(addr244);
               }
               §§push(§§pop().lastCollectedRewards.length == 0);
               if(_loc4_)
               {
                  §§goto(addr88);
               }
               §§goto(addr124);
            }
            while(true)
            {
               if(_loc3_ < _loc2_.length)
               {
                  §§push((_loc2_[_loc3_] as RewardItemComponentVo).configId == (this.cityWheelProxy.lastCollectedRewards[_loc3_] as RewardItemComponentVo).configId);
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(!§§pop());
                     if(!_loc5_)
                     {
                        if(!§§pop())
                        {
                           if(_loc4_)
                           {
                              §§pop();
                              if(!_loc5_)
                              {
                                 §§push((_loc2_[_loc3_] as RewardItemComponentVo).type == (this.cityWheelProxy.lastCollectedRewards[_loc3_] as RewardItemComponentVo).type);
                                 if(!_loc5_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc4_ || Boolean(_loc3_))
                                    {
                                    }
                                    §§goto(addr245);
                                 }
                              }
                              addr206:
                              §§push(true);
                              if(_loc5_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr244);
                           }
                        }
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§goto(addr206);
                           }
                        }
                        else
                        {
                           _loc3_++;
                           if(_loc4_ || Boolean(this))
                           {
                              continue;
                           }
                        }
                        §§goto(addr248);
                     }
                  }
                  _loc1_ = §§pop();
                  if(_loc5_ && Boolean(_loc2_))
                  {
                  }
                  break;
               }
               if(!_loc5_)
               {
                  break;
               }
               §§goto(addr248);
            }
            §§goto(addr244);
         }
         §§goto(addr133);
         §§push(true);
      }
      
      private function uiInfoLayerOutHandler(param1:CityWheelItemEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function uiInfoLayerOverHandler(param1:CityWheelItemEvent) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:SimpleTextUiInfolayerContentVo = null;
         var _loc7_:* = NaN;
         var _loc8_:* = null;
         var _loc2_:Point = param1.target.localToGlobal(new Point());
         if(!_loc10_)
         {
            _loc2_.x += param1.target.width / 2;
            if(!_loc10_)
            {
               §§push(param1.target is CityWheelBuffItemRenderer);
               if(!_loc10_)
               {
                  §§push(§§pop());
                  if(_loc9_ || Boolean(param1))
                  {
                     if(§§pop())
                     {
                        if(_loc9_)
                        {
                        }
                        §§goto(addr311);
                     }
                     addr86:
                     if(§§pop())
                     {
                        if(_loc9_)
                        {
                           §§push(this._data);
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(_loc9_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop());
                                 if(_loc9_ || Boolean(param1))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc10_)
                                       {
                                          §§pop();
                                          addr477:
                                          if(_loc9_)
                                          {
                                             §§push(this._data);
                                             if(_loc9_)
                                             {
                                                §§push(§§pop().buffData);
                                                if(_loc9_)
                                                {
                                                }
                                                §§goto(addr311);
                                             }
                                             addr323:
                                             §§push(§§pop());
                                             if(_loc9_ || Boolean(param1))
                                             {
                                                addr332:
                                                §§push(§§pop());
                                                if(_loc9_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc10_)
                                                      {
                                                      }
                                                      §§goto(addr373);
                                                   }
                                                }
                                                §§goto(addr351);
                                             }
                                             addr350:
                                             addr351:
                                             if(§§pop())
                                             {
                                                if(!(_loc10_ && Boolean(this)))
                                                {
                                                   §§pop();
                                                   if(!(_loc10_ && Boolean(this)))
                                                   {
                                                      §§push(this._data);
                                                   }
                                                }
                                             }
                                             addr373:
                                             if(§§pop())
                                             {
                                                if(_loc10_)
                                                {
                                                }
                                             }
                                             addr311:
                                             if(§§pop())
                                             {
                                                if(_loc10_ && Boolean(_loc2_))
                                                {
                                                }
                                             }
                                             return;
                                             §§push(§§pop());
                                          }
                                          sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                                             "cid":_loc7_,
                                             "lineId":0,
                                             "pt":_loc2_,
                                             "type":_loc8_
                                          },NAME);
                                          §§goto(addr311);
                                       }
                                       addr141:
                                       §§pop();
                                       if(!(_loc10_ && Boolean(this)))
                                       {
                                          §§push(this._data);
                                          if(_loc9_)
                                          {
                                             §§push(§§pop().buffData.length > 0);
                                             if(!(_loc10_ && Boolean(param1)))
                                             {
                                                addr164:
                                                if(§§pop())
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§push(ConfigCityWheelBuffDTO(this._data.buffData[param1.elementIndex]).localeId);
                                                      if(!(_loc10_ && Boolean(_loc3_)))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc9_ || Boolean(param1))
                                                         {
                                                            _loc3_ = §§pop();
                                                            if(_loc9_ || Boolean(this))
                                                            {
                                                               §§push(LocaUtils);
                                                               §§push("rcl.booklayer.cityWheel");
                                                               §§push("rcl.booklayer.cityWheel.buff.name.capital.");
                                                               if(_loc9_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop() + _loc3_);
                                                               }
                                                               §§push(§§pop().getString(§§pop(),§§pop()));
                                                               if(_loc9_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc10_ && Boolean(this)))
                                                                  {
                                                                     _loc4_ = §§pop();
                                                                     if(_loc9_ || Boolean(param1))
                                                                     {
                                                                        §§push(LocaUtils);
                                                                        §§push("rcl.booklayer.cityWheel");
                                                                        §§push("rcl.booklayer.cityWheel.buff.description.");
                                                                        if(_loc9_)
                                                                        {
                                                                           §§push(§§pop() + _loc3_);
                                                                        }
                                                                        §§push(§§pop().getString(§§pop(),§§pop()));
                                                                        if(_loc9_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(_loc9_ || Boolean(param1))
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                     addr454:
                                                                  }
                                                               }
                                                               addr412:
                                                               if(§§pop() == ServerConfigElementCategory.PLAYFIELD_ITEM_PERMISSION)
                                                               {
                                                                  if(_loc9_ || Boolean(_loc3_))
                                                                  {
                                                                     addr422:
                                                                     §§push(this.configProxy.getFirstLevelConfigOfBuilding(this.configProxy.getConfigPlayfieldItemsByPermissionId(CityWheelRewardVo(this._data.rewardData[param1.elementIndex]).rewardConfigId)[0].id).id);
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(_loc9_ || Boolean(_loc2_))
                                                                        {
                                                                           _loc7_ = §§pop();
                                                                           if(_loc9_)
                                                                           {
                                                                              §§goto(addr454);
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(CityWheelRewardVo(this._data.rewardData[param1.elementIndex]).rewardConfigId);
                                                                  if(!_loc10_)
                                                                  {
                                                                     §§push(§§pop());
                                                                  }
                                                               }
                                                               _loc7_ = §§pop();
                                                               if(_loc9_)
                                                               {
                                                               }
                                                            }
                                                            addr403:
                                                            §§goto(addr412);
                                                            §§push(CityWheelRewardVo(this._data.rewardData[param1.elementIndex]).outputType);
                                                         }
                                                         _loc5_ = §§pop();
                                                         if(!_loc10_)
                                                         {
                                                            _loc6_ = new SimpleTextUiInfolayerContentVo(1,_loc2_,_loc5_,_loc4_);
                                                            _loc6_.width = 230;
                                                            if(!_loc10_)
                                                            {
                                                               sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc6_,NAME);
                                                            }
                                                         }
                                                      }
                                                      addr387:
                                                      §§push(§§pop());
                                                      if(!(_loc10_ && Boolean(_loc2_)))
                                                      {
                                                         _loc8_ = §§pop();
                                                         if(!(_loc10_ && Boolean(_loc2_)))
                                                         {
                                                            §§goto(addr403);
                                                         }
                                                         §§goto(addr422);
                                                      }
                                                      §§goto(addr412);
                                                   }
                                                   §§goto(addr477);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr311);
                                             }
                                             §§goto(addr311);
                                          }
                                          addr345:
                                          §§push(§§pop().rewardData);
                                          if(!_loc10_)
                                          {
                                             §§goto(addr350);
                                          }
                                          §§goto(addr373);
                                       }
                                    }
                                    §§push(§§pop());
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr311);
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc10_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr141);
                                    }
                                    §§goto(addr332);
                                 }
                                 §§goto(addr164);
                              }
                              §§pop();
                              if(!_loc10_)
                              {
                                 §§push(this._data);
                                 if(_loc9_)
                                 {
                                    §§goto(addr345);
                                 }
                              }
                              §§goto(addr422);
                           }
                           addr369:
                           §§goto(addr373);
                           §§push(§§pop().rewardData.length > 0);
                        }
                        §§push(CityWheelRewardVo(this._data.rewardData[param1.elementIndex]).outputType);
                        if(_loc9_)
                        {
                           §§goto(addr387);
                        }
                        §§goto(addr412);
                     }
                     else
                     {
                        §§push(param1.target is CityWheelRewardItemRenderer);
                        if(_loc9_)
                        {
                           §§push(§§pop());
                           if(_loc9_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr332);
                        }
                     }
                     addr300:
                     §§pop();
                     if(!_loc10_)
                     {
                        addr305:
                        §§push(this.component.isWheelMainSpinning);
                        if(!_loc10_)
                        {
                           §§push(!§§pop());
                           if(_loc9_)
                           {
                           }
                           §§goto(addr373);
                        }
                        §§goto(addr311);
                     }
                     §§goto(addr454);
                  }
                  if(§§pop())
                  {
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        §§goto(addr300);
                     }
                     §§goto(addr350);
                  }
                  §§goto(addr311);
               }
               §§pop();
               if(_loc9_)
               {
               }
               §§goto(addr422);
            }
            §§push(this._data);
            if(_loc9_)
            {
               §§goto(addr323);
            }
            §§goto(addr369);
         }
         §§push(this.component);
         if(!(_loc10_ && Boolean(this)))
         {
            §§push(§§pop().isWheelBuffSpinning);
            if(_loc9_)
            {
               §§push(!§§pop());
               if(_loc9_)
               {
               }
               §§goto(addr311);
            }
            §§goto(addr86);
         }
         §§goto(addr305);
      }
      
      private function setComponentData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.cityWheelProxy);
            if(!_loc1_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     addr143:
                     this.handleCollectRewards(null);
                  }
               }
               else
               {
                  §§push(this.nothingSpinning);
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc1_)
                        {
                           this._data = this.featuredEventProxy.cityWheelTabVo;
                           if(!(_loc1_ && _loc2_))
                           {
                              §§push(Boolean(this._data));
                              if(!_loc1_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    addr83:
                                    if(§§pop())
                                    {
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                       addr111:
                                       §§push(§§pop());
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc1_ && _loc1_)
                                       {
                                       }
                                       addr130:
                                       §§push(this.nothingSpinning);
                                       if(_loc2_ || Boolean(this))
                                       {
                                          addr139:
                                          §§push(§§pop());
                                       }
                                       if(§§pop())
                                       {
                                          if(!_loc1_)
                                          {
                                             §§goto(addr143);
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§pop();
                                       if(_loc2_)
                                       {
                                          §§goto(addr130);
                                       }
                                       §§goto(addr143);
                                    }
                                    §§goto(addr139);
                                 }
                                 §§goto(addr130);
                              }
                           }
                           addr76:
                           §§push(this.component);
                           if(_loc2_)
                           {
                              §§push(§§pop());
                              if(_loc2_)
                              {
                                 §§goto(addr83);
                              }
                              §§goto(addr111);
                           }
                           addr93:
                           §§pop().data = this._data;
                           if(_loc1_)
                           {
                           }
                        }
                        addr91:
                        §§goto(addr93);
                        §§push(this.component);
                     }
                     §§push(this.cityWheelProxy);
                  }
                  §§pop();
                  if(!_loc1_)
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr91);
               }
               return;
            }
            §§push(§§pop().rewardsReadyToCollect);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop());
               if(_loc2_)
               {
               }
               §§goto(addr130);
            }
            §§goto(addr111);
         }
      }
      
      private function get nothingSpinning() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop());
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        §§goto(addr86);
                     }
                  }
                  §§goto(addr71);
               }
               addr70:
               addr71:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     addr74:
                     §§pop();
                  }
                  §§goto(addr85);
               }
               addr86:
               if(_loc1_)
               {
                  §§pop();
                  if(!_loc2_)
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                     }
                     addr77:
                     §§push(§§pop().isWheelBuffSpinning);
                     if(_loc1_ || _loc1_)
                     {
                        addr85:
                        §§push(!§§pop());
                     }
                  }
               }
               return §§pop();
               §§push(§§pop());
            }
            §§push(§§pop().isWheelMainSpinning);
            if(!(_loc2_ && _loc1_))
            {
               §§push(!§§pop());
               if(_loc1_)
               {
                  §§goto(addr70);
               }
               §§goto(addr74);
            }
            §§goto(addr85);
         }
         §§goto(addr77);
         §§push(this.component);
      }
      
      public function get container() : FeaturedEventLayer
      {
         return super.viewComponent as FeaturedEventLayer;
      }
      
      private function buySpinTokenHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"cat":ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN});
         }
      }
      
      private function buyBuffTokenHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"cat":ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN});
         }
      }
      
      private function spinWheelHandler(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            §§push(this._data);
            if(_loc4_)
            {
               if(§§pop().numSpinTokens > 0)
               {
                  if(!(_loc5_ && _loc2_))
                  {
                     this.cityWheelProxy.lastCollectedRewards = null;
                     if(!_loc5_)
                     {
                        facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_CITY_WHEEL_SPIN);
                        if(_loc5_)
                        {
                        }
                     }
                     §§push(this._data);
                     if(_loc4_)
                     {
                     }
                     addr87:
                     var _loc2_:* = §§pop();
                     §§push(_loc2_.numBuffTokens);
                     if(_loc4_)
                     {
                        §§push(§§pop() - 1);
                     }
                     var _loc3_:* = §§pop();
                     if(_loc4_ || Boolean(this))
                     {
                        _loc2_.numBuffTokens = _loc3_;
                     }
                  }
               }
               §§goto(addr106);
            }
            _loc2_ = §§pop();
            §§push(_loc2_.numSpinTokens);
            if(_loc4_ || _loc2_)
            {
               §§push(§§pop() - 1);
            }
            _loc3_ = §§pop();
            if(!_loc5_)
            {
               _loc2_.numSpinTokens = _loc3_;
            }
            if(_loc5_ && Boolean(param1))
            {
            }
            addr106:
            return;
         }
         §§goto(addr87);
         §§push(this._data);
      }
      
      private function get component() : CityWheelTab
      {
         return this._component;
      }
      
      private function get cityWheelProxy() : CityWheelProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._cWP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     this._cWP = facade.retrieveProxy(CityWheelProxy.NAME) as CityWheelProxy;
                  }
               }
            }
            §§goto(addr44);
         }
         addr44:
         this._cWP;
         return §§pop();
      }
      
      private function get featuredEventProxy() : FeaturedEventProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._fEP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._fEP);
            }
            return §§pop();
         }
         this._fEP = facade.retrieveProxy(FeaturedEventProxy.NAME) as FeaturedEventProxy;
         §§goto(addr43);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._gcP);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr59:
               §§push(this._gcP);
            }
            return §§pop();
         }
         this._gcP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr59);
      }
      
      private function get soundProxy() : SoundProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._sP);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this._sP = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._sP;
         return §§pop();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.CITY_WHEEL_DATA_CHANGED,ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.CITY_WHEEL_REWARD_READY,ApplicationNotificationConstants.EVENTS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(param1))
         {
            §§push(ApplicationNotificationConstants.CITY_WHEEL_REWARD_READY);
            if(_loc3_ || _loc3_)
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.CITY_WHEEL_DATA_CHANGED);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr143:
                     if(§§pop() !== _loc2_)
                     {
                        §§push(4);
                     }
                  }
                  §§goto(addr153);
                  if(_loc3_)
                  {
                     addr148:
                  }
                  §§goto(addr153);
               }
               addr134:
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     addr137:
                     §§push(2);
                     if(!_loc3_)
                     {
                        §§goto(addr148);
                     }
                  }
                  §§goto(addr153);
               }
               else
               {
                  §§goto(addr143);
                  §§push(ApplicationNotificationConstants.EVENTS_CHANGED);
               }
               §§goto(addr145);
            }
            §§push(_loc2_);
            if(_loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(1);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr137);
                  }
                  §§goto(addr148);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                  if(_loc3_)
                  {
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        §§goto(addr134);
                     }
                  }
                  §§goto(addr143);
               }
            }
            §§goto(addr143);
         }
         §§push(0);
         if(_loc4_ && Boolean(_loc2_))
         {
         }
         addr153:
         switch(§§pop())
         {
            case 0:
               this.component.setDrawnRewardsAndBuff(this.cityWheelProxy.drawnRewards,this.cityWheelProxy.drawnBuff);
               if(!(_loc4_ && Boolean(param1)))
               {
                  break;
               }
               addr41:
               break;
            case 1:
            case 2:
               this.setComponentData();
               if(_loc3_)
               {
                  this.closeLayer();
                  if(_loc4_)
                  {
                     addr52:
                     break;
                  }
               }
               §§goto(addr41);
            case 3:
               this.closeLayer();
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr52);
               }
         }
      }
      
      private function closeLayer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(!this.featuredEventProxy.cityWheelRunning)
            {
               if(_loc2_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,FeaturedEventLayerMediator.NAME);
               }
            }
         }
      }
      
      private function handlePlayRewardSound(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.soundProxy.playCityWheelRewardSound();
         }
      }
      
      private function handlePlaySpinSoundMain(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.soundProxy.playCityWheelSpinSoundMain();
         }
      }
      
      private function handlePlayStopSoundMain(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(this.soundProxy);
            if(_loc3_)
            {
               §§pop().stopCityWheelSpinSoundMain();
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr43);
            }
            §§goto(addr42);
         }
         addr42:
         §§pop().playCityWheelStopSoundMain();
         addr43:
         this.soundProxy;
      }
      
      private function handlePlaySpinSoundBuff(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.soundProxy.playCityWheelSpinSoundBuff();
         }
      }
      
      private function handlePlayStopSoundBuff(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(this.soundProxy);
            if(_loc3_)
            {
               §§pop().stopCityWheelSpinSoundBuff();
               if(_loc3_)
               {
               }
               §§goto(addr31);
            }
            §§goto(addr30);
         }
         addr30:
         §§pop().playCityWheelStopSoundBuff();
         addr31:
         this.soundProxy;
      }
      
      private function handlePlaySelectMainSound(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.soundProxy.playCityWheelMainSelected();
         }
      }
      
      private function handlePlaySelectBuffSound(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.soundProxy.playCityWheelBuffSelected();
         }
      }
      
      private function showLockedUiInfoLayer(param1:Event) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:* = "";
         var _loc3_:* = "";
         var _loc4_:* = 0;
         var _loc7_:* = param1.type;
         if(_loc9_ || Boolean(param1))
         {
            §§push(CityWheelTab.SHOW_INFOLAYER_NO_SPIN);
            if(_loc9_ || Boolean(_loc3_))
            {
               if(§§pop() === _loc7_)
               {
                  if(_loc9_)
                  {
                     §§push(0);
                     if(_loc8_)
                     {
                        addr226:
                     }
                  }
                  else
                  {
                     addr223:
                     §§push(1);
                     if(!_loc8_)
                     {
                        §§goto(addr226);
                     }
                  }
               }
               else
               {
                  §§push(CityWheelTab.SHOW_INFOLAYER_NO_BUFF);
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     if(§§pop() === _loc7_)
                     {
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           §§goto(addr223);
                        }
                     }
                     else
                     {
                        §§push(CityWheelTab.SHOW_INFOLAYER_BUFF_LOCKED);
                     }
                  }
               }
               §§goto(addr244);
            }
            if(§§pop() !== _loc7_)
            {
               §§push(3);
            }
            §§goto(addr244);
         }
         §§push(2);
         if(_loc8_ && Boolean(param1))
         {
         }
         addr244:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.mainWheel.status.inActive"));
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(_loc9_ || Boolean(_loc2_))
                     {
                        _loc2_ = §§pop();
                        if(!(_loc8_ && Boolean(this)))
                        {
                           §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.flavour.noSpin"));
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(!(_loc9_ || Boolean(this)))
                              {
                                 addr112:
                                 §§push(§§pop());
                                 if(_loc8_)
                                 {
                                    addr172:
                                    _loc3_ = §§pop();
                                    addr171:
                                    if(!_loc8_)
                                    {
                                       addr175:
                                    }
                                    break loop0;
                                 }
                              }
                              addr123:
                              break loop0;
                           }
                           addr115:
                           _loc3_ = §§pop();
                           if(_loc9_ || Boolean(_loc2_))
                           {
                              §§goto(addr123);
                           }
                           break loop0;
                        }
                        addr71:
                        break loop0;
                     }
                     break;
                  }
                  _loc3_ = §§pop();
                  if(!_loc8_)
                  {
                     §§goto(addr71);
                  }
                  else
                  {
                     §§goto(addr123);
                  }
               case 1:
                  §§push(1);
                  if(_loc9_)
                  {
                     _loc4_ = §§pop();
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.buffWheel.status.inActive"));
                        if(_loc9_ || Boolean(_loc2_))
                        {
                           §§push(§§pop());
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              _loc2_ = §§pop();
                              if(_loc9_)
                              {
                                 §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.flavour.noBuff"));
                                 if(_loc9_)
                                 {
                                 }
                                 §§goto(addr115);
                              }
                              §§goto(addr171);
                           }
                           §§goto(addr112);
                        }
                        addr152:
                        _loc2_ = §§pop();
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.flavour.noSpin"));
                           if(!(_loc8_ && Boolean(param1)))
                           {
                              §§goto(addr171);
                           }
                           §§goto(addr172);
                        }
                        break loop0;
                     }
                     addr143:
                     §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.buffWheel.status.locked"));
                     if(!_loc8_)
                     {
                        break;
                     }
                     §§goto(addr172);
                  }
                  else
                  {
                     addr133:
                     _loc4_ = §§pop();
                     if(!_loc8_)
                     {
                        §§goto(addr143);
                     }
                  }
                  §§goto(addr175);
               case 2:
                  §§push(1);
                  if(!(_loc9_ || Boolean(_loc2_)))
                  {
                     continue;
                  }
                  §§goto(addr133);
            }
            §§push(§§pop());
            if(!_loc8_)
            {
               §§goto(addr152);
            }
            §§goto(addr172);
         }
         var _loc5_:Point = this.component.wheelMain.localToGlobal(new Point());
         _loc5_.x += this.component.wheelMain.width / 2;
         var _loc6_:SimpleTextUiInfolayerContentVo = new SimpleTextUiInfolayerContentVo(_loc4_,_loc5_,_loc3_,_loc2_);
         _loc6_.width = 230;
         if(!_loc8_)
         {
            sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc6_,NAME);
         }
      }
      
      private function hideLockedUiInfoLayer(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
   }
}

