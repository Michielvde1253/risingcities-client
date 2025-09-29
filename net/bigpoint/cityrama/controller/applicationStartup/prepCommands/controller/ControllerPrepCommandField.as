package net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.controller.applicationModes.destroy.ShowFloaterOnDestroyCommand;
   import net.bigpoint.cityrama.controller.field.BoulderClickedCommand;
   import net.bigpoint.cityrama.controller.field.CitySquareInfieldOperationCommand;
   import net.bigpoint.cityrama.controller.field.CreateClientFieldObjectsCommand;
   import net.bigpoint.cityrama.controller.field.DecoPlacedAnimationCommand;
   import net.bigpoint.cityrama.controller.field.EmergencyAnimationCommand;
   import net.bigpoint.cityrama.controller.field.FieldPanToEmergencyCommand;
   import net.bigpoint.cityrama.controller.field.GroundGeneratStreetsTexturesCommand;
   import net.bigpoint.cityrama.controller.field.GroundGenerateTexturesCommand;
   import net.bigpoint.cityrama.controller.field.MoveInAnimationCommand;
   import net.bigpoint.cityrama.controller.field.OnResidentSelected;
   import net.bigpoint.cityrama.controller.field.PlayfieldCleanCommand;
   import net.bigpoint.cityrama.controller.field.PlayfieldExpandCommand;
   import net.bigpoint.cityrama.controller.field.PlayfieldRedrawCommand;
   import net.bigpoint.cityrama.controller.field.PlayfieldSwitchFieldObjectClickedCommand;
   import net.bigpoint.cityrama.controller.field.ShowBoulderFloaterAndRemoveCommand;
   import net.bigpoint.cityrama.controller.field.ShowFloaterCommand;
   import net.bigpoint.cityrama.controller.field.ShowProductionAnimation;
   import net.bigpoint.cityrama.controller.field.ShowProductionStartedFloater;
   import net.bigpoint.cityrama.controller.field.ShowScheduledDropAnimationCommand;
   import net.bigpoint.cityrama.controller.infrastructure.emergency.CollectEmergencyRewardCommand;
   import net.bigpoint.cityrama.controller.mastery.CheckMasteryTraitSelectionCommand;
   import net.bigpoint.cityrama.controller.quest.CitySquareClickedCommand;
   import net.bigpoint.cityrama.controller.urbies.CelebratingCitizensCommand;
   import net.bigpoint.cityrama.controller.urbies.CitizenRebuildStreetmapCommand;
   import net.bigpoint.cityrama.controller.urbies.HandleEnterFrameCommand;
   import net.bigpoint.cityrama.controller.urbies.HandleTimerTickCommand;
   import net.bigpoint.cityrama.controller.urbies.RemoveAllUrbiesCommand;
   import net.bigpoint.cityrama.controller.urbies.TerrainChangedCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerCellChangedCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerDirectionChangedCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerFriendFoundCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerPathCompleteCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerPathFoundCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerPathNotPossibleCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerPathPausedCommand;
   import net.bigpoint.cityrama.controller.urbies.walker.WalkerPathResumedCommand;
   import net.bigpoint.cityrama.model.urbies.CitizenConstants;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ControllerPrepCommandField extends SimpleCommand
   {
      public function ControllerPrepCommandField()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            facade.registerCommand(ApplicationNotificationConstants.EVENTS_CHANGED,CitySquareInfieldOperationCommand);
            if(!_loc3_)
            {
               facade.registerCommand(ApplicationNotificationConstants.BUY_PLAYFIELD_EXTENSION,PlayfieldExpandCommand);
               if(!_loc3_)
               {
                  facade.registerCommand(ApplicationNotificationConstants.GROUND_GENERATE_STREETS_TEXTURES_COMMAND,GroundGeneratStreetsTexturesCommand);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     facade.registerCommand(ApplicationNotificationConstants.GROUND_GENERATE_TEXTURES_COMMAND,GroundGenerateTexturesCommand);
                     if(_loc2_ || _loc3_)
                     {
                        facade.registerCommand(ApplicationNotificationConstants.FIELD_DATA_CHANGED,PlayfieldCleanCommand);
                        if(!(_loc3_ && _loc2_))
                        {
                           facade.registerCommand(ApplicationNotificationConstants.FIELD_REDRAW,PlayfieldRedrawCommand);
                           if(!_loc3_)
                           {
                              facade.registerCommand(ApplicationNotificationConstants.CREATE_CLIENT_FIELD_OBJECTS,CreateClientFieldObjectsCommand);
                              if(_loc2_ || _loc3_)
                              {
                                 facade.registerCommand(ApplicationNotificationConstants.TIMER_TICK,HandleTimerTickCommand);
                                 if(_loc2_)
                                 {
                                    facade.registerCommand(ApplicationNotificationConstants.RENDER_TICK,HandleEnterFrameCommand);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       facade.registerCommand(ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED,TerrainChangedCommand);
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    addr158:
                                    facade.registerCommand(CitizenConstants.WALKER_PATH_FOUND,WalkerPathFoundCommand);
                                    if(_loc3_)
                                    {
                                    }
                                    addr322:
                                    facade.registerCommand(ApplicationNotificationConstants.SHOW_PRODUCTION_ANIMATION,ShowProductionAnimation);
                                    if(!_loc3_)
                                    {
                                       addr329:
                                       facade.registerCommand(ApplicationNotificationConstants.SHOW_INFO_FLOATER,ShowFloaterCommand);
                                       if(!_loc3_)
                                       {
                                          addr336:
                                          facade.registerCommand(ApplicationNotificationConstants.CITIZEN_REBUILD_STREETMAP,CitizenRebuildStreetmapCommand);
                                          if(_loc2_)
                                          {
                                          }
                                          addr371:
                                          facade.registerCommand(ApplicationNotificationConstants.SHOW_SCHEDULED_DROP_ANIMATION,ShowScheduledDropAnimationCommand);
                                       }
                                       §§goto(addr376);
                                    }
                                 }
                              }
                           }
                           addr315:
                           facade.registerCommand(ApplicationNotificationConstants.RESIDENT_SELECTED,OnResidentSelected);
                           if(!_loc3_)
                           {
                              §§goto(addr322);
                           }
                           §§goto(addr371);
                        }
                        facade.registerCommand(ApplicationNotificationConstants.COLLECT_EMERGENCY_REWARD,CollectEmergencyRewardCommand);
                        addr343:
                        if(_loc3_)
                        {
                        }
                        facade.registerCommand(ApplicationNotificationConstants.CHECK_MASTERY_TRAIT_SELECTION,CheckMasteryTraitSelectionCommand);
                        if(_loc2_)
                        {
                           §§goto(addr371);
                        }
                        §§goto(addr376);
                     }
                     facade.registerCommand(ApplicationNotificationConstants.REMOVE_ALL_URBIES,RemoveAllUrbiesCommand);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        facade.registerCommand(CitizenConstants.WALKER_DIRECTION_CHANGED,WalkerDirectionChangedCommand);
                        if(_loc2_ || _loc3_)
                        {
                           facade.registerCommand(CitizenConstants.WALKER_FRIEND_FOUND,WalkerFriendFoundCommand);
                           if(_loc2_ || _loc3_)
                           {
                              facade.registerCommand(CitizenConstants.WALKER_PATH_COMPLETE,WalkerPathCompleteCommand);
                              if(_loc2_)
                              {
                                 §§goto(addr158);
                              }
                              addr376:
                              return;
                           }
                           addr244:
                           facade.registerCommand(ApplicationNotificationConstants.SPAWN_EMERGENCY_CITIZEN,EmergencyAnimationCommand);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              addr256:
                              facade.registerCommand(ApplicationNotificationConstants.DECO_PLACED_INAUGURATE,DecoPlacedAnimationCommand);
                              if(!_loc3_)
                              {
                                 facade.registerCommand(ApplicationNotificationConstants.SHOW_FLOATER_ON_DESTROY,ShowFloaterOnDestroyCommand);
                                 if(!_loc3_)
                                 {
                                    addr270:
                                    facade.registerCommand(ApplicationNotificationConstants.SHOW_BOULDER_FLOATER_AND_REMOVE,ShowBoulderFloaterAndRemoveCommand);
                                    if(_loc2_)
                                    {
                                       addr277:
                                       facade.registerCommand(ApplicationNotificationConstants.SHOW_PRODUCTION_FLOATER,ShowProductionStartedFloater);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          facade.registerCommand(ApplicationNotificationConstants.CITYSQUARE_CLICKED,CitySquareClickedCommand);
                                          if(_loc2_ || Boolean(this))
                                          {
                                             facade.registerCommand(ApplicationNotificationConstants.PLAYFIELD_SWITCH_FIELD_OBJECT_CLICKED,PlayfieldSwitchFieldObjectClickedCommand);
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                          §§goto(addr315);
                                       }
                                    }
                                 }
                                 §§goto(addr343);
                              }
                              addr308:
                              facade.registerCommand(ApplicationNotificationConstants.BOULDER_CLICKED,BoulderClickedCommand);
                              if(_loc2_)
                              {
                                 §§goto(addr315);
                              }
                           }
                           §§goto(addr158);
                        }
                        §§goto(addr336);
                     }
                     §§goto(addr329);
                  }
                  facade.registerCommand(CitizenConstants.WALKER_PATH_NOT_POSSIBLE,WalkerPathNotPossibleCommand);
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr277);
               }
               addr232:
               facade.registerCommand(ApplicationNotificationConstants.CELEBRATING_CITIZEN,CelebratingCitizensCommand);
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr244);
               }
               §§goto(addr270);
            }
            facade.registerCommand(ApplicationNotificationConstants.FIELD_PANTO_EMERGENCY,FieldPanToEmergencyCommand);
            if(_loc2_)
            {
               §§goto(addr343);
            }
            §§goto(addr336);
         }
         facade.registerCommand(CitizenConstants.WALKER_PATH_PAUSED,WalkerPathPausedCommand);
         if(_loc2_ || Boolean(param1))
         {
            facade.registerCommand(CitizenConstants.WALKER_PATH_RESUMED,WalkerPathResumedCommand);
            if(!(_loc3_ && _loc3_))
            {
               facade.registerCommand(CitizenConstants.WALKER_CELL_CHANGED,WalkerCellChangedCommand);
               if(_loc2_ || _loc2_)
               {
                  facade.registerCommand(ApplicationNotificationConstants.SPAWN_INAUGURATE_CITIZEN,MoveInAnimationCommand);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr232);
                  }
                  §§goto(addr308);
               }
               §§goto(addr315);
            }
            §§goto(addr256);
         }
         §§goto(addr329);
      }
   }
}

