package net.bigpoint.cityrama.view.settingsbar.ui.dev
{
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.controller.dev.DevMacroCommand;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.cityWheel.CityWheelProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.CityWheelRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ResourceDTO;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class QMConsoleMediator extends Mediator
   {
      public static const NAME:String = "QMConsoleMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || QMConsoleMediator)
      {
         NAME = "QMConsoleMediator";
      }
      
      private var _resourceSnapshot:Dictionary;
      
      private var _sniffWheel:Boolean;
      
      private var _citywheelProxy:CityWheelProxy;
      
      private var _cityWheelRewards:Vector.<Vector.<CityWheelRewardDTO>>;
      
      private var _drawnBuffs:Vector.<ConfigCityWheelBuffDTO>;
      
      private var _numSpins:int;
      
      private var _tempLottery:Vector.<CityWheelRewardDTO>;
      
      private var _lotteryList:Vector.<Vector.<CityWheelRewardDTO>>;
      
      private var _lotteryValidList:Vector.<Boolean>;
      
      private var _compareBags:Boolean;
      
      private var _timemesure:Number = 0;
      
      private var _drawnSlots:Dictionary;
      
      private var _maxSpins:int;
      
      public function QMConsoleMediator(param1:String, param2:DisplayObject)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            this._resourceSnapshot = new Dictionary();
            if(_loc3_ || _loc3_)
            {
               this._cityWheelRewards = new Vector.<Vector.<CityWheelRewardDTO>>();
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr68);
            }
            this._drawnBuffs = new Vector.<ConfigCityWheelBuffDTO>(0);
            if(_loc3_ || _loc3_)
            {
               addr68:
               this._lotteryList = new Vector.<Vector.<CityWheelRewardDTO>>();
               if(_loc4_ && Boolean(this))
               {
               }
               §§goto(addr109);
            }
            addr98:
            this._drawnSlots = new Dictionary();
            if(!(_loc4_ && Boolean(this)))
            {
               addr109:
               super(param1,param2);
               return;
            }
            §§goto(addr68);
         }
         this._lotteryValidList = new Vector.<Boolean>();
         if(!_loc4_)
         {
            §§goto(addr98);
         }
         §§goto(addr68);
      }
      
      private static function cloneDict(param1:Dictionary) : Dictionary
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:Object = null;
         var _loc2_:Dictionary = new Dictionary();
         for(_loc3_ in param1)
         {
            if(_loc7_)
            {
               _loc2_[_loc3_] = param1[_loc3_];
            }
         }
         return _loc2_;
      }
      
      override public function onRegister() : void
      {
      }
      
      private function featureHandler(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:FeatureProxy = null;
         var _loc3_:* = param1.currentTarget;
         if(_loc5_ || Boolean(this))
         {
            §§goto(addr114);
         }
         §§push(0);
         if(_loc5_ || Boolean(param1))
         {
         }
         addr114:
         if(this.component.traceFeatureStats !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_ = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
               if(_loc5_)
               {
                  §§push(this.component);
                  if(!_loc4_)
                  {
                     addr75:
                     §§push("CITYWHEEL ");
                     if(!_loc4_)
                     {
                        §§push(_loc2_.isFeatureEnabled(ServerFeatureConstants.CITYWHEEL));
                        if(_loc5_)
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc5_)
                           {
                              §§pop().trace(§§pop());
                              if(_loc4_ && Boolean(this))
                              {
                              }
                              addr76:
                              break;
                           }
                           addr70:
                           §§push(_loc2_.isFeatureEnabled(ServerFeatureConstants.COASTAL_PLAYFIELD_SWITCH));
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().trace(§§pop());
                     §§goto(addr76);
                  }
                  addr62:
                  §§push("COASTAL_PLAYFIELD_SWITCH ");
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr70);
                  }
                  §§goto(addr75);
               }
               §§goto(addr62);
               §§push(this.component);
         }
      }
      
      private function macroHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.currentTarget;
         if(_loc4_ || _loc3_)
         {
            §§push(this.component);
            if(_loc4_)
            {
               if(§§pop().cleanBoulder === _loc2_)
               {
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(0);
                     if(_loc4_ || _loc3_)
                     {
                     }
                  }
                  else
                  {
                     addr164:
                     §§push(2);
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
                  addr211:
               }
               else
               {
                  §§push(this.component);
                  if(_loc4_ || _loc3_)
                  {
                     if(§§pop().constructAll === _loc2_)
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(1);
                           if(!(_loc4_ || Boolean(param1)))
                           {
                              §§goto(addr211);
                           }
                        }
                     }
                     else
                     {
                        §§push(this.component);
                        if(_loc4_)
                        {
                           if(§§pop().inagurateAll === _loc2_)
                           {
                              if(!(_loc3_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr164);
                              }
                           }
                           else
                           {
                              §§push(this.component);
                              if(_loc4_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr205:
                  if(§§pop().unlockAllExpansions === _loc2_)
                  {
                     addr208:
                     §§push(4);
                     if(_loc4_)
                     {
                        §§goto(addr211);
                     }
                  }
                  else
                  {
                     §§push(5);
                  }
               }
               §§goto(addr216);
            }
            if(§§pop().repairAll === _loc2_)
            {
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr216);
            }
            else
            {
               §§goto(addr205);
               §§push(this.component);
            }
            §§goto(addr208);
         }
         §§push(3);
         if(_loc4_ || Boolean(_loc2_))
         {
         }
         addr216:
         switch(§§pop())
         {
            case 0:
               sendNotification(ApplicationNotificationConstants.DEV_MACRO,DevMacroCommand.DELETE_ALL_BOULDER);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  break;
               }
               addr69:
               break;
            case 1:
               sendNotification(ApplicationNotificationConstants.DEV_MACRO,DevMacroCommand.INSTANT_BUILD_ALL);
               if(_loc3_)
               {
               }
               break;
            case 2:
               sendNotification(ApplicationNotificationConstants.DEV_MACRO,DevMacroCommand.INAGURATE_ALL);
               if(_loc4_ || Boolean(this))
               {
                  break;
               }
               addr79:
               break;
            case 3:
               sendNotification(ApplicationNotificationConstants.DEV_MACRO,DevMacroCommand.REPAIR_ALL);
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr69);
               }
               else
               {
                  §§goto(addr79);
               }
            case 4:
               sendNotification(ApplicationNotificationConstants.DEV_MACRO,DevMacroCommand.UNLOCK_ALL_EXPANSIONS);
               if(!_loc3_)
               {
                  §§goto(addr79);
               }
         }
      }
      
      private function handleKeyboardDown(param1:KeyboardEvent) : void
      {
      }
      
      private function resourceDivHandler(param1:MouseEvent) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ResourceDTO = null;
         var _loc2_:PlayerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         if(_loc6_)
         {
            §§push(this.component);
            if(_loc6_)
            {
               if(§§pop().divResourceButton.selected)
               {
                  if(_loc6_)
                  {
                  }
                  addr60:
                  §§push(this.component);
               }
               else
               {
                  var _loc4_:int = 0;
                  var _loc5_:* = this._resourceSnapshot;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc5_,_loc4_));
                     if(_loc6_)
                     {
                        if(§§pop())
                        {
                           _loc3_ = §§nextvalue(_loc4_,_loc5_);
                           if(!_loc7_)
                           {
                              §§push(this.component);
                              §§push(_loc2_.player.resources[_loc3_.configId].amount - _loc3_.amount + " ");
                              if(!_loc7_)
                              {
                                 §§push(§§pop() + _loc3_.config.type);
                              }
                              §§pop().trace(§§pop());
                           }
                           continue;
                        }
                        if(_loc6_ || Boolean(this))
                        {
                           if(!(_loc7_ && Boolean(_loc2_)))
                           {
                              if(_loc6_ || Boolean(param1))
                              {
                                 _loc4_ = 0;
                                 if(_loc7_)
                                 {
                                 }
                                 addr192:
                                 if(_loc7_)
                                 {
                                 }
                              }
                              this._resourceSnapshot = new Dictionary();
                           }
                           _loc5_ = _loc2_.player.resources;
                           while(true)
                           {
                              §§push(§§hasnext(_loc5_,_loc4_));
                              break loop0;
                           }
                        }
                        §§goto(addr192);
                     }
                     break;
                  }
                  while(true)
                  {
                     if(§§pop())
                     {
                        _loc3_ = §§nextvalue(_loc4_,_loc5_);
                        if(_loc6_)
                        {
                           if(this._resourceSnapshot[_loc3_.config.id] == null)
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§push(this.component);
                                 §§push(_loc3_.amount.toString() + " ");
                                 if(_loc6_)
                                 {
                                    §§push(§§pop() + _loc3_.config.type);
                                 }
                                 §§pop().trace(§§pop());
                              }
                           }
                        }
                        continue;
                     }
                     §§goto(addr191);
                  }
               }
               §§goto(addr199);
            }
            §§pop().trace("Snapshot Taken");
            §§goto(addr64);
         }
         this._resourceSnapshot = new Dictionary();
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            this._resourceSnapshot = cloneDict(_loc2_.player.resources);
            if(_loc7_ && Boolean(this))
            {
            }
            addr64:
            addr199:
            return;
         }
         §§goto(addr60);
      }
      
      private function get component() : QMConsole
      {
         return super.getViewComponent() as QMConsole;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
      
      private function handleWheelSniffer(param1:MouseEvent) : void
      {
      }
      
      private function manageTokens() : void
      {
      }
      
      private function printWheelResult() : void
      {
      }
      
      private function traceWheelResults(param1:Vector.<Vector.<CityWheelRewardDTO>>, param2:Boolean, param3:Vector.<ConfigCityWheelBuffDTO> = null) : void
      {
         var _loc22_:Boolean = true;
         var _loc23_:Boolean = false;
         var _loc10_:Vector.<CityWheelRewardDTO> = null;
         var _loc11_:* = undefined;
         var _loc12_:int = 0;
         var _loc13_:Number = NaN;
         var _loc14_:CityWheelRewardDTO = null;
         var _loc15_:* = 0;
         var _loc16_:ConfigCityWheelBuffDTO = null;
         var _loc4_:Dictionary = new Dictionary();
         var _loc5_:Dictionary = new Dictionary();
         var _loc6_:Dictionary = new Dictionary();
         var _loc7_:Dictionary = new Dictionary();
         var _loc8_:Dictionary = new Dictionary();
         var _loc9_:ConfigDTO = (facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy).config;
         var _loc17_:* = 0;
         var _loc18_:* = param1;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc18_,_loc17_));
            if(!(_loc23_ && Boolean(param3)))
            {
               if(§§pop())
               {
                  _loc10_ = §§nextvalue(_loc17_,_loc18_);
                  if(_loc22_ || param2)
                  {
                     var _loc19_:* = 0;
                     if(!_loc23_)
                     {
                        for each(_loc14_ in _loc10_)
                        {
                           if(_loc22_)
                           {
                              if(param2)
                              {
                                 addr246:
                                 if(_loc22_ || Boolean(this))
                                 {
                                    §§push(int(_loc14_.outputAmount));
                                    if(!_loc23_)
                                    {
                                       addr113:
                                       §§push(§§pop());
                                    }
                                 }
                                 if(_loc14_.resourceConfig)
                                 {
                                    if(_loc22_ || Boolean(param3))
                                    {
                                       addr265:
                                       if(!_loc7_[_loc14_.resourceConfig.id])
                                       {
                                          _loc7_[_loc14_.resourceConfig.id] = _loc15_;
                                          continue;
                                       }
                                       if(_loc23_ && Boolean(this))
                                       {
                                          continue;
                                       }
                                    }
                                    addr278:
                                    _loc7_[_loc14_.resourceConfig.id] += _loc15_;
                                    if(_loc22_)
                                    {
                                       addr292:
                                    }
                                 }
                                 continue;
                              }
                              §§push(1);
                              if(!_loc23_)
                              {
                                 §§goto(addr113);
                              }
                              _loc15_ = §§pop();
                              if(_loc22_ || Boolean(param3))
                              {
                                 if(_loc14_.goodConfig)
                                 {
                                    if(!_loc23_)
                                    {
                                       if(_loc4_[_loc14_.goodConfig.id])
                                       {
                                          if(!(_loc23_ && Boolean(param3)))
                                          {
                                             _loc4_[_loc14_.goodConfig.id] += _loc15_;
                                             if(_loc22_ || Boolean(param1))
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          _loc4_[_loc14_.goodConfig.id] = _loc15_;
                                          if(_loc23_)
                                          {
                                          }
                                       }
                                       §§goto(addr246);
                                    }
                                    §§goto(addr278);
                                 }
                                 if(_loc14_.improvementConfig)
                                 {
                                    if(!_loc23_)
                                    {
                                       if(_loc5_[_loc14_.improvementConfig.id])
                                       {
                                          if(_loc23_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          _loc5_[_loc14_.improvementConfig.id] = _loc15_;
                                          if(_loc22_ || Boolean(this))
                                          {
                                          }
                                       }
                                       §§goto(addr265);
                                    }
                                 }
                                 addr214:
                                 if(_loc14_.playfieldItemConfig)
                                 {
                                    if(!(_loc23_ && Boolean(param1)))
                                    {
                                       if(_loc6_[_loc14_.playfieldItemConfig.id])
                                       {
                                          if(_loc22_)
                                          {
                                             _loc6_[_loc14_.playfieldItemConfig.id] += _loc15_;
                                             if(_loc23_)
                                             {
                                             }
                                             §§goto(addr278);
                                          }
                                       }
                                       else
                                       {
                                          _loc6_[_loc14_.playfieldItemConfig.id] = _loc15_;
                                          if(_loc22_)
                                          {
                                          }
                                       }
                                       §§goto(addr265);
                                    }
                                 }
                                 §§goto(addr246);
                              }
                              §§goto(addr292);
                           }
                           _loc5_[_loc14_.improvementConfig.id] += _loc15_;
                           if(!(_loc23_ && Boolean(this)))
                           {
                              §§goto(addr214);
                           }
                           §§goto(addr278);
                        }
                     }
                  }
                  continue;
               }
               if(_loc22_)
               {
                  if(!_loc23_)
                  {
                     if(!(_loc23_ && Boolean(param1)))
                     {
                        if(param3 != null)
                        {
                           if(_loc23_)
                           {
                           }
                           addr625:
                           §§push(0);
                           if(!_loc23_)
                           {
                              addr628:
                              _loc17_ = §§pop();
                              if(!(_loc23_ && Boolean(param1)))
                              {
                                 _loc18_ = _loc6_;
                                 addr784:
                                 loop2:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc18_,_loc17_));
                                    if(!_loc23_)
                                    {
                                       while(true)
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc22_ || param2)
                                             {
                                                addr713:
                                                if(_loc22_)
                                                {
                                                }
                                                _loc18_ = _loc8_;
                                                loop3:
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc18_,_loc17_));
                                                   addr886:
                                                   while(true)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         break loop3;
                                                      }
                                                      _loc11_ = §§nextname(_loc17_,_loc18_);
                                                      if(!_loc23_)
                                                      {
                                                         _loc13_ = Number(_loc11_);
                                                         if(_loc23_ && param2)
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      _loc12_ = int(_loc8_[_loc11_]);
                                                      if(!_loc23_)
                                                      {
                                                         §§push(this.component);
                                                         §§push(_loc12_ + " , ");
                                                         if(_loc22_)
                                                         {
                                                            §§push(LocaUtils);
                                                            §§push("rcl.booklayer.cityWheel");
                                                            §§push("rcl.booklayer.cityWheel.buff.name.capital.");
                                                            if(!(_loc23_ && Boolean(this)))
                                                            {
                                                               §§push(§§pop() + _loc13_);
                                                            }
                                                            §§push(§§pop() + §§pop().getString(§§pop(),§§pop()));
                                                         }
                                                         §§pop().trace(§§pop());
                                                      }
                                                      continue loop3;
                                                   }
                                                }
                                             }
                                             addr889:
                                             return;
                                             addr887:
                                             addr888:
                                          }
                                          _loc11_ = §§nextname(_loc17_,_loc18_);
                                          if(_loc22_)
                                          {
                                             _loc13_ = Number(_loc11_);
                                             if(_loc22_ || param2)
                                             {
                                                _loc12_ = int(_loc6_[_loc11_]);
                                                if(!_loc22_)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(this.component);
                                             §§push(_loc12_ + " , ");
                                             if(_loc22_ || param2)
                                             {
                                                §§push(LocaUtils);
                                                §§push("rcl.playfielditems.name");
                                                §§push("rcl.playfielditems.name.");
                                                if(!(_loc23_ && Boolean(param3)))
                                                {
                                                   §§push(§§pop() + ConfigPlayfieldItemDTO(_loc9_.items[_loc13_]).localeId);
                                                }
                                                §§push(§§pop() + §§pop().getString(§§pop(),§§pop()));
                                             }
                                             §§pop().trace(§§pop());
                                          }
                                          continue loop2;
                                       }
                                       addr705:
                                    }
                                    break;
                                 }
                                 loop4:
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc23_)
                                       {
                                       }
                                       §§goto(addr887);
                                    }
                                    else
                                    {
                                       _loc11_ = §§nextname(_loc17_,_loc18_);
                                       if(_loc22_)
                                       {
                                          _loc13_ = Number(_loc11_);
                                          if(!(_loc23_ && Boolean(param1)))
                                          {
                                             _loc12_ = int(_loc7_[_loc11_]);
                                             if(_loc23_ && Boolean(param1))
                                             {
                                             }
                                          }
                                          §§push(this.component);
                                          §§push(_loc12_ + " , ");
                                          if(!_loc23_)
                                          {
                                             §§push(§§pop() + _loc9_.resourceStrings[_loc13_]);
                                          }
                                          §§pop().trace(§§pop());
                                       }
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc18_,_loc17_));
                                          if(!(_loc22_ || Boolean(param3)))
                                          {
                                             break loop4;
                                          }
                                          continue loop4;
                                       }
                                       addr776:
                                    }
                                 }
                                 §§goto(addr886);
                                 addr784:
                              }
                              addr725:
                              _loc18_ = _loc7_;
                              §§goto(addr776);
                           }
                           addr722:
                           _loc17_ = §§pop();
                           if(!_loc23_)
                           {
                              §§goto(addr725);
                           }
                           §§goto(addr888);
                        }
                        addr414:
                        §§push(0);
                        if(!_loc23_)
                        {
                           addr417:
                           _loc17_ = §§pop();
                           if(!_loc23_)
                           {
                              _loc18_ = _loc4_;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc18_,_loc17_));
                                 if(_loc22_ || param2)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc23_)
                                       {
                                          addr504:
                                          if(_loc22_ || Boolean(param3))
                                          {
                                             if(!_loc23_)
                                             {
                                                §§push(0);
                                                if(!(_loc23_ && param2))
                                                {
                                                   _loc17_ = §§pop();
                                                   if(!(_loc23_ && Boolean(param1)))
                                                   {
                                                      addr531:
                                                      _loc18_ = _loc5_;
                                                      while(true)
                                                      {
                                                         §§push(§§hasnext(_loc18_,_loc17_));
                                                         if(!_loc23_)
                                                         {
                                                            break loop0;
                                                         }
                                                         §§goto(addr784);
                                                      }
                                                      addr613:
                                                   }
                                                }
                                                §§goto(addr628);
                                             }
                                             addr719:
                                             §§push(0);
                                             if(!_loc23_)
                                             {
                                                §§goto(addr722);
                                             }
                                          }
                                       }
                                       §§goto(addr713);
                                    }
                                    else
                                    {
                                       _loc11_ = §§nextname(_loc17_,_loc18_);
                                       if(_loc22_)
                                       {
                                          _loc13_ = Number(_loc11_);
                                          if(_loc23_)
                                          {
                                          }
                                          addr460:
                                          §§push(this.component);
                                          §§push(_loc12_ + " , ");
                                          if(!(_loc23_ && param2))
                                          {
                                             §§push(LocaUtils);
                                             §§push("rcl.goods.goodname");
                                             §§push("rcl.goods.goodname.");
                                             if(_loc22_ || Boolean(this))
                                             {
                                                §§push(§§pop() + ConfigGoodDTO(_loc9_.goods[_loc13_]).localeId);
                                             }
                                             §§push(§§pop() + §§pop().getString(§§pop(),§§pop()));
                                          }
                                          §§pop().trace(§§pop());
                                          continue;
                                       }
                                       _loc12_ = int(_loc4_[_loc11_]);
                                       if(!(_loc22_ || Boolean(param1)))
                                       {
                                          continue;
                                       }
                                       §§goto(addr460);
                                    }
                                 }
                                 break;
                              }
                              §§goto(addr705);
                           }
                           §§goto(addr887);
                        }
                        _loc17_ = §§pop();
                        if(!(_loc23_ && Boolean(param1)))
                        {
                           §§goto(addr713);
                        }
                        §§goto(addr887);
                     }
                     §§push(0);
                     if(_loc22_ || param2)
                     {
                        _loc17_ = §§pop();
                        if(_loc22_)
                        {
                           _loc18_ = param3;
                           while(true)
                           {
                              §§push(§§hasnext(_loc18_,_loc17_));
                              if(_loc22_ || Boolean(param1))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc22_)
                                    {
                                       if(!_loc23_)
                                       {
                                          if(_loc22_)
                                          {
                                             §§goto(addr414);
                                          }
                                          §§goto(addr625);
                                       }
                                       §§goto(addr531);
                                    }
                                    §§goto(addr504);
                                 }
                                 else
                                 {
                                    _loc16_ = §§nextvalue(_loc17_,_loc18_);
                                    if(!(_loc23_ && Boolean(this)))
                                    {
                                       if(_loc8_[_loc16_.localeId])
                                       {
                                          if(_loc22_)
                                          {
                                          }
                                          addr391:
                                       }
                                       else
                                       {
                                          _loc8_[_loc16_.localeId] = 1;
                                       }
                                       continue;
                                    }
                                    _loc19_ = _loc8_;
                                    var _loc20_:*;
                                    var _loc21_:* = _loc19_[_loc20_ = _loc16_.localeId] + 1;
                                    if(_loc22_)
                                    {
                                       _loc19_[_loc20_] = _loc21_;
                                    }
                                    if(_loc23_ && Boolean(param3))
                                    {
                                       continue;
                                    }
                                    §§goto(addr391);
                                 }
                              }
                              §§goto(addr886);
                           }
                        }
                        addr795:
                        if(_loc22_ || Boolean(this))
                        {
                           if(param3 != null)
                           {
                              if(_loc22_)
                              {
                                 addr808:
                                 this.component.trace("drawn Buffs:");
                                 if(_loc22_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr889);
                        }
                        §§goto(addr414);
                        §§push(0);
                     }
                     §§goto(addr417);
                  }
                  addr716:
                  if(!_loc23_)
                  {
                     §§goto(addr719);
                  }
                  §§goto(addr808);
               }
               if(!(_loc23_ && Boolean(this)))
               {
                  §§goto(addr795);
               }
               §§goto(addr889);
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               if(!_loc23_)
               {
                  if(!_loc23_)
                  {
                     if(!_loc23_)
                     {
                        §§goto(addr625);
                     }
                     §§goto(addr795);
                  }
                  §§goto(addr716);
               }
               §§goto(addr787);
            }
            else
            {
               _loc11_ = §§nextname(_loc17_,_loc18_);
               if(!_loc23_)
               {
                  _loc13_ = Number(_loc11_);
                  if(_loc23_ && Boolean(param1))
                  {
                  }
                  §§goto(addr613);
               }
               _loc12_ = int(_loc5_[_loc11_]);
               if(_loc22_)
               {
                  §§push(this.component);
                  §§push(_loc12_ + " , ");
                  if(!_loc23_)
                  {
                     §§push(LocaUtils);
                     §§push("rcl.improvements.name");
                     §§push("rcl.improvements.name.");
                     if(!_loc23_)
                     {
                        §§push(§§pop() + ConfigImprovementDTO(_loc9_.improvements[_loc13_]).locaId);
                     }
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc22_ || Boolean(param1))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc22_ || Boolean(this))
                        {
                           §§push(§§pop() + " ");
                           if(!_loc23_)
                           {
                              §§push(ConfigImprovementDTO(_loc9_.improvements[_loc13_]).quality);
                           }
                        }
                     }
                     §§push(§§pop() + §§pop());
                  }
                  §§pop().trace(§§pop());
               }
               §§goto(addr531);
            }
         }
      }
   }
}

