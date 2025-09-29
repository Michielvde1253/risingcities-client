package net.bigpoint.cityrama.controller.field
{
   import as3isolib.display.renderers.DefaultSceneLayoutRenderer;
   import as3isolib.display.scene.IsoScene;
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.init.preloader.PreloaderProgressSingleton;
   import net.bigpoint.cityrama.model.EventStreamProxy;
   import net.bigpoint.cityrama.model.baseView.emergency.EmergencyProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.PlaneProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BoulderVo;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.server.vo.server.GroundDTO;
   import net.bigpoint.cityrama.model.urbies.CitizensProxy;
   import net.bigpoint.cityrama.view.field.FieldMediator;
   import net.bigpoint.cityrama.view.field.SecurityGradeHeatMapMediator;
   import net.bigpoint.cityrama.view.field.ground.PlaneMediator;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldGenerateCommand extends SimpleCommand
   {
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _playfieldObjProxy:PlayfieldObjectsProxy;
      
      private var _eventStreamProxy:EventStreamProxy;
      
      private var _buildingList:Vector.<BuildingDTO>;
      
      private var _groundList:Vector.<GroundDTO>;
      
      private var _decorationList:Vector.<DecorationVo>;
      
      private var _boulderList:Vector.<BoulderVo>;
      
      private var _isoScene:IsoScene;
      
      private var _serverComProxy:ServerCommunicationProxy;
      
      private var _iterationSize:int;
      
      public function PlayfieldGenerateCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      private static function printPony() : void
      {
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc6_:BuildingDTO = null;
         var _loc7_:GroundDTO = null;
         var _loc8_:DecorationVo = null;
         var _loc9_:BoulderVo = null;
         if(!(_loc13_ && Boolean(param1)))
         {
            this._serverComProxy = facade.retrieveProxy(ServerCommunicationProxy.NAME) as ServerCommunicationProxy;
            if(_loc12_)
            {
               this._serverComProxy.startServerSpool();
               if(_loc12_)
               {
                  this._playfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
                  if(_loc13_)
                  {
                  }
               }
               addr96:
               var _loc2_:PlaneProxy = PlaneProxy(facade.retrieveProxy(PlaneProxy.NAME));
               if(_loc12_)
               {
                  _loc2_.resetModel();
                  if(_loc12_ || _loc3_)
                  {
                     this._playfieldObjProxy.resetModel();
                     if(!(_loc13_ && _loc3_))
                     {
                        PreloaderProgressSingleton.instance.setProgress(PreloaderProgressSingleton.STATE_POINTER_FIELD_BUILD_STARTED);
                        if(!(_loc13_ && Boolean(this)))
                        {
                           this._isoScene = new IsoScene();
                           if(_loc13_ && Boolean(param1))
                           {
                           }
                        }
                        addr190:
                        var _loc3_:PlaneMediator = new PlaneMediator(PlaneMediator.NAME,this._isoScene);
                        if(!(_loc13_ && Boolean(_loc3_)))
                        {
                           facade.registerMediator(_loc3_);
                        }
                        var _loc4_:FieldMediator = new FieldMediator(FieldMediator.NAME,this._isoScene);
                        if(_loc12_)
                        {
                           facade.registerMediator(_loc4_);
                        }
                        var _loc5_:SecurityGradeHeatMapMediator = new SecurityGradeHeatMapMediator(SecurityGradeHeatMapMediator.NAME,_loc4_.securityGradeHeatMapGroup);
                        if(_loc12_)
                        {
                           facade.registerMediator(_loc5_);
                           if(_loc12_ || Boolean(_loc2_))
                           {
                              this._buildingList = new Vector.<BuildingDTO>();
                              if(_loc12_ || Boolean(param1))
                              {
                                 this._groundList = new Vector.<GroundDTO>();
                                 if(_loc12_)
                                 {
                                 }
                                 addr283:
                                 var _loc10_:* = 0;
                                 var _loc11_:* = this._playfieldProxy.playfieldDTO.buildings;
                                 loop0:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc11_,_loc10_));
                                    if(!(_loc13_ && Boolean(_loc2_)))
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc13_ && Boolean(param1)))
                                          {
                                             if(!_loc13_)
                                             {
                                                if(_loc12_ || Boolean(param1))
                                                {
                                                   §§push(0);
                                                   if(_loc12_)
                                                   {
                                                      _loc10_ = §§pop();
                                                      if(!_loc13_)
                                                      {
                                                         §§push(this._playfieldProxy);
                                                         if(_loc12_)
                                                         {
                                                            §§push(§§pop().playfieldDTO);
                                                            if(_loc12_)
                                                            {
                                                               _loc11_ = §§pop().grounds;
                                                               while(true)
                                                               {
                                                                  §§push(§§hasnext(_loc11_,_loc10_));
                                                                  if(!(_loc13_ && Boolean(param1)))
                                                                  {
                                                                     break loop0;
                                                                  }
                                                                  break;
                                                               }
                                                               loop2:
                                                               while(true)
                                                               {
                                                                  if(!§§pop())
                                                                  {
                                                                     addr468:
                                                                     if(!_loc13_)
                                                                     {
                                                                        addr427:
                                                                        if(!_loc13_)
                                                                        {
                                                                           §§goto(addr430);
                                                                        }
                                                                        addr442:
                                                                        §§push(this._playfieldProxy);
                                                                     }
                                                                     §§goto(addr469);
                                                                  }
                                                                  else
                                                                  {
                                                                     _loc8_ = §§nextvalue(_loc10_,_loc11_);
                                                                     if(!_loc13_)
                                                                     {
                                                                        this._decorationList.push(_loc8_);
                                                                     }
                                                                     while(true)
                                                                     {
                                                                        §§push(§§hasnext(_loc11_,_loc10_));
                                                                        if(_loc13_)
                                                                        {
                                                                           break loop2;
                                                                        }
                                                                        continue loop2;
                                                                     }
                                                                     addr421:
                                                                  }
                                                               }
                                                               loop3:
                                                               while(§§pop())
                                                               {
                                                                  _loc9_ = §§nextvalue(_loc10_,_loc11_);
                                                                  if(_loc12_ || Boolean(param1))
                                                                  {
                                                                     this._boulderList.push(_loc9_);
                                                                  }
                                                                  while(true)
                                                                  {
                                                                     continue loop3;
                                                                  }
                                                               }
                                                               §§goto(addr468);
                                                               addr365:
                                                               addr424:
                                                            }
                                                            addr405:
                                                            _loc11_ = §§pop().decorations;
                                                            §§goto(addr421);
                                                         }
                                                         addr445:
                                                         _loc11_ = §§pop().playfieldDTO.boulders;
                                                         §§goto(addr466);
                                                      }
                                                   }
                                                   addr390:
                                                   _loc10_ = §§pop();
                                                   if(_loc13_)
                                                   {
                                                   }
                                                   §§goto(addr442);
                                                }
                                                sendNotification(ApplicationNotificationConstants.HORIZON_REDRAW,this._playfieldProxy.config.gfxId);
                                                if(_loc13_ && Boolean(_loc2_))
                                                {
                                                }
                                                §§goto(addr469);
                                             }
                                             §§push(this._playfieldProxy);
                                             if(!_loc13_)
                                             {
                                                §§push(§§pop().playfieldDTO);
                                                if(_loc12_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr405);
                                                }
                                             }
                                             §§goto(addr445);
                                          }
                                          if(_loc12_ || Boolean(this))
                                          {
                                             if(!_loc13_)
                                             {
                                                §§push(0);
                                                if(!_loc13_)
                                                {
                                                   §§goto(addr390);
                                                }
                                                §§goto(addr439);
                                             }
                                             §§goto(addr499);
                                          }
                                          addr430:
                                          if(!(_loc13_ && Boolean(param1)))
                                          {
                                             addr439:
                                             _loc10_ = 0;
                                             if(_loc13_)
                                             {
                                             }
                                             addr469:
                                             if(_loc12_)
                                             {
                                                sendNotification(ApplicationNotificationConstants.START_PLAYFIELD_LOADING_ANIMATION,{
                                                   "gfxId":this._playfieldProxy.playfieldDTO.config.gfxId,
                                                   "initial":true
                                                });
                                                if(_loc13_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             §§goto(addr532);
                                          }
                                          TweenMax.delayedCall(3,this.generateItems);
                                          if(_loc12_)
                                          {
                                             addr499:
                                             sendNotification(ApplicationNotificationConstants.CREATE_CLIENT_FIELD_OBJECTS);
                                             if(_loc13_ && Boolean(_loc3_))
                                             {
                                             }
                                             §§goto(addr532);
                                          }
                                       }
                                       _loc6_ = §§nextvalue(_loc10_,_loc11_);
                                       if(!_loc13_)
                                       {
                                          this._buildingList.push(_loc6_);
                                       }
                                       continue;
                                       addr532:
                                       this._iterationSize = 50;
                                       return;
                                    }
                                    break;
                                 }
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc12_)
                                       {
                                          §§goto(addr376);
                                       }
                                       §§goto(addr427);
                                    }
                                    else
                                    {
                                       _loc7_ = §§nextvalue(_loc10_,_loc11_);
                                       if(!(_loc13_ && Boolean(_loc2_)))
                                       {
                                          this._groundList.push(_loc7_);
                                       }
                                       §§goto(addr365);
                                    }
                                 }
                              }
                              this._decorationList = new Vector.<DecorationVo>();
                              if(_loc13_)
                              {
                              }
                              §§goto(addr283);
                           }
                        }
                        this._boulderList = new Vector.<BoulderVo>();
                        §§goto(addr283);
                     }
                     addr188:
                     this._isoScene.layoutEnabled = false;
                     addr186:
                     §§goto(addr190);
                  }
                  §§push(this._isoScene);
                  if(_loc12_ || Boolean(param1))
                  {
                     §§pop().container.visible = false;
                     if(_loc12_ || Boolean(param1))
                     {
                     }
                     §§goto(addr186);
                  }
                  addr176:
                  §§pop().layoutRenderer = new DefaultSceneLayoutRenderer();
                  if(!(_loc13_ && Boolean(_loc3_)))
                  {
                     §§goto(addr186);
                  }
                  §§goto(addr190);
               }
               §§push(this._isoScene);
               if(_loc12_ || Boolean(_loc3_))
               {
                  §§goto(addr176);
               }
               §§goto(addr188);
            }
            this._playfieldObjProxy = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME));
            if(_loc12_)
            {
               this._timerProxy = TimerProxy(facade.retrieveProxy(TimerProxy.NAME));
               if(_loc13_)
               {
               }
               §§goto(addr96);
            }
         }
         this._timerProxy.stopRenderTimer = true;
         if(!(_loc13_ && Boolean(_loc2_)))
         {
            this._eventStreamProxy = EventStreamProxy(facade.retrieveProxy(EventStreamProxy.NAME));
         }
         §§goto(addr96);
      }
      
      private function generateItems() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:int = 0;
         while(true)
         {
            if(_loc1_ < this._iterationSize)
            {
               _loc1_++;
               if(!_loc2_)
               {
                  if(this._buildingList.length)
                  {
                     if(_loc3_)
                     {
                        _loc1_++;
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(this._playfieldProxy);
                           if(_loc3_)
                           {
                              §§pop().generateBuildings(this._buildingList.pop());
                              if(_loc2_)
                              {
                              }
                              addr93:
                              §§push(this._playfieldProxy);
                              if(_loc3_)
                              {
                                 §§pop().generateDecorations(this._decorationList.pop());
                                 if(!(_loc3_ || _loc2_))
                                 {
                                    continue;
                                 }
                                 addr108:
                                 if(!this._boulderList.length)
                                 {
                                    continue;
                                 }
                                 if(!_loc2_)
                                 {
                                    _loc1_++;
                                    if(!_loc3_)
                                    {
                                       continue;
                                    }
                                    §§push(this._playfieldProxy);
                                    if(_loc3_ || _loc3_)
                                    {
                                       addr126:
                                       §§pop().generateBoulders(this._boulderList.pop());
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    §§pop().generateBoulders(this._boulderList.pop());
                                    addr163:
                                    if(_loc3_ || _loc3_)
                                    {
                                       addr181:
                                       if(this._boulderList.length)
                                       {
                                          if(!(_loc2_ && Boolean(_loc1_)))
                                          {
                                             §§push(this._playfieldProxy);
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                addr201:
                                                §§pop().generateBoulders(this._boulderList.pop());
                                                if(_loc2_)
                                                {
                                                }
                                                addr339:
                                                TweenMax.delayedCall(1 / 24,this.generateItems);
                                                if(_loc3_)
                                                {
                                                   addr348:
                                                }
                                             }
                                          }
                                       }
                                       if(!this._boulderList.length)
                                       {
                                          continue;
                                       }
                                       if(!(_loc2_ && Boolean(_loc1_)))
                                       {
                                          §§push(this._playfieldProxy);
                                       }
                                       else
                                       {
                                          addr272:
                                          §§push(Boolean(this._boulderList.length));
                                          if(!_loc2_)
                                          {
                                             addr278:
                                             §§push(§§pop());
                                             if(_loc3_)
                                             {
                                                addr303:
                                                if(!§§pop())
                                                {
                                                   if(!(_loc2_ && _loc3_))
                                                   {
                                                      addr289:
                                                      §§pop();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      addr320:
                                                      §§push(Boolean(this._buildingList.length));
                                                   }
                                                }
                                                §§push(§§pop());
                                             }
                                             if(!§§pop())
                                             {
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   addr312:
                                                   §§pop();
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                      §§goto(addr320);
                                                   }
                                                   §§goto(addr339);
                                                }
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                §§goto(addr339);
                                             }
                                             §§goto(addr348);
                                          }
                                          else
                                          {
                                             this.finishGenerate();
                                          }
                                       }
                                    }
                                    §§push(Boolean(this._groundList.length));
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§goto(addr303);
                                    }
                                    §§goto(addr312);
                                 }
                                 addr159:
                                 §§push(this._playfieldProxy);
                                 if(_loc3_)
                                 {
                                    §§goto(addr163);
                                 }
                                 §§goto(addr201);
                              }
                              §§pop().generateBoulders(this._boulderList.pop());
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 continue;
                              }
                              §§goto(addr348);
                           }
                           addr68:
                           §§pop().generateGrounds(this._groundList.pop());
                           if(!(_loc2_ && _loc3_))
                           {
                              addr79:
                              if(this._decorationList.length)
                              {
                                 if(_loc3_ || _loc3_)
                                 {
                                    _loc1_++;
                                    if(_loc3_)
                                    {
                                       §§goto(addr93);
                                    }
                                    §§goto(addr159);
                                 }
                                 §§goto(addr320);
                              }
                              §§goto(addr108);
                           }
                        }
                        addr138:
                        §§push(this._playfieldProxy);
                        if(_loc3_)
                        {
                           §§pop().generateBoulders(this._boulderList.pop());
                           if(_loc2_)
                           {
                              break;
                           }
                           addr148:
                           if(this._boulderList.length)
                           {
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§goto(addr159);
                              }
                              §§goto(addr348);
                           }
                           §§goto(addr181);
                        }
                        §§goto(addr93);
                     }
                     if(this._boulderList.length)
                     {
                        if(_loc3_)
                        {
                           §§goto(addr138);
                        }
                        §§goto(addr348);
                     }
                     §§goto(addr148);
                  }
                  if(this._groundList.length)
                  {
                     if(!(_loc3_ || _loc2_))
                     {
                        continue;
                     }
                     _loc1_++;
                     if(_loc3_)
                     {
                        §§push(this._playfieldProxy);
                        if(_loc3_ || _loc3_)
                        {
                           §§goto(addr68);
                        }
                        §§goto(addr126);
                     }
                     §§goto(addr163);
                  }
                  §§goto(addr79);
               }
               break;
            }
            §§goto(addr351);
         }
         §§push(Boolean(this._decorationList.length));
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§push(§§pop());
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!§§pop())
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§pop();
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr272);
                     }
                     addr351:
                     if(!_loc2_)
                     {
                        break loop0;
                     }
                     return;
                  }
                  §§goto(addr289);
               }
               §§goto(addr278);
            }
            §§goto(addr303);
         }
         §§goto(addr272);
      }
      
      private function finishGenerate() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc1_))
         {
            sendNotification(ApplicationNotificationConstants.FIELD_GENERATED,this._isoScene);
            if(_loc2_)
            {
               this._serverComProxy.stopServerSpool();
               if(_loc2_ || Boolean(this))
               {
                  this.setCurrentEmergency();
                  if(_loc2_)
                  {
                     this._playfieldProxy.updateShops();
                     if(!_loc3_)
                     {
                        sendNotification(ApplicationNotificationConstants.CHECK_DAILY_NEWSSCREEN);
                        if(_loc2_ || _loc2_)
                        {
                           this.delayedCitysquareCheck();
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     addr101:
                     var _loc1_:CitizensProxy = facade.retrieveProxy(CitizensProxy.NAME) as CitizensProxy;
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.scanForPfoTags();
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr164);
                     }
                     _loc1_.resetSpawnedList();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this._isoScene.container.visible = true;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr170);
                     }
                     this._eventStreamProxy.onClientFinishedLoading();
                     if(_loc2_ || Boolean(this))
                     {
                        sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TIMESTAMP_REQUEST);
                        if(!_loc3_)
                        {
                           addr164:
                           facade.sendNotification(ApplicationNotificationConstants.START_APP_FULLSCREEN);
                           if(_loc2_)
                           {
                              addr170:
                              facade.sendNotification(ApplicationNotificationConstants.SOUND_ACTIVE);
                           }
                           return;
                        }
                     }
                     §§goto(addr170);
                  }
               }
            }
            TweenMax.delayedCall(15,this.delayedCitysquareCheck);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr101);
         }
         sendNotification(ApplicationNotificationConstants.STOP_PLAYFIELD_LOADING_ANIMATION);
         if(_loc2_ || _loc3_)
         {
            this._timerProxy.stopRenderTimer = false;
         }
         §§goto(addr101);
      }
      
      private function setCurrentEmergency() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:BillboardObject = null;
         var _loc1_:EmergencyProxy = facade.retrieveProxy(EmergencyProxy.NAME) as EmergencyProxy;
         var _loc3_:int = 0;
         for each(_loc2_ in this._playfieldObjProxy.billboardList)
         {
            if(!_loc6_)
            {
               continue;
            }
            §§push(_loc2_.billboardObjectVo);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               if(§§pop().hasEmergency())
               {
                  addr80:
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     §§push(_loc2_.billboardObjectVo);
                  }
                  _loc1_.currentEmergency = _loc2_.billboardObjectVo.buildingDTO.emergencyDTO;
               }
               continue;
            }
            if(!§§pop().buildingDTO.emergencyDTO)
            {
               continue;
            }
            if(!_loc6_)
            {
               continue;
            }
            §§goto(addr80);
         }
      }
      
      private function delayedCitysquareCheck() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.EVENTS_CHANGED);
            if(_loc2_)
            {
               facade.sendNotification(ApplicationNotificationConstants.CHECK_PLAYER_VERSION);
            }
         }
      }
   }
}

