package net.bigpoint.cityrama.view.newsscreen
{
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import mx.events.ItemClickEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedEventProxy;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedLayerTabProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.newsscreen.vo.NewsScreenSlideVo;
   import net.bigpoint.cityrama.view.newsscreen.vo.NewsscreenPopupVo;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class NewsScreenMediator extends Mediator implements IDataReceiverMediator
   {
      public static const NAME:String = "NewsScreenMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || NewsScreenMediator)
      {
         NAME = "NewsScreenMediator";
      }
      
      private const WILDCARD_UID:String = "{ID}";
      
      private const WILDCARD_ULEVEL:String = "{LVL}";
      
      private const WILDCARD_PAYUSER:String = "{PAY}";
      
      private var _soundProxy:SoundProxy;
      
      private var _playfieldObjectProxy:PlayfieldObjectsProxy;
      
      private var _openedOnStartup:Boolean = false;
      
      private var _data:NewsscreenPopupVo;
      
      public function NewsScreenMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1 is NewsscreenPopupVo)
            {
               if(!_loc2_)
               {
                  this._data = param1 as NewsscreenPopupVo;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         this.component.setData(this._data);
         addr46:
      }
      
      private function get component() : NewsScreenPopup
      {
         return this.viewComponent as NewsScreenPopup;
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
            if(!_loc2_)
            {
               facade.sendNotification(ApplicationNotificationConstants.OPEN_UPSELL_OFFER_LAYER);
            }
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._soundProxy = SoundProxy(facade.retrieveProxy(SoundProxy.NAME));
            if(_loc1_ || _loc1_)
            {
               §§push(this.component);
               if(_loc1_)
               {
                  §§pop().addEventListener(Event.CLOSE,this.finalCall);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr85);
               }
               §§goto(addr52);
            }
            §§push(this.component);
            if(!_loc2_)
            {
               §§goto(addr52);
            }
            addr80:
            addr52:
            §§push(NewsScreenPopup.SHOW_FORUM);
            if(_loc1_ || _loc1_)
            {
               §§pop().addEventListener(§§pop(),this.onHandleForum);
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr85);
            }
            §§pop().addEventListener(§§pop(),this.onOpenLink);
            addr85:
            return;
            §§push(NewsScreenPopup.OPEN_LINK);
         }
         §§goto(addr80);
         §§push(this.component);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.component.removeEventListener(Event.CLOSE,this.finalCall);
            if(_loc2_)
            {
            }
            §§goto(addr57);
         }
         super.onRemove();
         if(!_loc2_)
         {
            if(this._openedOnStartup)
            {
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr57);
               }
            }
         }
         addr57:
         sendNotification(ApplicationNotificationConstants.CHECK_PLAYER_PAYMENTPACKS);
      }
      
      private function onHandleForum(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.OPEN_EXTERNAL_FORUM);
         }
      }
      
      private function onOpenLink(param1:ItemClickEvent) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:FeaturedEventProxy = null;
         var _loc6_:Array = null;
         var _loc7_:Object = null;
         var _loc8_:Number = NaN;
         var _loc9_:Object = null;
         var _loc2_:int = int(param1.index);
         if(!(_loc11_ && Boolean(_loc3_)))
         {
            §§push(this._data);
            if(!(_loc11_ && Boolean(param1)))
            {
               §§push(§§pop());
               if(_loc12_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(_loc12_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        addr139:
                        if(_loc12_ || Boolean(_loc2_))
                        {
                           §§pop();
                           if(!(_loc11_ && Boolean(param1)))
                           {
                              §§push(this._data);
                              if(!_loc11_)
                              {
                                 §§push(§§pop().slides.length > _loc2_);
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§push(§§pop());
                                    if(_loc11_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                           }
                           addr148:
                           §§push(this._data);
                           if(_loc12_ || Boolean(_loc2_))
                           {
                              §§push(§§pop().slides[_loc2_].type);
                              if(!_loc11_)
                              {
                                 _loc3_ = §§pop();
                                 §§goto(addr180);
                              }
                              §§goto(addr179);
                           }
                           addr179:
                           _loc4_ = §§pop();
                           addr180:
                           if(_loc12_ || Boolean(this))
                           {
                              §§push(this._data);
                           }
                           §§push(_loc3_);
                           loop0:
                           while(true)
                           {
                              var _loc10_:* = §§pop();
                              if(_loc12_ || Boolean(_loc2_))
                              {
                                 §§push(NewsScreenSlideVo.EXTERNAL_PARAM);
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§push(_loc10_);
                                    if(!(_loc11_ && Boolean(param1)))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc11_ && Boolean(_loc2_)))
                                          {
                                             §§push(0);
                                             if(_loc11_)
                                             {
                                                addr599:
                                             }
                                          }
                                          else
                                          {
                                             addr543:
                                             §§push(1);
                                             if(!(_loc12_ || Boolean(_loc2_)))
                                             {
                                                addr661:
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(NewsScreenSlideVo.EXTERNAL);
                                          if(_loc12_)
                                          {
                                             §§push(_loc10_);
                                             if(_loc11_ && Boolean(this))
                                             {
                                             }
                                             addr583:
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc12_ || Boolean(_loc3_))
                                                {
                                                   §§push(3);
                                                   if(!(_loc11_ && Boolean(_loc2_)))
                                                   {
                                                      §§goto(addr599);
                                                   }
                                                }
                                                else
                                                {
                                                   addr706:
                                                   §§push(8);
                                                   if(_loc12_ || Boolean(this))
                                                   {
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(NewsScreenSlideVo.PLAYFIELD_ITEM);
                                                if(_loc12_)
                                                {
                                                   §§push(_loc10_);
                                                   if(_loc12_ || Boolean(_loc2_))
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc12_ || Boolean(this))
                                                         {
                                                            addr620:
                                                            §§push(4);
                                                            if(!_loc12_)
                                                            {
                                                               §§goto(addr661);
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(NewsScreenSlideVo.CITY_TREASURY);
                                                         if(_loc12_ || Boolean(this))
                                                         {
                                                            addr633:
                                                            §§push(_loc10_);
                                                            if(!_loc11_)
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(!_loc11_)
                                                                  {
                                                                     §§push(5);
                                                                     if(!(_loc12_ || Boolean(param1)))
                                                                     {
                                                                        addr695:
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr706);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(NewsScreenSlideVo.GOOD);
                                                                  if(_loc12_)
                                                                  {
                                                                     §§push(_loc10_);
                                                                     if(_loc12_)
                                                                     {
                                                                     }
                                                                     addr725:
                                                                     if(§§pop() !== §§pop())
                                                                     {
                                                                        §§push(10);
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            addr679:
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!(_loc11_ && Boolean(this)))
                                                               {
                                                                  §§push(7);
                                                                  if(!(_loc11_ && Boolean(param1)))
                                                                  {
                                                                     §§goto(addr695);
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(NewsScreenSlideVo.CITY_WHEEL);
                                                               if(_loc12_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         addr724:
                                                         §§goto(addr725);
                                                         §§push(_loc10_);
                                                      }
                                                   }
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc11_)
                                                      {
                                                         §§push(6);
                                                         if(_loc12_)
                                                         {
                                                            §§goto(addr661);
                                                         }
                                                         else
                                                         {
                                                            addr734:
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(NewsScreenSlideVo.EVENT_SQUARE);
                                                      if(_loc12_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                      §§goto(addr724);
                                                   }
                                                }
                                                §§push(_loc10_);
                                                if(_loc12_ || Boolean(param1))
                                                {
                                                   §§goto(addr679);
                                                }
                                                addr703:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc12_)
                                                   {
                                                      §§goto(addr706);
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr724);
                                                   §§push(NewsScreenSlideVo.MYSTERY_BUILDING);
                                                }
                                             }
                                          }
                                          addr700:
                                          §§push(_loc10_);
                                          if(!_loc11_)
                                          {
                                             §§goto(addr703);
                                          }
                                          §§goto(addr725);
                                       }
                                       addr739:
                                       switch(§§pop())
                                       {
                                          case 0:
                                             §§push(this.replaceWildCards(_loc4_));
                                             if(!(_loc11_ && Boolean(this)))
                                             {
                                                §§push(§§pop());
                                                if(!_loc11_)
                                                {
                                                   _loc4_ = §§pop();
                                                   if(_loc12_)
                                                   {
                                                   }
                                                   break loop0;
                                                }
                                             }
                                             addr241:
                                             _loc6_ = §§pop().split(";");
                                             _loc7_ = {};
                                             if(!_loc11_)
                                             {
                                                if(_loc6_.length > 0)
                                                {
                                                   if(_loc12_)
                                                   {
                                                      _loc9_ = this.categoryStringToTabIndexAndCategoryIndex(_loc6_[0] as String);
                                                      if(_loc9_)
                                                      {
                                                         if(!_loc11_)
                                                         {
                                                            _loc7_.index = _loc9_.index;
                                                            if(_loc12_)
                                                            {
                                                               _loc7_.cat = _loc9_.cat;
                                                               if(_loc12_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                            }
                                                            addr292:
                                                            _loc7_.pack = int(_loc6_[1]);
                                                         }
                                                         if(_loc6_.length > 1)
                                                         {
                                                            if(!_loc11_)
                                                            {
                                                               §§goto(addr292);
                                                            }
                                                         }
                                                      }
                                                   }
                                                }
                                                sendNotification(ApplicationNotificationConstants.OPEN_CITY_TREASURY,_loc7_);
                                                if(_loc12_)
                                                {
                                                   break loop0;
                                                }
                                                addr320:
                                                sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"goodConfigId":_loc8_});
                                                if(!_loc12_)
                                                {
                                                   break;
                                                }
                                             }
                                             break loop0;
                                          case 1:
                                          case 2:
                                             sendNotification(ApplicationNotificationConstants.OPEN_EXTERNAL_LINK,_loc4_);
                                             if(_loc12_)
                                             {
                                                break loop0;
                                             }
                                          case 4:
                                             sendNotification(ApplicationNotificationConstants.OPEN_ITEM_IN_ARCHITECT_BOOK,Number(_loc4_));
                                             if(_loc12_ || Boolean(_loc3_))
                                             {
                                             }
                                             break loop0;
                                          case 3:
                                             throw new IllegalOperationError(this + " not yet implemented");
                                          case 5:
                                             §§push(_loc4_);
                                             if(_loc12_ || Boolean(this))
                                             {
                                                §§goto(addr241);
                                                break;
                                             }
                                             continue;
                                          case 6:
                                             _loc8_ = Number(_loc4_);
                                             if(_loc12_ || Boolean(this))
                                             {
                                                §§goto(addr320);
                                             }
                                             §§goto(addr241);
                                          case 7:
                                             §§push(this._playfieldObjectProxy);
                                             if(!(_loc11_ && Boolean(this)))
                                             {
                                                if(§§pop() == null)
                                                {
                                                   if(!_loc11_)
                                                   {
                                                      this._playfieldObjectProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                                                      if(_loc12_)
                                                      {
                                                      }
                                                      addr377:
                                                      break loop0;
                                                   }
                                                   break;
                                                }
                                                §§push(this._playfieldObjectProxy);
                                             }
                                             if(§§pop().getCitySquare() != null)
                                             {
                                                if(_loc12_ || Boolean(this))
                                                {
                                                   break;
                                                }
                                             }
                                             §§goto(addr377);
                                          case 8:
                                             _loc5_ = facade.retrieveProxy(FeaturedEventProxy.NAME) as FeaturedEventProxy;
                                             §§push(Boolean(_loc5_));
                                             if(_loc12_ || Boolean(param1))
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc11_ && Boolean(_loc3_)))
                                                   {
                                                      §§pop();
                                                      if(!(_loc11_ && Boolean(this)))
                                                      {
                                                         §§push(_loc5_.cityWheelRunning);
                                                         if(_loc11_ && Boolean(param1))
                                                         {
                                                         }
                                                      }
                                                      addr431:
                                                      sendNotification(ApplicationNotificationConstants.OPEN_FEATURED_LAYER,FeaturedLayerTabProxy.CITYWHEEL_TAB_INDEX);
                                                      break loop0;
                                                   }
                                                   §§push(§§pop());
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc12_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr431);
                                                }
                                             }
                                             §§goto(addr431);
                                          case 9:
                                             _loc5_ = facade.retrieveProxy(FeaturedEventProxy.NAME) as FeaturedEventProxy;
                                             §§push(Boolean(_loc5_));
                                             if(!_loc11_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc12_)
                                                   {
                                                      §§pop();
                                                      if(!_loc11_)
                                                      {
                                                         §§push(_loc5_.mysteryBuildingRunning);
                                                         if(_loc12_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      addr482:
                                                      break loop0;
                                                   }
                                                   §§push(§§pop());
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   sendNotification(ApplicationNotificationConstants.OPEN_FEATURED_LAYER,FeaturedLayerTabProxy.MYSTERY_TAB_INDEX);
                                                }
                                             }
                                             §§goto(addr482);
                                       }
                                       sendNotification(ApplicationNotificationConstants.CITYSQUARE_CLICKED);
                                       §§goto(addr377);
                                    }
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc11_ && Boolean(this)))
                                       {
                                          §§goto(addr543);
                                       }
                                       else
                                       {
                                          addr562:
                                          §§push(2);
                                          if(_loc11_ && Boolean(param1))
                                          {
                                             §§goto(addr695);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(NewsScreenSlideVo.EKOMI);
                                       if(!_loc11_)
                                       {
                                          §§push(_loc10_);
                                          if(_loc12_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(!_loc11_)
                                                {
                                                   §§goto(addr562);
                                                }
                                                else
                                                {
                                                   §§goto(addr620);
                                                }
                                             }
                                             else
                                             {
                                                §§push(NewsScreenSlideVo.PAYMENT);
                                                if(_loc11_ && Boolean(_loc2_))
                                                {
                                                }
                                                §§goto(addr700);
                                             }
                                          }
                                          §§goto(addr703);
                                       }
                                       §§goto(addr633);
                                    }
                                    §§goto(addr739);
                                 }
                                 §§push(_loc10_);
                                 if(!_loc11_)
                                 {
                                    §§goto(addr583);
                                 }
                                 §§goto(addr703);
                              }
                              §§push(9);
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr734);
                              }
                              §§goto(addr739);
                           }
                           this.finalCall();
                           return;
                           §§push(§§pop().slides[_loc2_].linkValue);
                        }
                        §§push(!§§pop());
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc12_ || Boolean(param1))
                     {
                        §§pop();
                        if(_loc12_ || Boolean(param1))
                        {
                        }
                        §§goto(addr180);
                     }
                  }
               }
               addr140:
               if(§§pop())
               {
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§goto(addr148);
                  }
               }
               §§goto(addr180);
            }
            addr132:
            §§push(§§pop().slides[_loc2_] == null);
            if(!_loc11_)
            {
               §§goto(addr139);
            }
            §§goto(addr140);
         }
         §§push(this._data);
         if(_loc12_)
         {
            §§goto(addr132);
         }
         §§goto(addr148);
      }
      
      private function categoryStringToTabIndexAndCategoryIndex(param1:String) : Object
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = 0;
         var _loc2_:Object = {};
         if(_loc5_ || Boolean(this))
         {
            _loc3_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc3_);
            if(!_loc4_)
            {
               if(§§pop() >= CityTreasuryProxy.resourceCategories.length)
               {
                  if(_loc5_)
                  {
                     §§push(0);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        _loc3_ = §§pop();
                        if(_loc5_)
                        {
                        }
                     }
                     loop1:
                     while(§§pop() < CityTreasuryProxy.specialCategories.length)
                     {
                        if(CityTreasuryProxy.specialCategories[_loc3_].indexOf(param1) != -1)
                        {
                           if(_loc5_)
                           {
                              while(true)
                              {
                                 _loc2_.index = CityTreasuryTabProxy.SPECIALS_TAB_INDEX;
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                           while(true)
                           {
                              _loc2_.cat = _loc3_;
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 return _loc2_;
                              }
                           }
                        }
                        while(true)
                        {
                           _loc3_++;
                           if(!(_loc5_ || Boolean(_loc2_)))
                           {
                              break loop1;
                           }
                           while(true)
                           {
                              continue loop1;
                           }
                        }
                     }
                  }
                  while(true)
                  {
                     §§push(_loc3_);
                     if(_loc5_ || Boolean(this))
                     {
                        if(§§pop() >= CityTreasuryProxy.goodCategories.length)
                        {
                           addr205:
                           if(_loc5_)
                           {
                           }
                           while(true)
                           {
                              §§push(_loc3_);
                              if(!_loc4_)
                              {
                                 break loop0;
                              }
                              break;
                           }
                           §§goto(addr273);
                           addr205:
                        }
                        else
                        {
                           if(CityTreasuryProxy.goodCategories[_loc3_].indexOf(param1) != -1)
                           {
                              if(!_loc4_)
                              {
                                 _loc2_.index = CityTreasuryTabProxy.GOODS_TAB_INDEX;
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    _loc2_.cat = _loc3_;
                                    if(!_loc4_)
                                    {
                                       return _loc2_;
                                    }
                                    §§goto(addr205);
                                 }
                              }
                              addr178:
                              _loc2_.cat = _loc3_;
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 return _loc2_;
                              }
                              §§goto(addr255);
                           }
                           else
                           {
                              _loc3_++;
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 continue;
                              }
                           }
                           while(true)
                           {
                              _loc3_++;
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr205);
                              }
                              break;
                           }
                           addr197:
                           §§push(0);
                           if(!_loc4_)
                           {
                              break;
                           }
                           §§goto(addr273);
                           addr197:
                        }
                        §§push(0);
                        if(!_loc4_)
                        {
                           _loc3_ = §§pop();
                           if(_loc5_)
                           {
                              §§goto(addr205);
                           }
                           §§goto(addr197);
                        }
                     }
                     break;
                  }
                  _loc3_ = §§pop();
                  if(!_loc4_)
                  {
                     §§goto(addr272);
                  }
                  §§goto(addr232);
                  addr140:
               }
               else if(CityTreasuryProxy.resourceCategories[_loc3_].indexOf(param1) != -1)
               {
                  if(_loc5_)
                  {
                     _loc2_.index = CityTreasuryTabProxy.CURRENCY_TAB_INDEX;
                     if(_loc5_ || Boolean(this))
                     {
                        _loc2_.cat = _loc3_;
                        if(!_loc4_)
                        {
                           return _loc2_;
                        }
                        §§goto(addr140);
                     }
                     §§goto(addr178);
                  }
                  §§goto(addr272);
               }
               else
               {
                  _loc3_++;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     continue;
                  }
               }
               §§goto(addr277);
            }
            break;
         }
         while(true)
         {
            if(§§pop() >= CityTreasuryProxy.starterPackCategories.length)
            {
               if(_loc5_)
               {
               }
               §§goto(addr272);
            }
            else
            {
               if(CityTreasuryProxy.starterPackCategories[_loc3_].indexOf(param1) != -1)
               {
                  if(!_loc4_)
                  {
                     _loc2_.index = CityTreasuryTabProxy.PACKS_TAB_INDEX;
                     if(_loc5_)
                     {
                        §§goto(addr178);
                     }
                     §§goto(addr255);
                  }
                  addr277:
                  return null;
               }
               §§goto(addr197);
            }
            §§goto(addr197);
         }
      }
      
      private function replaceWildCards(param1:String) : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(param1);
            if(!_loc2_)
            {
               §§push(this.WILDCARD_UID);
               if(!_loc2_)
               {
                  if(§§pop().indexOf(§§pop()) != -1)
                  {
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        §§push(param1);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(this.WILDCARD_UID);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push((facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy).player);
                              if(_loc3_ || Boolean(param1))
                              {
                                 §§push(§§pop().replace(§§pop(),§§pop().id.toString()));
                                 if(_loc3_)
                                 {
                                    param1 = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    addr97:
                                    §§push(param1);
                                    if(_loc3_ || Boolean(param1))
                                    {
                                       §§push(this.WILDCARD_ULEVEL);
                                       if(_loc3_)
                                       {
                                       }
                                       addr141:
                                       if(§§pop().indexOf(§§pop()) != -1)
                                       {
                                          if(_loc2_ && _loc2_)
                                          {
                                          }
                                       }
                                       addr186:
                                       §§push(param1);
                                    }
                                    param1 = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr186);
                                 }
                                 addr185:
                                 param1 = §§pop();
                                 §§goto(addr186);
                              }
                              addr175:
                              §§push(§§pop().replace(§§pop(),§§pop().premiumPlayer));
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr185);
                              }
                           }
                           addr92:
                           if(§§pop().indexOf(§§pop()) != -1)
                           {
                              if(!_loc2_)
                              {
                                 §§goto(addr97);
                              }
                           }
                        }
                        addr76:
                        §§push(this.WILDCARD_ULEVEL);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr92);
                        }
                     }
                     addr166:
                     §§push(param1);
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(this.WILDCARD_PAYUSER);
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           §§goto(addr141);
                        }
                        addr168:
                        §§goto(addr175);
                        §§push((facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy).player);
                     }
                     §§goto(addr168);
                     §§push(this.WILDCARD_PAYUSER);
                  }
                  §§push(param1);
                  if(_loc3_)
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr185);
               }
               §§push(§§pop().replace(§§pop(),(facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy).userLevel.toString()));
               if(!_loc2_)
               {
                  §§goto(addr97);
               }
            }
            return §§pop();
         }
         §§push(param1);
         if(_loc3_ || _loc3_)
         {
            §§goto(addr166);
         }
         §§goto(addr185);
      }
   }
}

