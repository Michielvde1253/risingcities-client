package net.bigpoint.cityrama.controller.applicationModes.normal
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.ClickTaskNotificationConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentTabProxy;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.game.KeyboardInputActionProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryBonusDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.departmentBook.EmergencyDepartmentBookMediator;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CinemaFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CitySquareFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.MysteryBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ScheduledDropFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.SpecialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PlayfieldSwitchFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEventDrop;
   import net.bigpoint.cityrama.view.productionBook.ProductionPopupMediator;
   import net.bigpoint.cityrama.view.productionBook.ui.components.ProductionPopup;
   import net.bigpoint.cityrama.view.schoolBook.SchoolBookMediator;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SchoolBook;
   import net.bigpoint.cityrama.view.shopBook.ShopBookMediator;
   import net.bigpoint.cityrama.view.shopBook.ui.components.ShopPopup;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveClickForNormalCommand extends SimpleCommand
   {
      public function PlayfieldInteractiveClickForNormalCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc26_:Boolean = true;
         var _loc27_:Boolean = false;
         var _loc10_:BillboardObject = null;
         var _loc11_:PlayfieldObjectsProxy = null;
         var _loc12_:ExpansionFieldObject = null;
         var _loc13_:IGameObjectVo = null;
         var _loc14_:SpecialFieldObject = null;
         var _loc15_:Object = null;
         var _loc16_:ExpansionFieldObject = null;
         var _loc17_:BillboardObject = null;
         var _loc18_:MasteryBonusDTO = null;
         var _loc19_:PhaseDTO = null;
         var _loc20_:ConfigOutputDTO = null;
         var _loc21_:MasteryBonusDTO = null;
         var _loc2_:EventProxy = super.facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         var _loc3_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         var _loc4_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         var _loc5_:PlayfieldExpansionsProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
         var _loc6_:BasementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
         var _loc7_:KeyboardInputActionProxy = super.facade.retrieveProxy(KeyboardInputActionProxy.NAME) as KeyboardInputActionProxy;
         var _loc8_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         var _loc9_:FeatureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         if(!_loc27_)
         {
            §§push(_loc3_.clickObject);
            if(_loc26_)
            {
               if(§§pop() != null)
               {
                  if(_loc27_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr210);
               }
               §§goto(addr1982);
            }
            addr184:
            §§push(§§pop() is BillboardObject);
            if(_loc26_ || Boolean(_loc3_))
            {
               addr193:
               if(§§pop())
               {
                  §§goto(addr205);
               }
               §§goto(addr1982);
            }
            if(§§pop())
            {
               if(_loc26_)
               {
                  addr205:
                  if(_loc26_)
                  {
                     addr196:
                     §§push((_loc3_.clickObject as BillboardObject).billboardObjectVo.isExpansionObject);
                  }
                  if(_loc8_.userLevel >= _loc9_.expansionBuyUnlockLevel)
                  {
                  }
               }
               §§goto(addr210);
            }
            else
            {
               §§push(_loc3_.clickObject);
               if(_loc26_)
               {
                  §§push(§§pop() is SpecialFieldObject);
                  if(_loc26_)
                  {
                     if(§§pop())
                     {
                        if(_loc26_ || Boolean(_loc3_))
                        {
                           §§push(_loc3_.clickObject);
                           if(_loc26_ || Boolean(_loc2_))
                           {
                              _loc14_ = §§pop() as SpecialFieldObject;
                              §§push(_loc14_ is CitySquareFieldObject);
                              if(_loc26_)
                              {
                                 §§push(§§pop());
                                 if(_loc26_ || Boolean(_loc3_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc26_)
                                       {
                                          §§pop();
                                          if(_loc26_ || Boolean(param1))
                                          {
                                             §§push(_loc7_.shiftIsPressed);
                                             if(_loc26_)
                                             {
                                                §§push(!§§pop());
                                                if(_loc26_)
                                                {
                                                }
                                                addr421:
                                                §§pop();
                                                if(_loc26_ || Boolean(_loc3_))
                                                {
                                                   §§push(_loc7_.shiftIsPressed);
                                                   if(_loc26_ || Boolean(param1))
                                                   {
                                                      addr438:
                                                      §§push(!§§pop());
                                                      if(!_loc27_)
                                                      {
                                                         addr441:
                                                         if(§§pop())
                                                         {
                                                            if(!_loc27_)
                                                            {
                                                               _loc15_ = {};
                                                               _loc15_.billboardVo = _loc14_.specialFieldObjectVo;
                                                               if(!_loc27_)
                                                               {
                                                                  sendNotification(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,_loc14_);
                                                               }
                                                               addr511:
                                                            }
                                                            else
                                                            {
                                                               addr632:
                                                               §§push((_loc14_ as ScheduledDropFieldObject).scheduledDropFieldObjectVo);
                                                               if(_loc26_)
                                                               {
                                                                  §§push(§§pop().isAnimationPlaying);
                                                                  if(_loc26_ || Boolean(_loc3_))
                                                                  {
                                                                     addr646:
                                                                     §§push(!§§pop());
                                                                     if(_loc27_ && Boolean(param1))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr667:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc26_)
                                                                     {
                                                                        addr672:
                                                                        _loc14_.specialFieldObjectVo.userInteractionLocked = true;
                                                                        addr670:
                                                                        if(_loc27_)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr676:
                                                                     sendNotification(ApplicationNotificationConstants.SHOW_SCHEDULED_DROP_ANIMATION,{"buildingId":_loc14_.specialFieldObjectVo.buildingDTO.id});
                                                                     if(_loc26_ || Boolean(this))
                                                                     {
                                                                        TweenMax.delayedCall(2,this.evaluateDrops,[_loc14_ as BillboardObject]);
                                                                     }
                                                                  }
                                                               }
                                                               addr666:
                                                               §§goto(addr667);
                                                               §§push(§§pop().isConnectedToStreet);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc14_.billboardObjectVo.openConstructionLayer);
                                                            if(_loc27_)
                                                            {
                                                            }
                                                            addr622:
                                                            §§push(§§pop());
                                                            if(_loc27_)
                                                            {
                                                            }
                                                         }
                                                         addr654:
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc27_ && Boolean(_loc2_)))
                                                            {
                                                               addr662:
                                                               §§goto(addr666);
                                                               §§push((_loc14_ as ScheduledDropFieldObject).scheduledDropFieldObjectVo);
                                                            }
                                                            §§goto(addr670);
                                                         }
                                                      }
                                                      addr465:
                                                      §§push(§§pop());
                                                      if(!(_loc26_ || Boolean(_loc2_)))
                                                      {
                                                         addr530:
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc27_ && Boolean(_loc3_)))
                                                            {
                                                               §§pop();
                                                               if(_loc26_)
                                                               {
                                                                  §§push(_loc14_.specialFieldObjectVo);
                                                                  if(!(_loc27_ && Boolean(param1)))
                                                                  {
                                                                     addr550:
                                                                     §§push(Boolean(§§pop().isConnectedToStreet));
                                                                     if(_loc26_)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr672);
                                                               }
                                                               addr573:
                                                               this.inaugurateBuilding(_loc14_,_loc7_.shiftIsPressed);
                                                               if(_loc26_)
                                                               {
                                                                  return;
                                                               }
                                                               §§goto(addr672);
                                                            }
                                                            §§goto(addr654);
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(_loc26_ || Boolean(_loc2_))
                                                            {
                                                               addr562:
                                                               if(_loc14_.billboardObjectVo.isReadyToInaugurate)
                                                               {
                                                                  if(_loc26_ || Boolean(param1))
                                                                  {
                                                                     §§goto(addr573);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr608:
                                                                     §§push((_loc14_ as ScheduledDropFieldObject).scheduledDropFieldObjectVo);
                                                                     if(_loc26_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push(§§pop().isHarvestReady);
                                                                        if(!_loc27_)
                                                                        {
                                                                           §§goto(addr622);
                                                                        }
                                                                        §§goto(addr654);
                                                                     }
                                                                     §§goto(addr666);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  sendNotification(ApplicationNotificationConstants.OPEN_CINEMA_LAYER);
                                                                  if(_loc26_ || Boolean(param1))
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr672);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc14_ is ScheduledDropFieldObject);
                                                            if(!_loc27_)
                                                            {
                                                               addr600:
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc27_ && Boolean(_loc2_)))
                                                                  {
                                                                     §§goto(addr608);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr629:
                                                      §§pop();
                                                      if(_loc26_)
                                                      {
                                                         §§goto(addr632);
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          addr479:
                                          §§push(_loc7_.shiftIsPressed);
                                          if(!(_loc27_ && Boolean(_loc3_)))
                                          {
                                             §§push(!§§pop());
                                             if(_loc26_ || Boolean(this))
                                             {
                                                addr496:
                                                if(§§pop())
                                                {
                                                   if(!_loc27_)
                                                   {
                                                      sendNotification(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,_loc14_);
                                                      if(!(_loc26_ || Boolean(this)))
                                                      {
                                                         §§goto(addr562);
                                                      }
                                                   }
                                                   §§goto(addr662);
                                                }
                                                §§goto(addr511);
                                             }
                                             §§goto(addr654);
                                          }
                                          §§goto(addr667);
                                       }
                                       addr626:
                                       if(§§pop())
                                       {
                                          if(_loc26_)
                                          {
                                             §§goto(addr629);
                                          }
                                          §§goto(addr667);
                                       }
                                       §§goto(addr654);
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc27_)
                                       {
                                          sendNotification(ApplicationNotificationConstants.CITYSQUARE_CLICKED);
                                          if(_loc27_)
                                          {
                                          }
                                       }
                                       §§goto(addr676);
                                    }
                                    §§push(_loc14_ is TownHallFieldObject);
                                    if(!_loc27_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc26_)
                                          {
                                             if(facade.hasCommand(ClickTaskNotificationConstants.TOWNHALL_CLICKED))
                                             {
                                                if(_loc27_)
                                                {
                                                }
                                                §§goto(addr662);
                                             }
                                             else
                                             {
                                                §§push(_loc14_.specialFieldObjectVo);
                                                if(_loc26_ || Boolean(_loc2_))
                                                {
                                                   §§push(§§pop().isReadyForUpgrade());
                                                   if(_loc26_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc26_ || Boolean(_loc3_))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc26_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc26_)
                                                               {
                                                                  §§goto(addr421);
                                                               }
                                                               §§goto(addr438);
                                                            }
                                                            §§goto(addr441);
                                                         }
                                                         §§goto(addr530);
                                                      }
                                                   }
                                                   §§goto(addr465);
                                                }
                                                §§goto(addr550);
                                             }
                                          }
                                          (_loc14_ as TownHallFieldObject).townHallFieldObjectVo.userInteractionLocked = true;
                                          if(!_loc27_)
                                          {
                                             sendNotification(ClickTaskNotificationConstants.TOWNHALL_CLICKED);
                                             if(_loc26_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr511);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr632);
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc14_ is CinemaFieldObject);
                                          if(!(_loc27_ && Boolean(this)))
                                          {
                                             §§push(§§pop());
                                             if(_loc26_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr530);
                                             }
                                             §§goto(addr626);
                                          }
                                       }
                                       §§goto(addr646);
                                    }
                                    §§goto(addr600);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc26_)
                                    {
                                    }
                                    §§goto(addr622);
                                 }
                                 §§goto(addr496);
                              }
                              §§pop();
                              if(_loc26_)
                              {
                                 §§goto(addr479);
                              }
                              §§goto(addr676);
                           }
                           addr760:
                           _loc16_ = §§pop() as ExpansionFieldObject;
                           if(!_loc27_)
                           {
                              if(_loc5_.isBuyableExpansions(_loc16_.expansionFieldObjectVo.configPlayfieldItemVo.id))
                              {
                                 if(_loc26_ || Boolean(this))
                                 {
                                    facade.sendNotification(MiniLayerConstants.OPEN_MINI_EXPANSION,_loc16_);
                                 }
                              }
                           }
                           addr785:
                           §§push(_loc3_.clickObject);
                           if(_loc26_ || Boolean(this))
                           {
                              §§push(§§pop() is BoulderFieldObject);
                              if(_loc26_)
                              {
                                 §§push(§§pop());
                                 if(!_loc27_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc27_ && Boolean(_loc3_)))
                                       {
                                          §§pop();
                                          if(!(_loc27_ && Boolean(param1)))
                                          {
                                             §§push(_loc3_.clickObject);
                                             if(_loc26_)
                                             {
                                             }
                                             addr1912:
                                             §§push(§§pop() is CitySquareFieldObject);
                                             if(_loc26_ || Boolean(this))
                                             {
                                             }
                                             addr1926:
                                             if(§§pop())
                                             {
                                                if(_loc26_ || Boolean(_loc3_))
                                                {
                                                   addr1934:
                                                   _loc6_.changeBaseViewForSingleBillboard(_loc3_.clickObject as BillboardObject);
                                                   if(_loc26_ || Boolean(this))
                                                   {
                                                   }
                                                   addr1973:
                                                   _loc3_.oldClickObject = null;
                                                   if(_loc27_)
                                                   {
                                                   }
                                                }
                                                if(_loc3_.oldClickObject != null)
                                                {
                                                   if(_loc26_ || Boolean(this))
                                                   {
                                                      addr1965:
                                                      _loc6_.changeBaseViewForSingleBillboard(BillboardObject(_loc3_.oldClickObject));
                                                      if(!_loc27_)
                                                      {
                                                         §§goto(addr1973);
                                                      }
                                                   }
                                                }
                                             }
                                             §§goto(addr1982);
                                          }
                                          _loc3_.oldClickObject = _loc3_.clickObject;
                                          §§goto(addr1982);
                                       }
                                       §§goto(addr1921);
                                    }
                                    §§goto(addr835);
                                 }
                                 addr1869:
                                 if(!§§pop())
                                 {
                                    if(!(_loc27_ && Boolean(this)))
                                    {
                                       §§goto(addr1877);
                                    }
                                 }
                              }
                              addr1899:
                              if(!§§pop())
                              {
                                 if(!(_loc27_ && Boolean(param1)))
                                 {
                                    addr1907:
                                    §§pop();
                                    if(_loc26_)
                                    {
                                       §§goto(addr1910);
                                    }
                                    §§goto(addr1965);
                                 }
                                 §§goto(addr1912);
                              }
                              §§goto(addr1921);
                           }
                           §§push(§§pop() is DecorationFieldObject);
                           if(_loc26_ || Boolean(param1))
                           {
                              §§push(§§pop());
                              if(_loc26_)
                              {
                                 §§goto(addr1869);
                              }
                              §§goto(addr1899);
                           }
                           §§goto(addr1907);
                        }
                        addr749:
                        if(_loc8_.userLevel >= _loc9_.expansionBuyUnlockLevel)
                        {
                           if(_loc26_)
                           {
                              §§push(_loc3_.clickObject);
                              if(_loc26_)
                              {
                              }
                              §§goto(addr760);
                           }
                           §§goto(addr1910);
                        }
                        §§goto(addr785);
                     }
                     §§push(_loc3_.clickObject);
                     if(!(_loc27_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() is ExpansionFieldObject);
                        if(!(_loc27_ && Boolean(param1)))
                        {
                           §§push(§§pop());
                           if(!_loc27_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc27_ && Boolean(this)))
                                 {
                                    §§pop();
                                    if(!_loc27_)
                                    {
                                       §§push(_loc7_.shiftIsPressed);
                                       if(_loc26_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc26_ || Boolean(param1))
                                          {
                                          }
                                       }
                                    }
                                    §§goto(addr1880);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(!_loc27_)
                                 {
                                    §§goto(addr749);
                                 }
                                 §§goto(addr1934);
                              }
                              §§goto(addr760);
                           }
                           §§goto(addr1899);
                        }
                        §§goto(addr1912);
                     }
                  }
                  addr827:
                  §§push(!§§pop());
                  if(_loc26_ || Boolean(this))
                  {
                     addr835:
                     if(§§pop())
                     {
                        if(!(_loc27_ && Boolean(_loc3_)))
                        {
                           sendNotification(ApplicationNotificationConstants.BOULDER_CLICKED,_loc3_.clickObject);
                           if(!_loc27_)
                           {
                              return;
                           }
                        }
                        else
                        {
                           addr875:
                           _loc10_ = BillboardObject(_loc3_.clickObject);
                           if(!_loc27_)
                           {
                              §§push(_loc6_.isBaseViewEnabled);
                              if(!(_loc27_ && Boolean(_loc3_)))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc26_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc10_.billboardObjectVo);
                                       if(!_loc27_)
                                       {
                                          §§push(§§pop().isConnectedToStreet);
                                          if(_loc26_)
                                          {
                                             §§push(§§pop());
                                             if(_loc26_)
                                             {
                                                §§push(§§pop());
                                                if(_loc26_ || Boolean(_loc2_))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(_loc26_)
                                                      {
                                                         §§pop();
                                                         if(!(_loc27_ && Boolean(this)))
                                                         {
                                                            §§push(_loc3_.clickObject);
                                                            if(!_loc27_)
                                                            {
                                                               §§push(§§pop() is SpecialFieldObject);
                                                               if(_loc27_ && Boolean(_loc3_))
                                                               {
                                                               }
                                                            }
                                                            addr1580:
                                                            addr1583:
                                                            §§push((§§pop() as BillboardObject).billboardObjectVo.isExpansionObject);
                                                            if(!_loc27_)
                                                            {
                                                               if(!§§pop())
                                                               {
                                                                  if(_loc26_ || Boolean(param1))
                                                                  {
                                                                     addr1594:
                                                                     §§push(_loc10_ is ResidentialFieldObject);
                                                                     if(_loc26_)
                                                                     {
                                                                     }
                                                                     addr1671:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc27_ && Boolean(_loc2_))
                                                                        {
                                                                        }
                                                                        addr1721:
                                                                        §§push(_loc7_.shiftIsPressed);
                                                                        if(!(_loc27_ && Boolean(this)))
                                                                        {
                                                                           addr1730:
                                                                           §§push(!§§pop());
                                                                           if(_loc26_)
                                                                           {
                                                                           }
                                                                           addr1820:
                                                                           §§pop();
                                                                           if(_loc26_)
                                                                           {
                                                                              addr1828:
                                                                              §§push(_loc7_.shiftIsPressed);
                                                                              if(!_loc27_)
                                                                              {
                                                                                 addr1827:
                                                                                 §§push(!§§pop());
                                                                              }
                                                                              if(§§pop())
                                                                              {
                                                                                 if(!_loc27_)
                                                                                 {
                                                                                    addr1831:
                                                                                    this.openAcademyPopup(_loc3_.clickObject as AcademyFieldObject);
                                                                                    if(_loc27_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 addr1852:
                                                                              }
                                                                           }
                                                                           _loc10_.invalidateEstablishedManager();
                                                                           §§goto(addr1852);
                                                                        }
                                                                        addr1733:
                                                                        if(§§pop())
                                                                        {
                                                                           if(!(_loc27_ && Boolean(this)))
                                                                           {
                                                                              addr1741:
                                                                              this.openShopPopup(_loc3_.clickObject as ShopFieldObject);
                                                                              if(_loc27_ && Boolean(_loc2_))
                                                                              {
                                                                              }
                                                                              addr1783:
                                                                              §§push(_loc7_.shiftIsPressed);
                                                                              if(!(_loc27_ && Boolean(_loc3_)))
                                                                              {
                                                                                 addr1792:
                                                                                 §§push(!§§pop());
                                                                                 if(!_loc27_)
                                                                                 {
                                                                                    addr1795:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(!(_loc27_ && Boolean(_loc2_)))
                                                                                       {
                                                                                          addr1803:
                                                                                          this.openDepartmentPopup(_loc3_.clickObject as InfrastructureBuildingFieldObject);
                                                                                          if(_loc26_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    §§push(_loc10_ is AcademyFieldObject);
                                                                                    if(_loc26_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr1820);
                                                                                 }
                                                                                 §§goto(addr1827);
                                                                              }
                                                                              if(§§pop())
                                                                              {
                                                                                 if(!_loc27_)
                                                                                 {
                                                                                    §§goto(addr1820);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1828);
                                                                           }
                                                                        }
                                                                        §§push(_loc10_ is InfrastructureBuildingFieldObject);
                                                                        if(!(_loc27_ && Boolean(param1)))
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(_loc26_ || Boolean(param1))
                                                                           {
                                                                              addr1772:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc26_)
                                                                                 {
                                                                                    addr1775:
                                                                                    §§pop();
                                                                                    if(_loc26_ || Boolean(_loc2_))
                                                                                    {
                                                                                       §§goto(addr1783);
                                                                                    }
                                                                                    §§goto(addr1828);
                                                                                 }
                                                                                 §§goto(addr1827);
                                                                              }
                                                                              §§goto(addr1795);
                                                                           }
                                                                        }
                                                                        §§goto(addr1783);
                                                                     }
                                                                     addr1692:
                                                                     §§push(_loc10_ is ShopFieldObject);
                                                                     if(_loc26_ || Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                     §§goto(addr1792);
                                                                  }
                                                                  addr1679:
                                                                  this.openProductionPopup(_loc3_.clickObject as ProductionFieldObject);
                                                                  if(!(_loc27_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§goto(addr1692);
                                                                  }
                                                                  §§goto(addr1795);
                                                               }
                                                               addr1839:
                                                               (_loc10_ as IBuildUpManagerImplementation).invalidateBuildUpManager();
                                                               if(_loc26_ || Boolean(_loc2_))
                                                               {
                                                                  §§goto(addr1820);
                                                               }
                                                               §§goto(addr1852);
                                                            }
                                                            §§push(§§pop());
                                                            if(_loc26_ || Boolean(_loc3_))
                                                            {
                                                            }
                                                            §§goto(addr1783);
                                                         }
                                                         addr1464:
                                                         _loc10_.invalidateIconStateManager(true);
                                                         if(_loc26_ || Boolean(_loc3_))
                                                         {
                                                            addr1474:
                                                            §§push(_loc10_.billboardObjectVo);
                                                            if(_loc26_ || Boolean(this))
                                                            {
                                                               addr1483:
                                                               §§pop().userInteractionLocked = true;
                                                               if(_loc26_ || Boolean(param1))
                                                               {
                                                                  addr1492:
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr1550:
                                                               §§push(§§pop().isReadyForMasteryTraitSelection);
                                                               if(!_loc27_)
                                                               {
                                                                  addr1553:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc26_)
                                                                     {
                                                                        addr1560:
                                                                        _loc21_ = (_loc10_ as ResidentialFieldObject).residentialFieldObjectVo.buildingDTO.currentMasteryBonus;
                                                                        addr1556:
                                                                        if(_loc26_ || Boolean(this))
                                                                        {
                                                                           facade.sendNotification(ApplicationNotificationConstants.OPEN_MASTERY_TRAIT_SELECTION_LAYER,_loc21_.configBonusId);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr1594);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr1580);
                                                                     §§push(_loc3_.clickObject);
                                                                  }
                                                                  §§goto(addr1580);
                                                               }
                                                               §§goto(addr1828);
                                                            }
                                                            §§goto(addr1839);
                                                         }
                                                         §§goto(addr1852);
                                                      }
                                                      addr1137:
                                                      if(§§pop())
                                                      {
                                                         if(_loc26_)
                                                         {
                                                            addr1140:
                                                            sendNotification(ApplicationNotificationConstants.START_MYSTERYBUILDING_UNWRAP,_loc10_);
                                                            if(!_loc26_)
                                                            {
                                                               §§goto(addr1783);
                                                            }
                                                            else
                                                            {
                                                               addr1147:
                                                            }
                                                            §§goto(addr1839);
                                                         }
                                                         else
                                                         {
                                                            addr1432:
                                                            §§push(_loc10_.billboardObjectVo);
                                                            if(_loc26_ || Boolean(_loc2_))
                                                            {
                                                               addr1441:
                                                               (§§pop() as IEventDrop).currentEventLocaleId = _loc2_.currentRunningEventQuestLocaleId;
                                                               if(_loc26_)
                                                               {
                                                                  addr1448:
                                                                  sendNotification(ApplicationNotificationConstants.PREPARE_BILLBOARDOBJECT_FLOATERMANAGER,_loc10_);
                                                                  if(!_loc27_)
                                                                  {
                                                                     _loc10_.invalidateInformationFloaterManager();
                                                                     if(_loc26_ || Boolean(this))
                                                                     {
                                                                        §§goto(addr1464);
                                                                     }
                                                                     §§goto(addr1556);
                                                                  }
                                                                  §§goto(addr1831);
                                                               }
                                                               §§goto(addr1803);
                                                            }
                                                            §§goto(addr1583);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(_loc10_.billboardObjectVo);
                                                         if(_loc26_ || Boolean(this))
                                                         {
                                                            §§push(§§pop().isHarvestReady);
                                                            if(!_loc27_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc26_)
                                                                  {
                                                                     §§push(_loc10_.billboardObjectVo);
                                                                     if(!_loc27_)
                                                                     {
                                                                        §§push(§§pop().isReadyForMasteryTraitSelection);
                                                                        if(!(_loc27_ && Boolean(_loc3_)))
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(!(_loc27_ && Boolean(this)))
                                                                              {
                                                                                 §§push((_loc10_ as ResidentialFieldObject).residentialFieldObjectVo);
                                                                                 if(!(_loc27_ && Boolean(_loc2_)))
                                                                                 {
                                                                                    _loc18_ = §§pop().buildingDTO.currentMasteryBonus;
                                                                                    if(!_loc27_)
                                                                                    {
                                                                                       facade.sendNotification(ApplicationNotificationConstants.OPEN_MASTERY_TRAIT_SELECTION_LAYER,_loc18_.configBonusId);
                                                                                    }
                                                                                    §§goto(addr1492);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr1560);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr1226:
                                                                                 §§push(_loc10_.billboardObjectVo);
                                                                                 if(!(_loc27_ && Boolean(param1)))
                                                                                 {
                                                                                    §§push(§§pop() is IEventDrop);
                                                                                    if(!_loc27_)
                                                                                    {
                                                                                       addr1239:
                                                                                       if(§§pop())
                                                                                       {
                                                                                          if(_loc26_ || Boolean(_loc3_))
                                                                                          {
                                                                                             §§push(_loc10_ is ProductionFieldObject);
                                                                                             if(_loc26_)
                                                                                             {
                                                                                                §§push(§§pop());
                                                                                                if(!(_loc27_ && Boolean(param1)))
                                                                                                {
                                                                                                   if(§§pop())
                                                                                                   {
                                                                                                      addr1424:
                                                                                                      if(_loc26_ || Boolean(_loc2_))
                                                                                                      {
                                                                                                         §§pop();
                                                                                                         if(_loc26_)
                                                                                                         {
                                                                                                            §§push(_loc2_.currentRunningEventQuestLocaleId);
                                                                                                            if(_loc26_)
                                                                                                            {
                                                                                                               §§push("");
                                                                                                               if(!_loc27_)
                                                                                                               {
                                                                                                                  §§push(§§pop() == §§pop());
                                                                                                                  if(_loc26_)
                                                                                                                  {
                                                                                                                     addr1281:
                                                                                                                     §§push(!§§pop());
                                                                                                                     if(_loc27_)
                                                                                                                     {
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                               addr1413:
                                                                                                               §§push(§§pop() == §§pop());
                                                                                                               if(_loc26_ || Boolean(_loc2_))
                                                                                                               {
                                                                                                                  §§push(!§§pop());
                                                                                                                  if(_loc26_)
                                                                                                                  {
                                                                                                                  }
                                                                                                                  addr1656:
                                                                                                                  §§pop();
                                                                                                                  if(!_loc27_)
                                                                                                                  {
                                                                                                                     §§push(_loc7_.shiftIsPressed);
                                                                                                                     if(_loc26_)
                                                                                                                     {
                                                                                                                        addr1663:
                                                                                                                        §§push(!§§pop());
                                                                                                                        if(_loc26_ || Boolean(_loc3_))
                                                                                                                        {
                                                                                                                           §§goto(addr1671);
                                                                                                                        }
                                                                                                                        §§goto(addr1733);
                                                                                                                     }
                                                                                                                  }
                                                                                                                  §§goto(addr1820);
                                                                                                               }
                                                                                                               §§goto(addr1730);
                                                                                                            }
                                                                                                            addr1412:
                                                                                                            §§goto(addr1413);
                                                                                                            §§push("");
                                                                                                         }
                                                                                                      }
                                                                                                      if(§§pop())
                                                                                                      {
                                                                                                         if(_loc26_ || Boolean(param1))
                                                                                                         {
                                                                                                            §§goto(addr1432);
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            addr1533:
                                                                                                            this.inaugurateBuilding(_loc10_,_loc7_.shiftIsPressed);
                                                                                                            if(_loc26_ || Boolean(_loc2_))
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   if(§§pop())
                                                                                                   {
                                                                                                      if(!(_loc27_ && Boolean(param1)))
                                                                                                      {
                                                                                                         var _loc22_:int = 0;
                                                                                                         if(!(_loc27_ && Boolean(this)))
                                                                                                         {
                                                                                                            for each(_loc19_ in _loc10_.billboardObjectVo.activePhases)
                                                                                                            {
                                                                                                               if(!(_loc27_ && Boolean(this)))
                                                                                                               {
                                                                                                                  var _loc24_:int = 0;
                                                                                                                  if(_loc26_)
                                                                                                                  {
                                                                                                                     for each(_loc20_ in _loc19_.config.listEntryOutputs)
                                                                                                                     {
                                                                                                                        §§push(_loc20_.goodConfig);
                                                                                                                        if(!_loc27_)
                                                                                                                        {
                                                                                                                           §§push(§§pop() == null);
                                                                                                                           if(!(_loc27_ && Boolean(param1)))
                                                                                                                           {
                                                                                                                              §§push(!§§pop());
                                                                                                                              if(!_loc27_)
                                                                                                                              {
                                                                                                                                 if(§§pop())
                                                                                                                                 {
                                                                                                                                    if(_loc27_)
                                                                                                                                    {
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                                 addr1370:
                                                                                                                                 if(§§pop())
                                                                                                                                 {
                                                                                                                                    if(!_loc27_)
                                                                                                                                    {
                                                                                                                                       (_loc10_.billboardObjectVo as IEventDrop).currentEventLocaleId = _loc2_.currentRunningEventQuestLocaleId;
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                                 continue;
                                                                                                                              }
                                                                                                                              §§pop();
                                                                                                                              if(_loc27_)
                                                                                                                              {
                                                                                                                                 continue;
                                                                                                                              }
                                                                                                                              §§push(_loc20_.goodConfig);
                                                                                                                           }
                                                                                                                           addr1369:
                                                                                                                           §§goto(addr1370);
                                                                                                                           §§push(§§pop());
                                                                                                                        }
                                                                                                                        §§push(§§pop().isEventGood);
                                                                                                                        if(!(_loc27_ && Boolean(param1)))
                                                                                                                        {
                                                                                                                           §§goto(addr1369);
                                                                                                                        }
                                                                                                                        §§goto(addr1370);
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         if(_loc26_)
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr1474);
                                                                                                      }
                                                                                                      §§goto(addr1783);
                                                                                                   }
                                                                                                   else
                                                                                                   {
                                                                                                      §§push(_loc10_ is ResidentialFieldObject);
                                                                                                      if(!_loc27_)
                                                                                                      {
                                                                                                         §§push(§§pop());
                                                                                                         if(!_loc27_)
                                                                                                         {
                                                                                                            addr1399:
                                                                                                            if(§§pop())
                                                                                                            {
                                                                                                               if(!(_loc27_ && Boolean(_loc2_)))
                                                                                                               {
                                                                                                                  addr1407:
                                                                                                                  §§pop();
                                                                                                                  if(!_loc27_)
                                                                                                                  {
                                                                                                                     §§goto(addr1412);
                                                                                                                     §§push(_loc2_.currentRunningEventQuestLocaleId);
                                                                                                                  }
                                                                                                                  §§goto(addr1803);
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr1424);
                                                                                                         }
                                                                                                         addr1602:
                                                                                                         if(§§pop())
                                                                                                         {
                                                                                                            if(_loc27_ && Boolean(param1))
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                         addr1625:
                                                                                                         if(§§pop())
                                                                                                         {
                                                                                                            if(_loc26_)
                                                                                                            {
                                                                                                               addr1628:
                                                                                                               sendNotification(ApplicationNotificationConstants.OPEN_RESIDENTIALBOOK,{"residential":(_loc10_ as ResidentialFieldObject).residentialFieldObjectVo});
                                                                                                               if(_loc27_ && Boolean(param1))
                                                                                                               {
                                                                                                               }
                                                                                                               §§goto(addr1733);
                                                                                                            }
                                                                                                            §§goto(addr1730);
                                                                                                         }
                                                                                                         §§push(_loc10_ is ProductionFieldObject);
                                                                                                         if(!_loc27_)
                                                                                                         {
                                                                                                            §§push(§§pop());
                                                                                                            if(_loc26_)
                                                                                                            {
                                                                                                               if(§§pop())
                                                                                                               {
                                                                                                                  if(!_loc27_)
                                                                                                                  {
                                                                                                                     §§goto(addr1656);
                                                                                                                  }
                                                                                                               }
                                                                                                               §§goto(addr1594);
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1663);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr1553);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1795);
                                                                                          }
                                                                                          §§goto(addr1560);
                                                                                       }
                                                                                       §§goto(addr1448);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr1500:
                                                                                       if(!§§pop())
                                                                                       {
                                                                                          if(_loc26_ || Boolean(_loc3_))
                                                                                          {
                                                                                             §§push(_loc10_.billboardObjectVo);
                                                                                             if(_loc26_ || Boolean(param1))
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr1580);
                                                                                          }
                                                                                          §§goto(addr1783);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1441);
                                                                              }
                                                                              §§goto(addr1839);
                                                                           }
                                                                           else
                                                                           {
                                                                              sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_HARVESTPHASE_PROCESS,{"vo":_loc10_.billboardObjectVo});
                                                                              if(!(_loc27_ && Boolean(_loc3_)))
                                                                              {
                                                                                 _loc4_.playBuildingClick();
                                                                                 if(!_loc27_)
                                                                                 {
                                                                                    §§goto(addr1226);
                                                                                 }
                                                                                 addr1618:
                                                                                 §§push(_loc7_.shiftIsPressed);
                                                                                 if(!_loc27_)
                                                                                 {
                                                                                    §§push(!§§pop());
                                                                                    if(!_loc27_)
                                                                                    {
                                                                                       §§goto(addr1625);
                                                                                    }
                                                                                    §§goto(addr1775);
                                                                                 }
                                                                                 §§goto(addr1733);
                                                                              }
                                                                           }
                                                                           §§goto(addr1448);
                                                                        }
                                                                        addr1610:
                                                                        §§pop();
                                                                        if(!(_loc27_ && Boolean(param1)))
                                                                        {
                                                                           §§goto(addr1618);
                                                                        }
                                                                        §§goto(addr1721);
                                                                     }
                                                                  }
                                                                  §§goto(addr1679);
                                                               }
                                                               else
                                                               {
                                                                  §§push(_loc10_.billboardObjectVo);
                                                                  if(_loc26_)
                                                                  {
                                                                  }
                                                               }
                                                               §§push(§§pop().isReadyToInaugurate);
                                                               if(_loc26_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                               §§goto(addr1610);
                                                            }
                                                            §§goto(addr1730);
                                                         }
                                                         addr1497:
                                                         §§push(§§pop().isHarvestReady);
                                                         if(!_loc27_)
                                                         {
                                                            §§goto(addr1500);
                                                         }
                                                      }
                                                      §§goto(addr1828);
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!_loc27_)
                                                      {
                                                         _loc6_.changeBaseViewForSingleBillboard(_loc10_);
                                                         if(!(_loc27_ && Boolean(param1)))
                                                         {
                                                            if(_loc3_.oldClickObject != null)
                                                            {
                                                               if(_loc26_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                               §§goto(addr1147);
                                                            }
                                                            addr999:
                                                            _loc3_.oldClickObject = _loc3_.clickObject;
                                                            if(_loc27_)
                                                            {
                                                            }
                                                            §§goto(addr1628);
                                                         }
                                                         §§goto(addr1533);
                                                      }
                                                      addr1030:
                                                      §§push(_loc10_.billboardObjectVo);
                                                      if(_loc26_)
                                                      {
                                                      }
                                                      §§goto(addr1483);
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(!(_loc27_ && Boolean(_loc2_)))
                                                   {
                                                      §§pop();
                                                      if(_loc26_)
                                                      {
                                                         §§goto(addr1721);
                                                      }
                                                      §§goto(addr1839);
                                                   }
                                                   §§goto(addr1795);
                                                }
                                                §§goto(addr1721);
                                             }
                                          }
                                          §§push(§§pop());
                                          if(_loc26_)
                                          {
                                             §§goto(addr1602);
                                          }
                                          §§goto(addr1772);
                                       }
                                       §§push(§§pop().openConstructionLayer);
                                       if(_loc26_)
                                       {
                                          §§push(§§pop());
                                          if(!_loc27_)
                                          {
                                             §§push(§§pop());
                                             if(!_loc27_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!_loc27_)
                                                   {
                                                      §§pop();
                                                      if(!_loc27_)
                                                      {
                                                         §§push(_loc7_.shiftIsPressed);
                                                         if(_loc26_)
                                                         {
                                                            addr1053:
                                                            §§push(!§§pop());
                                                            if(_loc26_ || Boolean(_loc3_))
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr1239);
                                                      }
                                                      §§goto(addr1628);
                                                   }
                                                   addr1129:
                                                   §§push(§§pop());
                                                   if(!(_loc27_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr1137);
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc26_)
                                                   {
                                                      §§push(_loc10_ is MysteryBuildingFieldObject);
                                                      if(!_loc27_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc27_)
                                                            {
                                                               sendNotification(MiniLayerConstants.OPEN_MINI_MYSTERY_CONSTRUCTION,_loc10_);
                                                               if(!(_loc27_ && Boolean(_loc3_)))
                                                               {
                                                                  addr1092:
                                                               }
                                                               §§goto(addr1730);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1140);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            sendNotification(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,_loc10_);
                                                            if(_loc26_)
                                                            {
                                                               §§goto(addr1092);
                                                            }
                                                            §§goto(addr1839);
                                                         }
                                                         §§goto(addr1147);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr1424);
                                                      }
                                                   }
                                                   §§goto(addr1721);
                                                }
                                                else
                                                {
                                                   §§push(_loc10_ is MysteryBuildingFieldObject);
                                                   if(!_loc27_)
                                                   {
                                                      §§push(§§pop());
                                                      if(!(_loc27_ && Boolean(_loc2_)))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc27_ && Boolean(param1)))
                                                            {
                                                               §§pop();
                                                               if(_loc26_ || Boolean(param1))
                                                               {
                                                               }
                                                               §§goto(addr1741);
                                                            }
                                                            §§goto(addr1281);
                                                         }
                                                         §§goto(addr1137);
                                                      }
                                                   }
                                                }
                                             }
                                             §§goto(addr1399);
                                          }
                                          §§goto(addr1610);
                                       }
                                       §§goto(addr1407);
                                    }
                                    _loc17_ = BillboardObject(_loc3_.oldClickObject);
                                    if(_loc26_ || Boolean(this))
                                    {
                                       _loc6_.changeBaseViewForSingleBillboard(_loc17_);
                                       if(_loc26_ || Boolean(param1))
                                       {
                                          _loc3_.oldClickObject = null;
                                       }
                                    }
                                    §§goto(addr999);
                                 }
                                 §§push(_loc10_.billboardObjectVo);
                                 if(!(_loc27_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop().isConnectedToStreet);
                                    if(_loc26_ || Boolean(_loc3_))
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc27_ && Boolean(this)))
                                          {
                                             §§goto(addr1030);
                                          }
                                          §§goto(addr1730);
                                       }
                                       §§goto(addr1852);
                                    }
                                    §§goto(addr1053);
                                 }
                                 §§goto(addr1497);
                              }
                              if(§§pop())
                              {
                                 if(!(_loc27_ && Boolean(param1)))
                                 {
                                    §§goto(addr1533);
                                 }
                              }
                              else
                              {
                                 §§push(_loc10_.billboardObjectVo);
                                 if(!_loc27_)
                                 {
                                    §§goto(addr1550);
                                 }
                                 §§goto(addr1580);
                              }
                              §§goto(addr1839);
                           }
                           §§push(_loc10_.billboardObjectVo);
                           if(_loc26_)
                           {
                              §§push(§§pop().isHarvestReady);
                              if(_loc26_)
                              {
                                 §§goto(addr1129);
                              }
                              §§goto(addr1137);
                           }
                           §§goto(addr1550);
                        }
                     }
                     else
                     {
                        §§push(_loc3_.clickObject);
                        if(_loc26_)
                        {
                           §§push(§§pop() is IBuildUpManagerImplementation);
                           if(!(_loc27_ && Boolean(_loc2_)))
                           {
                              addr872:
                              if(§§pop())
                              {
                                 if(_loc26_)
                                 {
                                    §§goto(addr875);
                                 }
                                 else
                                 {
                                    addr1910:
                                    §§push(_loc3_.clickObject);
                                 }
                              }
                              else
                              {
                                 §§push(_loc3_.clickObject);
                                 if(_loc26_)
                                 {
                                 }
                              }
                              §§goto(addr1912);
                           }
                           addr1877:
                           §§pop();
                           if(_loc26_)
                           {
                              addr1880:
                              §§push(_loc3_.clickObject);
                              if(_loc26_ || Boolean(_loc2_))
                              {
                              }
                              §§goto(addr1912);
                           }
                           §§goto(addr1910);
                        }
                        §§push(§§pop() is CinemaFieldObject);
                        if(_loc26_ || Boolean(_loc3_))
                        {
                        }
                        addr1921:
                        if(§§pop())
                        {
                           if(!_loc27_)
                           {
                              §§goto(addr1926);
                              §§push(_loc6_.isBaseViewEnabled);
                           }
                           §§goto(addr1934);
                        }
                        §§goto(addr1982);
                     }
                     addr1982:
                     return;
                  }
                  §§goto(addr872);
               }
               §§push((§§pop() as BoulderFieldObject).boulderObjectVo.userInteractionLocked);
               if(!_loc27_)
               {
                  §§goto(addr827);
               }
               §§goto(addr872);
            }
         }
         facade.sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
         if(!_loc27_)
         {
            §§push(_loc3_.clickObject);
            if(!(_loc27_ && Boolean(this)))
            {
               §§push(§§pop() is PlayfieldSwitchFieldObject);
               if(!(_loc27_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc26_ || Boolean(_loc3_))
                     {
                        sendNotification(ApplicationNotificationConstants.PLAYFIELD_SWITCH_FIELD_OBJECT_CLICKED,_loc3_.clickObject);
                        if(_loc27_ && Boolean(param1))
                        {
                        }
                        §§goto(addr196);
                     }
                     addr210:
                     _loc11_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                     for each(_loc12_ in _loc11_.expansionList)
                     {
                        if(_loc26_)
                        {
                           _loc24_ = 0;
                           if(_loc26_)
                           {
                              var _loc25_:* = _loc12_.expansionFieldObjectVo.temporaryAdded;
                              loop1:
                              while(true)
                              {
                                 for each(_loc13_ in _loc25_)
                                 {
                                    if(_loc13_ == (_loc3_.clickObject as BillboardObject).billboardObjectVo)
                                    {
                                       if(!_loc26_)
                                       {
                                          break loop1;
                                       }
                                       if(_loc5_.isBuyableExpansions(_loc12_.expansionFieldObjectVo.configPlayfieldItemVo.id))
                                       {
                                          if(_loc26_)
                                          {
                                             facade.sendNotification(MiniLayerConstants.OPEN_MINI_EXPANSION,_loc12_);
                                             if(_loc26_ || Boolean(param1))
                                             {
                                                break loop1;
                                             }
                                          }
                                       }
                                    }
                                    continue loop1;
                                 }
                              }
                              return;
                           }
                        }
                     }
                     return;
                  }
                  §§push(_loc3_.clickObject);
                  if(_loc27_ && Boolean(this))
                  {
                  }
                  §§goto(addr196);
               }
               §§goto(addr193);
            }
            §§goto(addr184);
         }
         §§goto(addr205);
      }
      
      private function inaugurateBuilding(param1:BillboardObject, param2:Boolean) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:ConfigPhaseDTO = null;
         if(_loc4_)
         {
            §§push(param1 is ResidentialFieldObject);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§pop();
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     addr52:
                     sendNotification(ApplicationNotificationConstants.CHECK_RESIDENT_SELECTION,param1 as ResidentialFieldObject);
                     return;
                     addr59:
                  }
               }
               addr49:
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     §§goto(addr52);
                  }
                  §§goto(addr59);
               }
               else
               {
                  _loc3_ = param1.billboardObjectVo.inaugurationPhase;
                  if(!_loc5_)
                  {
                     §§push(param1.billboardObjectVo);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§pop().informationFloaterPhase = _loc3_;
                        if(_loc4_ || param2)
                        {
                           param1.invalidateInformationFloaterManager();
                           if(_loc4_ || Boolean(this))
                           {
                              if(OptionsGlobalVariables.getInstance().showDropIcons)
                              {
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                              addr133:
                              §§push(param1.billboardObjectVo);
                           }
                           if(_loc3_ != null)
                           {
                              if(!_loc5_)
                              {
                                 facade.sendNotification(ApplicationNotificationConstants.EVALUATE_DROPS,{
                                    "tO":param1,
                                    "cP":_loc3_
                                 });
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                                 addr161:
                                 sendNotification(ApplicationNotificationConstants.SPAWN_INAUGURATE_CITIZEN,param1.billboardObjectVo);
                                 if(_loc4_)
                                 {
                                    addr169:
                                    sendNotification(ApplicationNotificationConstants.CELEBRATING_CITIZEN,param1.billboardObjectVo);
                                 }
                              }
                           }
                           §§goto(addr133);
                        }
                     }
                     §§pop().userInteractionLocked = true;
                     if(_loc5_)
                     {
                     }
                     §§goto(addr161);
                  }
                  sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_INAUGURATE,{"vo":param1.billboardObjectVo});
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§goto(addr161);
                  }
                  §§goto(addr169);
               }
            }
            addr48:
            §§goto(addr49);
            §§push(!§§pop());
         }
         §§push(param2);
         if(!_loc5_)
         {
            §§goto(addr48);
         }
         §§goto(addr49);
      }
      
      private function openShopPopup(param1:ShopFieldObject) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(_loc4_ || Boolean(_loc2_))
         {
            _loc2_.modal = true;
            if(_loc4_ || Boolean(this))
            {
               _loc2_.viewClass = ShopPopup;
               if(_loc4_ || Boolean(this))
               {
               }
            }
            _loc2_.mediatorClass = ShopBookMediator;
            if(!(_loc5_ && _loc3_))
            {
               _loc2_.mediatorName = ShopBookMediator.NAME;
            }
         }
         var _loc3_:MainLayerProxy = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
         if(!_loc5_)
         {
            _loc2_.data = _loc3_.getShopDetailViewVo(param1.shopFieldObjectVo);
            if(_loc5_)
            {
            }
            §§goto(addr97);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
         addr97:
      }
      
      private function openProductionPopup(param1:ProductionFieldObject) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         var _loc3_:MainLayerProxy = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
         if(_loc4_)
         {
            _loc2_.modal = true;
            if(_loc4_)
            {
            }
            §§goto(addr87);
         }
         _loc2_.viewClass = ProductionPopup;
         if(!_loc5_)
         {
            _loc2_.mediatorClass = ProductionPopupMediator;
            if(_loc4_ || Boolean(this))
            {
               _loc2_.mediatorName = ProductionPopupMediator.NAME;
               if(_loc5_)
               {
               }
            }
            _loc2_.data = _loc3_.getProductionDetailViewVo(param1.productionFieldObjectVo);
            if(_loc5_ && Boolean(_loc3_))
            {
            }
            §§goto(addr87);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
         addr87:
      }
      
      private function openDepartmentPopup(param1:InfrastructureBuildingFieldObject) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(_loc5_ || Boolean(param1))
         {
            _loc2_.modal = true;
            if(_loc4_)
            {
            }
            §§goto(addr37);
         }
         _loc2_.viewClass = EmergencyDepartmentBook;
         if(_loc5_)
         {
            addr37:
            _loc2_.mediatorClass = EmergencyDepartmentBookMediator;
            if(!_loc4_)
            {
               addr49:
               _loc2_.mediatorName = EmergencyDepartmentBookMediator.NAME;
            }
            var _loc3_:Object = {};
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               _loc3_.index = DepartmentTabProxy.DEPARTMENT_INDEX;
               if(!(_loc4_ && Boolean(param1)))
               {
                  _loc3_.cat = param1.emergencyFieldObjectVo.department[0];
                  if(_loc5_)
                  {
                  }
               }
               _loc2_.data = _loc3_;
               if(_loc5_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
               }
            }
            return;
         }
         §§goto(addr49);
      }
      
      private function openAcademyPopup(param1:AcademyFieldObject) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(_loc4_)
         {
            _loc2_.modal = true;
            if(!_loc3_)
            {
               _loc2_.mediatorName = SchoolBookMediator.NAME;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr88);
            }
            _loc2_.mediatorClass = SchoolBookMediator;
            if(!_loc3_)
            {
               _loc2_.viewClass = SchoolBook;
               if(_loc4_)
               {
                  _loc2_.data = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               §§goto(addr88);
            }
         }
         sendNotification(VirtualTaskNotificationInterest.ACADEMY_LAYER_OPENED);
         if(_loc4_ || Boolean(param1))
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
         }
         addr88:
      }
      
      private function evaluateDrops(param1:BillboardObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            TweenMax.killDelayedCallsTo(this.evaluateDrops);
            if(_loc3_ || _loc3_)
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_HARVESTPHASE_PROCESS,{"vo":param1.billboardObjectVo});
               if(_loc2_ && _loc2_)
               {
               }
               addr77:
               if(param1 is ScheduledDropFieldObject)
               {
                  if(_loc3_)
                  {
                     addr83:
                     (param1 as ScheduledDropFieldObject).scheduledDropFieldObjectVo.isAnimationPlaying = false;
                  }
               }
            }
            §§goto(addr89);
         }
         sendNotification(ApplicationNotificationConstants.PREPARE_BILLBOARDOBJECT_FLOATERMANAGER,param1);
         if(_loc3_ || _loc3_)
         {
            param1.invalidateInformationFloaterManager();
            if(!_loc2_)
            {
               §§goto(addr77);
            }
            addr89:
            return;
         }
         §§goto(addr83);
      }
   }
}

