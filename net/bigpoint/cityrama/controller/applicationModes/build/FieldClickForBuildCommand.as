package net.bigpoint.cityrama.controller.applicationModes.build
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedEventProxy;
   import net.bigpoint.cityrama.model.field.FieldBuildProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.GridProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.KeyboardInputActionProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.streetBuilding.StreetBuildProxy;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ui.components.factory.ServerTagToClassSelector;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFloaterObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloat;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldClickForBuildCommand extends SimpleCommand
   {
      private var _playfieldObjetcsProxy:PlayfieldObjectsProxy;
      
      private var _playerResourceProxy:PlayerResourceProxy;
      
      private var _goodStockProxy:PlayerGoodsStockProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _fieldBuildProxy:FieldBuildProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _streetBuildProxy:StreetBuildProxy;
      
      private var _lastBuiltStreet:IPlaneObject;
      
      private var _numberOfStreetsBuilt:int;
      
      public function FieldClickForBuildCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc8_:Number = NaN;
         var _loc9_:IGameObjectVo = null;
         var _loc10_:Vector.<IPlaneObject> = null;
         var _loc11_:* = NaN;
         var _loc12_:IPlaneObject = null;
         var _loc13_:KeyboardInputActionProxy = null;
         var _loc2_:GameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         var _loc3_:TimerProxy = TimerProxy(facade.retrieveProxy(TimerProxy.NAME));
         var _loc4_:FilePreloadServiceProxy = FilePreloadServiceProxy(facade.retrieveProxy(FilePreloadServiceProxy.NAME));
         var _loc5_:RestrictionProxy = RestrictionProxy(facade.retrieveProxy(RestrictionProxy.NAME));
         var _loc6_:GridProxy = GridProxy(facade.retrieveProxy(GridProxy.NAME));
         if(_loc17_)
         {
            this._goodStockProxy = PlayerGoodsStockProxy(facade.retrieveProxy(PlayerGoodsStockProxy.NAME));
            if(_loc16_)
            {
            }
            addr119:
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            addr127:
            for each(_loc8_ in this._fieldBuildProxy.selectedConfig.tagIds)
            {
               if(_loc17_ || Boolean(param1))
               {
                  if(ConfigTagDTO(_loc2_.config.tags[_loc8_]).tagName != ServerTagConstants.GROUND)
                  {
                     continue;
                  }
                  if(!_loc17_)
                  {
                     continue;
                  }
               }
               _loc7_ = true;
            }
            if(!_loc16_)
            {
               _loc6_.overrideStreets = _loc7_;
               if(_loc17_)
               {
                  §§push(_loc7_);
                  if(_loc17_)
                  {
                     if(!§§pop())
                     {
                        if(!_loc16_)
                        {
                           §§push(_loc6_.selectedRectangleIsFree);
                           if(!_loc16_)
                           {
                              §§push(§§pop());
                              if(_loc17_)
                              {
                                 §§push(§§pop());
                                 if(_loc17_ || Boolean(_loc2_))
                                 {
                                    addr222:
                                    if(§§pop())
                                    {
                                       if(!_loc16_)
                                       {
                                          §§pop();
                                          if(_loc17_ || Boolean(this))
                                          {
                                          }
                                          addr225:
                                          _loc9_ = ServerTagToClassSelector.getFieldObjectVoClassByTags(this._fieldBuildProxy.selectedConfig,_loc6_.selectedCuboid.clone() as Cuboid,_loc3_,_loc2_,this._playfieldProxy);
                                          if(_loc9_ is BillboardObjectVo)
                                          {
                                             if(_loc17_)
                                             {
                                                (_loc9_ as BillboardObjectVo).showPlacementPreview = false;
                                                if(_loc17_)
                                                {
                                                   PlayfieldObjectsProxy.addIconOffsets(_loc9_ as BillboardObjectVo,_loc4_);
                                                   if(_loc17_ || Boolean(_loc2_))
                                                   {
                                                   }
                                                }
                                             }
                                             addr568:
                                             return;
                                             addr270:
                                          }
                                          this.buildGameObject(_loc9_);
                                          §§goto(addr270);
                                       }
                                       addr320:
                                       §§push(§§pop());
                                       if(_loc16_)
                                       {
                                       }
                                       addr377:
                                       if(§§pop())
                                       {
                                          if(_loc17_ || Boolean(param1))
                                          {
                                             §§pop();
                                             addr404:
                                             if(_loc17_)
                                             {
                                                addr388:
                                                §§push(_loc5_.positionPossible(this._fieldBuildProxy.selectedConfig));
                                                if(_loc17_)
                                                {
                                                   addr395:
                                                   §§push(§§pop());
                                                }
                                             }
                                             §§push(this._streetBuildProxy);
                                             if(!_loc16_)
                                             {
                                                addr408:
                                                §§pop().setTo(_loc6_.selectedCuboid);
                                             }
                                             addr413:
                                             _loc10_ = §§pop().getStreetsToBuild();
                                             if(!_loc16_)
                                             {
                                                this._numberOfStreetsBuilt = 0;
                                                if(_loc17_)
                                                {
                                                   §§push(this._streetBuildProxy);
                                                   if(!_loc16_)
                                                   {
                                                      §§pop().isAnimating = true;
                                                      if(_loc16_)
                                                      {
                                                      }
                                                      addr449:
                                                      var _loc14_:int = 0;
                                                      addr448:
                                                      if(!_loc16_)
                                                      {
                                                         for each(_loc12_ in _loc10_)
                                                         {
                                                            if(!_loc17_)
                                                            {
                                                               continue;
                                                            }
                                                            §§push(_loc11_);
                                                            if(_loc17_)
                                                            {
                                                               §§push(§§pop() + 1);
                                                               if(_loc16_ && Boolean(param1))
                                                               {
                                                               }
                                                               addr476:
                                                               _loc11_ = §§pop();
                                                               if(!(_loc16_ && Boolean(_loc3_)))
                                                               {
                                                                  this._streetBuildProxy.delayedBuildCalls.push(TweenMax.to(this._streetBuildProxy,_loc11_ / 10,{
                                                                     "onComplete":this.constructStreet,
                                                                     "onCompleteParams":[_loc12_.objectVo,_loc3_,_loc2_]
                                                                  }));
                                                               }
                                                               continue;
                                                            }
                                                            §§goto(addr476);
                                                            §§push(§§pop());
                                                         }
                                                      }
                                                      if(_loc16_ && Boolean(param1))
                                                      {
                                                      }
                                                      addr531:
                                                      _loc13_ = facade.retrieveProxy(KeyboardInputActionProxy.NAME) as KeyboardInputActionProxy;
                                                      if(_loc13_.shiftIsPressed)
                                                      {
                                                         if(_loc17_)
                                                         {
                                                            §§push(TweenMax);
                                                            §§push(_loc11_);
                                                            if(!(_loc16_ && Boolean(param1)))
                                                            {
                                                               §§push(§§pop() / 10);
                                                            }
                                                            §§pop().delayedCall(§§pop(),this.setStartPoint,[_loc6_.selectedCuboid]);
                                                         }
                                                      }
                                                      §§goto(addr568);
                                                   }
                                                   addr518:
                                                   §§pop().delayedFloaterCalls.push(TweenMax.to(this._streetBuildProxy,_loc11_ / 10,{"onComplete":this.spawnFloaterForStreets}));
                                                   §§goto(addr531);
                                                }
                                                §§push(0);
                                                if(!(_loc16_ && Boolean(param1)))
                                                {
                                                   _loc11_ = §§pop();
                                                   if(_loc16_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr448);
                                                }
                                                §§goto(addr449);
                                             }
                                             §§goto(addr518);
                                             §§push(this._streetBuildProxy);
                                          }
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc16_)
                                       {
                                          §§goto(addr225);
                                       }
                                       else
                                       {
                                          addr288:
                                          §§push(this._streetBuildProxy);
                                          if(_loc17_ || Boolean(param1))
                                          {
                                             §§push(§§pop().isStartSet);
                                             if(_loc17_ || Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          §§goto(addr408);
                                       }
                                    }
                                    §§goto(addr568);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc17_)
                                    {
                                       addr326:
                                       §§pop();
                                       if(_loc16_ && Boolean(_loc2_))
                                       {
                                       }
                                       addr363:
                                       §§goto(addr568);
                                    }
                                    else
                                    {
                                       addr376:
                                       §§goto(addr377);
                                       §§push(§§pop());
                                    }
                                 }
                              }
                              addr305:
                              if(!§§pop())
                              {
                                 if(_loc16_)
                                 {
                                 }
                                 §§goto(addr404);
                              }
                              else
                              {
                                 §§push(_loc6_.selectedRectangleIsFree);
                                 if(_loc17_)
                                 {
                                    §§push(§§pop());
                                    if(_loc17_ || Boolean(this))
                                    {
                                    }
                                 }
                              }
                              §§goto(addr376);
                           }
                           if(§§pop())
                           {
                              if(_loc17_ || Boolean(_loc2_))
                              {
                                 §§goto(addr404);
                              }
                           }
                           §§goto(addr568);
                        }
                        §§goto(addr413);
                        §§push(this._streetBuildProxy);
                     }
                     else
                     {
                        this._streetBuildProxy = facade.retrieveProxy(StreetBuildProxy.NAME) as StreetBuildProxy;
                        if(_loc17_)
                        {
                           §§goto(addr288);
                        }
                     }
                     §§push(_loc5_.positionPossible(this._fieldBuildProxy.selectedConfig));
                     if(_loc17_ || Boolean(param1))
                     {
                        §§push(§§pop());
                        if(_loc17_)
                        {
                        }
                        §§goto(addr395);
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc16_)
                     {
                        this.setStartPoint(_loc6_.selectedCuboid);
                        if(_loc17_ || Boolean(this))
                        {
                        }
                        §§goto(addr568);
                     }
                     §§goto(addr388);
                  }
                  §§goto(addr363);
               }
               §§push(_loc6_.selectedRectangleIsFree);
               if(_loc17_ || Boolean(_loc2_))
               {
                  addr317:
                  §§push(§§pop());
                  if(!_loc16_)
                  {
                     §§goto(addr320);
                  }
                  §§goto(addr395);
               }
               §§goto(addr326);
            }
            §§push(_loc5_.positionPossible(this._fieldBuildProxy.selectedConfig));
            if(_loc17_)
            {
               §§push(§§pop());
               if(!(_loc16_ && Boolean(_loc3_)))
               {
                  §§goto(addr222);
               }
               §§goto(addr305);
            }
            §§goto(addr317);
         }
         this._playfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
         if(_loc17_ || Boolean(param1))
         {
            this._playfieldObjetcsProxy = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME));
            if(_loc16_)
            {
            }
            §§goto(addr127);
         }
         this._fieldBuildProxy = FieldBuildProxy(facade.retrieveProxy(FieldBuildProxy.NAME));
         if(_loc16_)
         {
         }
         §§goto(addr119);
      }
      
      private function setStartPoint(param1:Cuboid) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:FieldBuildProxy = FieldBuildProxy(facade.retrieveProxy(FieldBuildProxy.NAME));
         §§push((facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy).ingameCurrency);
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(_loc4_)
         {
            §§push(_loc2_.selectedConfig);
            if(!_loc5_)
            {
               if(§§pop().constructionPhases.length > 0)
               {
                  if(!_loc5_)
                  {
                     §§push(_loc2_.selectedConfig);
                     if(_loc4_)
                     {
                     }
                     addr106:
                     if(Boolean(§§pop().getFirstPhaseByType(ServerPhaseTypes.CREATE_PLACE_NORMAL).getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY)))
                     {
                        if(_loc4_)
                        {
                           if(_loc3_ < Math.abs(_loc2_.selectedConfig.getFirstPhaseByType(ServerPhaseTypes.CREATE_PLACE_NORMAL).getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY).outputAmount))
                           {
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 sendNotification(MiniLayerConstants.OPEN_MINI_PLACEMENT,true);
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr157);
                     }
                  }
                  return;
               }
               §§goto(addr153);
            }
            §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
            if(_loc4_ || _loc3_)
            {
               §§push(§§pop().getFirstPhaseByType(§§pop()));
               if(_loc4_)
               {
                  §§push(§§pop().listEntryOutputs.length > 0);
                  if(!_loc5_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                           addr153:
                           this._streetBuildProxy.setStart(param1);
                           addr157:
                           return;
                        }
                     }
                  }
               }
            }
         }
         §§goto(addr106);
         §§push(_loc2_.selectedConfig);
      }
      
      private function buildGameObject(param1:IGameObjectVo) : void
      {
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = true;
         var _loc3_:BillboardObjectVo = null;
         var _loc4_:* = false;
         var _loc5_:ArchitecturalBookProxy = null;
         var _loc6_:BlueprintVo = null;
         var _loc7_:KeyboardInputActionProxy = null;
         var _loc8_:* = false;
         var _loc9_:FeaturedEventProxy = null;
         var _loc10_:ConfigPlayfieldItemDTO = null;
         var _loc11_:PlaneObjectVo = null;
         var _loc12_:IGameObjectVo = null;
         var _loc13_:* = false;
         var _loc14_:IPlaneObject = null;
         var _loc15_:IPlaneObject = null;
         var _loc2_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         if(_loc19_ || Boolean(_loc2_))
         {
            this._playerResourceProxy = PlayerResourceProxy(facade.retrieveProxy(PlayerResourceProxy.NAME));
            if(!_loc18_)
            {
               §§push(param1 is BillboardObjectVo);
               if(_loc19_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc19_)
                     {
                        _loc3_ = param1 as BillboardObjectVo;
                        if(_loc19_ || Boolean(_loc2_))
                        {
                           §§push(this.hasPermissionsLeft(_loc3_.configPlayfieldItemVo.permissionConfigId));
                           if(!(_loc18_ && Boolean(this)))
                           {
                              §§push(§§pop());
                           }
                           _loc4_ = §§pop();
                        }
                        _loc5_ = facade.retrieveProxy(ArchitecturalBookProxy.NAME) as ArchitecturalBookProxy;
                        _loc6_ = _loc5_.getBluePrint(_loc3_.configPlayfieldItemVo);
                        if(!_loc18_)
                        {
                           §§push(this.canUserPlace(_loc6_));
                           if(_loc19_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc18_)
                                 {
                                    sendNotification(ApplicationNotificationConstants.BUILD_GAMEOBJECT,{
                                       "obj":param1,
                                       "priceRC":_loc6_.priceRC
                                    });
                                    if(_loc19_)
                                    {
                                       _loc7_ = facade.retrieveProxy(KeyboardInputActionProxy.NAME) as KeyboardInputActionProxy;
                                       if(_loc19_ || Boolean(_loc2_))
                                       {
                                          §§push(_loc3_ is DecorationFieldObjectVo);
                                          if(!(_loc18_ && Boolean(this)))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc19_ || Boolean(_loc2_))
                                                {
                                                   §§pop();
                                                   addr237:
                                                   if(!(_loc18_ && Boolean(param1)))
                                                   {
                                                      §§push(_loc7_.shiftIsPressed);
                                                      if(_loc19_ || Boolean(_loc2_))
                                                      {
                                                         §§push(§§pop());
                                                      }
                                                   }
                                                   sendNotification(ApplicationNotificationConstants.MAINMENUE_RESETBUTTONS);
                                                }
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc18_ && Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          else
                                          {
                                             _loc2_.mode = ApplicationModeProxy.MODE_NORMAL;
                                             if(!(_loc18_ && Boolean(param1)))
                                             {
                                                §§goto(addr237);
                                             }
                                          }
                                          §§goto(addr237);
                                       }
                                       sendNotification(ApplicationNotificationConstants.BLUEPRINT_SELECTED,{"config":_loc3_.configPlayfieldItemVo});
                                       if(_loc19_ || Boolean(_loc3_))
                                       {
                                       }
                                       §§goto(addr237);
                                    }
                                 }
                                 else
                                 {
                                    addr411:
                                    sendNotification(ApplicationNotificationConstants.FIELD_REMOVE_TEMPORARY,this._fieldBuildProxy.billboardObjectToAdd);
                                    if(!(_loc18_ && Boolean(_loc2_)))
                                    {
                                       sendNotification(MiniLayerConstants.OPEN_MINI_NO_PERMISSION,{
                                          "blueprint":_loc6_,
                                          "vo":_loc3_
                                       });
                                       if(_loc19_)
                                       {
                                          addr436:
                                       }
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(false);
                                 if(_loc19_ || Boolean(_loc3_))
                                 {
                                    _loc8_ = §§pop();
                                    if(_loc19_ || Boolean(this))
                                    {
                                       addr379:
                                       §§push(FeaturedEventProxy.isMysteryBuilding(_loc6_.configObj));
                                       if(!(_loc18_ && Boolean(this)))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc18_ && Boolean(this))
                                             {
                                             }
                                             §§goto(addr436);
                                          }
                                          addr325:
                                          §§push(_loc4_);
                                          if(_loc19_)
                                          {
                                             §§push(!§§pop());
                                             if(!(_loc18_ && Boolean(_loc2_)))
                                             {
                                                §§push(§§pop());
                                                if(_loc19_ || Boolean(this))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc19_ || Boolean(param1))
                                                      {
                                                         §§pop();
                                                         if(_loc19_ || Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr411);
                                                      }
                                                   }
                                                }
                                                addr383:
                                                if(§§pop())
                                                {
                                                   if(_loc19_ || Boolean(_loc3_))
                                                   {
                                                   }
                                                }
                                                addr403:
                                                if(§§pop())
                                                {
                                                   if(!(_loc18_ && Boolean(this)))
                                                   {
                                                      §§goto(addr411);
                                                   }
                                                   §§goto(addr436);
                                                }
                                                else
                                                {
                                                   sendNotification(MiniLayerConstants.OPEN_MINI_PLACEMENT,_loc4_);
                                                }
                                             }
                                          }
                                          addr402:
                                          §§goto(addr403);
                                          §§push(!§§pop());
                                       }
                                       §§push(!§§pop());
                                       if(_loc18_)
                                       {
                                       }
                                       §§goto(addr402);
                                    }
                                    _loc9_ = facade.retrieveProxy(FeaturedEventProxy.NAME) as FeaturedEventProxy;
                                    _loc10_ = _loc9_.featuredPlayfieldItem;
                                    §§push(_loc10_ == null);
                                    if(_loc19_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(_loc19_)
                                          {
                                          }
                                          addr312:
                                          §§push(!§§pop());
                                          if(_loc18_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr324:
                                          _loc8_ = §§pop();
                                          §§goto(addr325);
                                       }
                                       addr320:
                                       if(§§pop())
                                       {
                                          if(!_loc18_)
                                          {
                                             §§goto(addr324);
                                             §§push(true);
                                          }
                                       }
                                       §§goto(addr325);
                                    }
                                    §§pop();
                                    if(_loc19_)
                                    {
                                       §§push(_loc10_ == _loc6_.configObj);
                                       if(!(_loc18_ && Boolean(param1)))
                                       {
                                          §§goto(addr312);
                                       }
                                       §§goto(addr320);
                                    }
                                    §§goto(addr325);
                                 }
                                 §§goto(addr383);
                                 §§push(§§pop());
                              }
                              addr442:
                           }
                           §§pop();
                           if(!_loc18_)
                           {
                              §§push(_loc8_);
                              if(_loc19_ || Boolean(param1))
                              {
                                 §§goto(addr325);
                              }
                              §§goto(addr383);
                           }
                           §§goto(addr442);
                        }
                        §§push(_loc6_.state == BlueprintVo.STATE_NOT_AVAILABLE);
                        if(_loc19_ || Boolean(_loc3_))
                        {
                           §§goto(addr379);
                        }
                        §§goto(addr325);
                     }
                  }
                  else
                  {
                     §§push(param1 is PlaneObjectVo);
                  }
                  §§goto(addr727);
               }
               if(!§§pop())
               {
               }
               §§goto(addr727);
            }
         }
         _loc11_ = param1 as PlaneObjectVo;
         if(_loc11_.userCanAffordPlacement(_loc11_.configPlayfieldItemVo,this._playerResourceProxy.ingameCurrency,this._playerResourceProxy.ingameCurrency))
         {
            if(!(_loc18_ && Boolean(_loc2_)))
            {
               _loc12_ = this._playfieldObjetcsProxy.getGameObjectByCuboid(_loc11_.matrix3dCoordinates);
               if(_loc19_)
               {
                  §§push(false);
                  if(!_loc18_)
                  {
                     _loc13_ = §§pop();
                     if(!(_loc18_ && Boolean(_loc2_)))
                     {
                        if(_loc12_ != null)
                        {
                           if(_loc19_ || Boolean(_loc2_))
                           {
                              §§push(_loc12_ is PlaneObjectVo);
                              if(!_loc18_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc18_)
                                    {
                                       if(_loc12_.configPlayfieldItemVo.id == _loc11_.configPlayfieldItemVo.id)
                                       {
                                          if(_loc19_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§push(this._playfieldObjetcsProxy);
                                          if(_loc19_ || Boolean(param1))
                                          {
                                             _loc15_ = §§pop().getPlaneObjectByVo(_loc12_);
                                             if(!(_loc18_ && Boolean(_loc3_)))
                                             {
                                                this._playfieldObjetcsProxy.removeGameObjectVofromMatrix(_loc12_);
                                                if(_loc18_)
                                                {
                                                }
                                             }
                                             sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,_loc15_);
                                          }
                                       }
                                       addr594:
                                       §§pop().addGameObjectByData(param1);
                                       addr596:
                                       _loc14_ = IPlaneObject(this._playfieldObjetcsProxy.getObjectByVo(_loc11_));
                                       _loc14_.presentation.visible = false;
                                       if(_loc19_ || Boolean(_loc2_))
                                       {
                                          _loc14_.container.visible = false;
                                          if(!_loc18_)
                                          {
                                             sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_CREATE_GROUND,{
                                                "id":_loc11_.configPlayfieldItemVo.id,
                                                "x":_loc11_.matrix3dCoordinates.x,
                                                "y":_loc11_.matrix3dCoordinates.y
                                             });
                                             if(!_loc18_)
                                             {
                                                TweenMax.to(_loc14_.container,0,{"colorTransform":{
                                                   "tint":0,
                                                   "tintAmount":0
                                                }});
                                                if(!(_loc18_ && Boolean(param1)))
                                                {
                                                   TweenMax.to(_loc14_.presentation,0.1,{"visible":true});
                                                   if(!(_loc18_ && Boolean(param1)))
                                                   {
                                                      TweenMax.to(_loc14_.container,0.1,{"visible":true});
                                                      if(_loc19_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          this._lastBuiltStreet = _loc14_;
                                          if(_loc18_ && Boolean(_loc3_))
                                          {
                                          }
                                          addr721:
                                       }
                                       var _loc16_:* = this;
                                       §§push(_loc16_._numberOfStreetsBuilt);
                                       if(_loc19_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop() + 1);
                                       }
                                       var _loc17_:* = §§pop();
                                       if(!_loc18_)
                                       {
                                          _loc16_._numberOfStreetsBuilt = _loc17_;
                                       }
                                       §§goto(addr721);
                                    }
                                    §§push(true);
                                    if(_loc18_ && Boolean(param1))
                                    {
                                    }
                                 }
                              }
                              addr568:
                              if(!§§pop())
                              {
                                 if(_loc18_)
                                 {
                                 }
                                 addr592:
                                 §§goto(addr594);
                                 §§push(this._playfieldObjetcsProxy);
                              }
                              §§goto(addr721);
                           }
                           addr533:
                        }
                        §§push(_loc13_);
                        if(_loc19_)
                        {
                           §§goto(addr568);
                        }
                        addr574:
                        if(!§§pop())
                        {
                           if(_loc19_ || Boolean(_loc3_))
                           {
                           }
                        }
                        §§goto(addr592);
                     }
                     §§goto(addr574);
                     §§push(this._streetBuildProxy.skipAnimation);
                  }
                  _loc13_ = §§pop();
                  if(_loc19_ || Boolean(_loc3_))
                  {
                     §§goto(addr533);
                  }
               }
               this._soundProxy.playStreetBuild();
               if(!(_loc18_ && Boolean(_loc2_)))
               {
                  §§goto(addr592);
               }
               §§goto(addr596);
            }
         }
         else
         {
            sendNotification(MiniLayerConstants.OPEN_MINI_PLACEMENT,1);
         }
         addr727:
      }
      
      private function constructStreet(param1:PlaneObjectVo, param2:TimerProxy, param3:GameConfigProxy) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:IGameObjectVo = null;
         if(!_loc5_)
         {
            §§push(this._streetBuildProxy);
            if(!_loc5_)
            {
               if(§§pop().delayedBuildCalls.length > 0)
               {
                  §§goto(addr97);
               }
            }
            §§pop().delayedBuildCalls.shift().kill();
            if(_loc5_ && Boolean(param2))
            {
            }
            _loc4_ = ServerTagToClassSelector.getFieldObjectVoClassByTags(this._fieldBuildProxy.selectedConfig,param1.matrix3dCoordinates.clone() as Cuboid,param2,param3,this._playfieldProxy);
            §§goto(addr59);
         }
         if(this._fieldBuildProxy.selectedConfig)
         {
            if(!(_loc5_ && Boolean(param3)))
            {
               addr59:
               if(!(_loc5_ && Boolean(param2)))
               {
                  this.buildGameObject(_loc4_);
               }
               §§goto(addr97);
            }
         }
         else
         {
            TweenMax.killDelayedCallsTo(this.constructStreet);
         }
         addr97:
         if(!_loc5_)
         {
            §§push(this._streetBuildProxy);
         }
      }
      
      private function spawnFloaterForStreets() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:ConfigPhaseDTO = null;
         var _loc2_:ConfigOutputDTO = null;
         if(_loc6_)
         {
            §§push(this._streetBuildProxy);
            if(_loc6_ || Boolean(_loc1_))
            {
               addr49:
               if(§§pop().delayedFloaterCalls.length > 0)
               {
                  if(_loc6_)
                  {
                     §§push(this._streetBuildProxy);
                  }
               }
               §§push(this._lastBuiltStreet);
               if(_loc6_)
               {
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        §§push(this._lastBuiltStreet);
                        if(_loc5_ && Boolean(this))
                        {
                        }
                        addr77:
                        _loc1_ = (§§pop().objectVo as PlaneObjectVo).getSpecificConstructionPhase(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                        if(!_loc5_)
                        {
                           (this._lastBuiltStreet.objectVo as IFloaterObjectVo).informationFloaterPhase = _loc1_;
                        }
                        addr126:
                        var _loc3_:int = 0;
                        var _loc4_:* = _loc1_.listEntryOutputs;
                        loop0:
                        while(true)
                        {
                           §§push(§§hasnext(_loc4_,_loc3_));
                           if(_loc6_ || Boolean(this))
                           {
                              if(§§pop())
                              {
                                 _loc2_ = §§nextvalue(_loc3_,_loc4_);
                                 if(_loc6_)
                                 {
                                    §§push(_loc2_);
                                    §§push(_loc2_.outputAmount);
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop() * this._numberOfStreetsBuilt);
                                    }
                                    §§pop().outputAmount = §§pop();
                                 }
                                 continue;
                              }
                              if(!_loc5_)
                              {
                                 if(_loc6_ || Boolean(_loc1_))
                                 {
                                    if(!_loc5_)
                                    {
                                       (this._lastBuiltStreet as IInformationFloat).invalidateInformationFloaterManager();
                                       if(_loc6_)
                                       {
                                          _loc3_ = 0;
                                          if(_loc5_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr230:
                                          if(_loc5_)
                                          {
                                          }
                                       }
                                       this._lastBuiltStreet = null;
                                    }
                                 }
                                 _loc4_ = _loc1_.listEntryOutputs;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc4_,_loc3_));
                                    break loop0;
                                 }
                              }
                              §§goto(addr230);
                           }
                           break;
                        }
                        while(true)
                        {
                           if(§§pop())
                           {
                              _loc2_ = §§nextvalue(_loc3_,_loc4_);
                              if(_loc6_ || Boolean(_loc1_))
                              {
                                 §§push(_loc2_);
                                 §§push(_loc2_.outputAmount);
                                 if(_loc6_)
                                 {
                                    §§push(§§pop() / this._numberOfStreetsBuilt);
                                 }
                                 §§pop().outputAmount = §§pop();
                              }
                              continue;
                           }
                           §§goto(addr229);
                        }
                     }
                  }
                  this._streetBuildProxy.isAnimating = false;
                  return;
               }
               if(!(§§pop() is PlaneObject))
               {
                  §§push(this._lastBuiltStreet);
               }
               _loc1_ = (§§pop() as PierObject).pierObjectVo.getSpecificConstructionPhase(ServerPhaseTypes.CREATE_PLACE_NORMAL);
               if(_loc6_ || Boolean(_loc3_))
               {
                  (this._lastBuiltStreet as PierObject).pierObjectVo.informationFloaterPhase = _loc1_;
               }
               §§goto(addr126);
            }
            §§pop().delayedFloaterCalls.shift().kill();
            if(_loc6_ || Boolean(_loc2_))
            {
               §§goto(addr49);
            }
         }
         §§push(this._lastBuiltStreet);
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            §§goto(addr77);
         }
         else
         {
            §§goto(addr49);
         }
      }
      
      private function hasPermissionsLeft(param1:Number) : Boolean
      {
         return this._goodStockProxy.getPermissionAmountByConfigId(param1) > 0;
      }
      
      private function canUserPlace(param1:BlueprintVo) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._fieldBuildProxy.buildAndBuyPermission);
            if(!_loc2_)
            {
               addr130:
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._playerResourceProxy);
                     if(_loc3_ || _loc2_)
                     {
                        §§push(§§pop().realCurrency);
                        if(!_loc2_)
                        {
                           addr154:
                           §§push(param1.priceRC);
                           if(_loc3_ || _loc2_)
                           {
                              if(§§pop() >= §§pop())
                              {
                                 addr166:
                                 if(_loc3_)
                                 {
                                    §§push(param1.permission);
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§push(§§pop().permissionsBought);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§push(param1.permission.config.buyCap);
                                          if(_loc3_)
                                          {
                                             §§push(§§pop() < §§pop());
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                   }
                                                }
                                                addr113:
                                                if(§§pop())
                                                {
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                      §§push(true);
                                                      if(_loc3_)
                                                      {
                                                         §§goto(addr124);
                                                      }
                                                   }
                                                   §§goto(addr167);
                                                }
                                             }
                                             §§goto(addr165);
                                          }
                                          §§goto(addr110);
                                       }
                                       addr109:
                                       addr110:
                                       §§push(§§pop() == §§pop());
                                       if(!_loc2_)
                                       {
                                          §§goto(addr113);
                                       }
                                       addr124:
                                       return §§pop();
                                       §§push(-1);
                                    }
                                 }
                                 addr167:
                                 return §§pop();
                                 §§push(false);
                              }
                           }
                           if(§§pop() >= §§pop())
                           {
                              if(_loc3_ || Boolean(param1))
                              {
                                 addr162:
                                 §§push(true);
                                 if(_loc3_)
                                 {
                                    addr165:
                                    return §§pop();
                                 }
                              }
                              §§goto(addr167);
                           }
                           §§goto(addr166);
                        }
                        addr145:
                        if(§§pop() > 0)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr166);
                     }
                     addr151:
                     §§goto(addr154);
                     §§push(§§pop().ingameCurrency);
                     §§push(param1.priceVC);
                  }
                  §§goto(addr151);
                  §§push(this._playerResourceProxy);
               }
               else
               {
                  §§push(param1.permission);
               }
               §§push(§§pop().permissionsLeft);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr145);
               }
               §§goto(addr151);
            }
            §§pop();
            if(!_loc2_)
            {
               §§push(param1.permission);
               if(!_loc2_)
               {
                  §§goto(addr109);
                  §§push(§§pop().config.buyCap);
               }
               else
               {
                  §§goto(addr130);
               }
               §§goto(addr166);
            }
            §§goto(addr162);
         }
         §§goto(addr166);
      }
   }
}

