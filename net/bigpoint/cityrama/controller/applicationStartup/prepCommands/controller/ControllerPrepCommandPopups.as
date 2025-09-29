package net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.controller.architectBook.OpenItemInArchitectBookCommand;
   import net.bigpoint.cityrama.controller.assistants.OpenRentCollectorActivatedLayerCommand;
   import net.bigpoint.cityrama.controller.assistants.OpenRentCollectorLayerCommand;
   import net.bigpoint.cityrama.controller.bonusDay.OpenBonusDayActivatedLayerCommand;
   import net.bigpoint.cityrama.controller.boosterpackstore.BoosterpackBookAnimationCommand;
   import net.bigpoint.cityrama.controller.boosterpackstore.BoosterpackBookContentChangeCommand;
   import net.bigpoint.cityrama.controller.cinema.OpenCinemaLayerCommand;
   import net.bigpoint.cityrama.controller.cityTreasury.CityTreasuryTabChangedCommand;
   import net.bigpoint.cityrama.controller.cityTreasury.OpenCityTreasuryCommand;
   import net.bigpoint.cityrama.controller.cityTreasury.OpenCurrencyPurchaseCommand;
   import net.bigpoint.cityrama.controller.cityTreasury.OpenGoodPurchaseCommand;
   import net.bigpoint.cityrama.controller.citysquare.OpenCitySquareEventSelectionCommand;
   import net.bigpoint.cityrama.controller.citysquare.OpenCitySquareQuestByIdCommand;
   import net.bigpoint.cityrama.controller.citysquare.OpenCitysquareRequestNewEventCommand;
   import net.bigpoint.cityrama.controller.construction.OpenConstructionLayerCommand;
   import net.bigpoint.cityrama.controller.departmentBook.DeactivateEmergencyFeatureCommand;
   import net.bigpoint.cityrama.controller.departmentBook.DepartmentBookTabChangeCommand;
   import net.bigpoint.cityrama.controller.departmentBook.DepartmentOpenAcademyPopupCommand;
   import net.bigpoint.cityrama.controller.emergencyBook.OpenEmergencyInfoBookCommand;
   import net.bigpoint.cityrama.controller.emergencyBook.ShowCoverageInLayerCommand;
   import net.bigpoint.cityrama.controller.emergencyBook.ShowEmergencySlotCommand;
   import net.bigpoint.cityrama.controller.emergencyBook.ShowSpecialistDetailsInLayerCommand;
   import net.bigpoint.cityrama.controller.emergencyBook.StartEmergencyHandlingCommand;
   import net.bigpoint.cityrama.controller.error.OpenFatalErrorMinilayerCommand;
   import net.bigpoint.cityrama.controller.external.OpenMiniFlashUpgradePromotionCommand;
   import net.bigpoint.cityrama.controller.featureScreens.OpenBigFeatureOrCharacterScreenCommand;
   import net.bigpoint.cityrama.controller.featureScreens.OpenFeatureScreenCommand;
   import net.bigpoint.cityrama.controller.featuredEvent.FeaturedEventLayerChangeTabCommand;
   import net.bigpoint.cityrama.controller.featuredEvent.OpenFeaturedEventLayerCommand;
   import net.bigpoint.cityrama.controller.friend.FriendBookTabChangeCommand;
   import net.bigpoint.cityrama.controller.friend.OpenFriendBookCommand;
   import net.bigpoint.cityrama.controller.friend.OpenSlayerEMailCommand;
   import net.bigpoint.cityrama.controller.improvement.OpenResidentialImprovementPopupCommand;
   import net.bigpoint.cityrama.controller.improvement.improvementStore.ImprovementStoreAnimationCommand;
   import net.bigpoint.cityrama.controller.improvement.improvementStore.ImprovementStoreContentChangeCommand;
   import net.bigpoint.cityrama.controller.ingameStore.IngameStoreTabChangeCommand;
   import net.bigpoint.cityrama.controller.ingameStore.OpenIngameStorePopupCommand;
   import net.bigpoint.cityrama.controller.levelUp.OpenLevelUpPopUpCommand;
   import net.bigpoint.cityrama.controller.marketplace.OpenMarketPlaceByPHPCommand;
   import net.bigpoint.cityrama.controller.mastery.OpenMasteryTraitSelectionLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenCinemaRewardMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenCitysquareDepositMinilayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenCitysquareRewardPreviewMinilayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenCitysquareUpsellRewardMinilayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenClickInfoImprovementMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenConnectionLostMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenConstructionMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenDemolitionMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenEmergencyCleanupMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenEmergencyRehireProfessionalMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenEmergencyTimeUpMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenEquipImprovementMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenEvoucherFailureMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenExpansionMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenExpiredImprovementMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenFriendInviteMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenInfraUpgradeMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenLevelPreviewMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenLogoutMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenMarketPlaceInMaintanceMinilayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenMiniCityWheelRewardLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenMiniMasteryChallengeCompleteLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenMiniProfessionalLevelUp;
   import net.bigpoint.cityrama.controller.miniLayer.OpenMoveBlockedByEmergencyMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenMysteryConstructionMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenNoPermissionsLeftMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenPlacementMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenProductionCancelMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenProfessionalFireMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenProfessionalUnspentSkillpointsMinilayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenRemoveInventoryItemMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenReplaceExpiredImprovementMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenReplaceImprovementMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenTutorialRewardMiniLayerCommand;
   import net.bigpoint.cityrama.controller.miniLayer.OpenUpgradeMiniLayerCommand;
   import net.bigpoint.cityrama.controller.newsscreen.OpenNewsScreenCommand;
   import net.bigpoint.cityrama.controller.options.OptionsLayerOpenCommand;
   import net.bigpoint.cityrama.controller.payment.OpenPaymentByJSCommand;
   import net.bigpoint.cityrama.controller.payment.OpenPaymentWithItemByJSCommand;
   import net.bigpoint.cityrama.controller.payment.SendBonusCodeToPHPCommand;
   import net.bigpoint.cityrama.controller.popup.PopupCreateCommand;
   import net.bigpoint.cityrama.controller.popup.PopupExecuteCommand;
   import net.bigpoint.cityrama.controller.popup.PopupRemoveAllCommand;
   import net.bigpoint.cityrama.controller.popup.PopupRemoveCommand;
   import net.bigpoint.cityrama.controller.quest.OpenIntroductionLayerCommand;
   import net.bigpoint.cityrama.controller.quest.QuestTabChangeCommand;
   import net.bigpoint.cityrama.controller.residentSelection.OpenResidentSelectionCommand;
   import net.bigpoint.cityrama.controller.residentSelection.OpenResidentSwapCommand;
   import net.bigpoint.cityrama.controller.residentialBook.HarvestBuildingCommand;
   import net.bigpoint.cityrama.controller.residentialBook.OpenResidentialBookCommand;
   import net.bigpoint.cityrama.controller.residentialBook.ResidentialTabChangeCommand;
   import net.bigpoint.cityrama.controller.schoolBook.OpenSchoolBookCommand;
   import net.bigpoint.cityrama.controller.server.messages.ClientMessageConstructionInstantFinish;
   import net.bigpoint.cityrama.controller.server.messages.ClientMessageRequestUpgrade;
   import net.bigpoint.cityrama.controller.server.messages.ClientMessageUpgradeInstant;
   import net.bigpoint.cityrama.controller.server.messages.treasury.ClientMessageSwapCurrencyCommand;
   import net.bigpoint.cityrama.controller.storage.OpenStoragePopupCommand;
   import net.bigpoint.cityrama.controller.uiInfolayer.ShowAssistantInUiInfolayerCommand;
   import net.bigpoint.cityrama.controller.uiInfolayer.ShowGoodInUiInfolayerCommand;
   import net.bigpoint.cityrama.controller.uiInfolayer.ShowImprovementInUiInfolayerCommand;
   import net.bigpoint.cityrama.controller.uiInfolayer.ShowItemInUiInfolayerCommand;
   import net.bigpoint.cityrama.controller.uiInfolayer.ShowPlayfieldItemInUiInfolayerCommand;
   import net.bigpoint.cityrama.controller.uiInfolayer.ShowRessourceInUiInfolayerCommand;
   import net.bigpoint.cityrama.controller.upselling.OpenUpsellingNotificationLayerCommand;
   import net.bigpoint.cityrama.controller.upselling.OpenUpsellingOfferLayerCommand;
   import net.bigpoint.cityrama.controller.worldMap.OpenWorldMapCommand;
   import net.bigpoint.cityrama.controller.worldMap.OpenWorldMapOrLoadPlayfieldCommand;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ControllerPrepCommandPopups extends SimpleCommand
   {
      public function ControllerPrepCommandPopups()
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
         if(_loc2_ || _loc2_)
         {
            facade.registerCommand(OptionsMenuNavigationConstants.TOGGLE_SETTINGS,OptionsLayerOpenCommand);
            if(!(_loc3_ && Boolean(param1)))
            {
               facade.registerCommand(ApplicationNotificationConstants.POPUP_CREATE,PopupCreateCommand);
               if(_loc2_)
               {
                  facade.registerCommand(ApplicationNotificationConstants.POPUP_EXECUTE,PopupExecuteCommand);
                  if(_loc2_)
                  {
                     facade.registerCommand(ApplicationNotificationConstants.POPUP_REMOVE,PopupRemoveCommand);
                     if(_loc2_)
                     {
                        facade.registerCommand(ApplicationNotificationConstants.POPUP_REMOVE_ALL,PopupRemoveAllCommand);
                        if(!_loc3_)
                        {
                           facade.registerCommand(ApplicationNotificationConstants.UPGRADE_BILLBOARD_BUILDING,ClientMessageRequestUpgrade);
                           if(_loc2_ || _loc2_)
                           {
                              facade.registerCommand(ApplicationNotificationConstants.INSTANT_FINISH_CONSTRUCTION_REQUEST,ClientMessageConstructionInstantFinish);
                              if(!_loc3_)
                              {
                                 facade.registerCommand(ApplicationNotificationConstants.INSTANT_UPGRADE_REQUEST,ClientMessageUpgradeInstant);
                                 if(_loc2_ || _loc2_)
                                 {
                                    facade.registerCommand(ApplicationNotificationConstants.SWAP_CURRENCY,ClientMessageSwapCurrencyCommand);
                                    if(!_loc3_)
                                    {
                                       facade.registerCommand(MiniLayerConstants.OPEN_MINI_CONNECTIONLOST,OpenConnectionLostMiniLayerCommand);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          facade.registerCommand(MiniLayerConstants.OPEN_MINI_TUTORIALREWARD,OpenTutorialRewardMiniLayerCommand);
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             facade.registerCommand(MiniLayerConstants.OPEN_MINI_INTRODUCTION,OpenIntroductionLayerCommand);
                                             if(!_loc3_)
                                             {
                                                facade.registerCommand(MiniLayerConstants.OPEN_MINI_CINEMA_REWARDS_LAYER,OpenCinemaRewardMiniLayerCommand);
                                                if(!_loc3_)
                                                {
                                                   facade.registerCommand(MiniLayerConstants.OPEN_MINI_EXPANSION,OpenExpansionMiniLayerCommand);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   addr288:
                                                   facade.registerCommand(MiniLayerConstants.OPEN_MINI_EVOUCHER_FAILURE,OpenEvoucherFailureMiniLayerCommand);
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      facade.registerCommand(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_FIRE,OpenProfessionalFireMiniLayerCommand);
                                                      if(_loc2_ || Boolean(param1))
                                                      {
                                                      }
                                                      addr601:
                                                      facade.registerCommand(ApplicationNotificationConstants.OPEN_EMERGENCY_INFOBOOK,OpenEmergencyInfoBookCommand);
                                                      if(!_loc3_)
                                                      {
                                                         addr608:
                                                         facade.registerCommand(ApplicationNotificationConstants.SHOW_COVERAGE_IN_EMERGENCY_LAYER,ShowCoverageInLayerCommand);
                                                         if(_loc2_)
                                                         {
                                                            addr615:
                                                            facade.registerCommand(ApplicationNotificationConstants.SHOW_SPECIALIST_DETAILS_IN_EMERGENCY_LAYER,ShowSpecialistDetailsInLayerCommand);
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               facade.registerCommand(ApplicationNotificationConstants.SHOW_SPECIALIST_SLOTS_IN_EMERGENCY_LAYER,ShowEmergencySlotCommand);
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               addr900:
                                                               facade.registerCommand(ApplicationNotificationConstants.OPEN_CINEMA_LAYER,OpenCinemaLayerCommand);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  addr912:
                                                                  facade.registerCommand(ApplicationNotificationConstants.OPEN_UPSELL_OFFER_LAYER,OpenUpsellingOfferLayerCommand);
                                                                  if(_loc2_)
                                                                  {
                                                                     addr919:
                                                                     facade.registerCommand(ApplicationNotificationConstants.OPEN_UPSELL_MINI_NOTIFICATION_LAYER,OpenUpsellingNotificationLayerCommand);
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr1040);
                                                                  }
                                                                  facade.registerCommand(ApplicationNotificationConstants.OPEN_BONUS_DAY_ACTIVATED_LAYER,OpenBonusDayActivatedLayerCommand);
                                                                  if(_loc2_ || Boolean(param1))
                                                                  {
                                                                  }
                                                               }
                                                               facade.registerCommand(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,OpenGoodPurchaseCommand);
                                                               if(_loc2_)
                                                               {
                                                                  §§goto(addr976);
                                                               }
                                                            }
                                                         }
                                                         addr805:
                                                         facade.registerCommand(ApplicationNotificationConstants.SHOW_ASSISTANT_IN_UI_INFOLAYER,ShowAssistantInUiInfolayerCommand);
                                                         if(_loc2_)
                                                         {
                                                            addr812:
                                                            facade.registerCommand(ApplicationNotificationConstants.IMPROVEMENT_STORE_ANIMATION,ImprovementStoreAnimationCommand);
                                                            if(_loc2_)
                                                            {
                                                            }
                                                         }
                                                         facade.registerCommand(MiniLayerConstants.OPEN_MINI_REQUEST_START_NEW_EVENT,OpenCitysquareRequestNewEventCommand);
                                                         if(!(_loc3_ && Boolean(param1)))
                                                         {
                                                            addr850:
                                                            facade.registerCommand(ApplicationNotificationConstants.OPEN_FEATURED_LAYER,OpenFeaturedEventLayerCommand);
                                                            if(!_loc3_)
                                                            {
                                                               addr857:
                                                               facade.registerCommand(ApplicationNotificationConstants.FEATURED_LAYER_TAB_CHANGE,FeaturedEventLayerChangeTabCommand);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  addr869:
                                                                  facade.registerCommand(MiniLayerConstants.OPEN_MINI_CITY_WHEEL_REWARDS_LAYER,OpenMiniCityWheelRewardLayerCommand);
                                                                  if(_loc2_ || _loc2_)
                                                                  {
                                                                     addr881:
                                                                     facade.registerCommand(MiniLayerConstants.OPEN_MINI_MASTERY_CHALLENGE_COMPLETE_LAYER,OpenMiniMasteryChallengeCompleteLayerCommand);
                                                                     if(_loc2_ || _loc3_)
                                                                     {
                                                                     }
                                                                     §§goto(addr912);
                                                                  }
                                                               }
                                                               §§goto(addr988);
                                                            }
                                                         }
                                                      }
                                                      facade.registerCommand(ApplicationNotificationConstants.START_EMERGENCY_HANDLING,StartEmergencyHandlingCommand);
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         facade.registerCommand(ApplicationNotificationConstants.OPEN_SCHOOL_BOOK,OpenSchoolBookCommand);
                                                         if(_loc2_)
                                                         {
                                                            addr653:
                                                            facade.registerCommand(ApplicationNotificationConstants.BOOSTERPACKBOOK_CONTENT_CHANGE,BoosterpackBookContentChangeCommand);
                                                            if(!_loc3_)
                                                            {
                                                               facade.registerCommand(ApplicationNotificationConstants.BOOSTERPACKBOOK_ANIMATION,BoosterpackBookAnimationCommand);
                                                               if(_loc2_ || _loc3_)
                                                               {
                                                                  addr672:
                                                                  facade.registerCommand(ApplicationNotificationConstants.ACADEMY_OPEN,DepartmentOpenAcademyPopupCommand);
                                                                  if(!(_loc3_ && Boolean(param1)))
                                                                  {
                                                                     facade.registerCommand(ApplicationNotificationConstants.DEPARTMENTBOOK_TAB_CHANGE,DepartmentBookTabChangeCommand);
                                                                     if(!_loc3_)
                                                                     {
                                                                        addr691:
                                                                        facade.registerCommand(ApplicationNotificationConstants.DEACTIVATE_EMERGENCY_FEATURE,DeactivateEmergencyFeatureCommand);
                                                                        if(_loc2_ || Boolean(this))
                                                                        {
                                                                           addr703:
                                                                           facade.registerCommand(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN,OpenBigFeatureOrCharacterScreenCommand);
                                                                           if(_loc2_)
                                                                           {
                                                                              addr710:
                                                                              facade.registerCommand(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_UNSPENT_SKILLPOINTS_MINI_LAYER,OpenProfessionalUnspentSkillpointsMinilayerCommand);
                                                                              if(!_loc3_)
                                                                              {
                                                                                 facade.registerCommand(ApplicationNotificationConstants.OPEN_HIP_POPUP,OpenResidentialImprovementPopupCommand);
                                                                                 if(_loc2_ || _loc2_)
                                                                                 {
                                                                                    addr729:
                                                                                    facade.registerCommand(ApplicationNotificationConstants.IMPROVEMENT_STORE_CONTENT_CHANGED,ImprovementStoreContentChangeCommand);
                                                                                    if(_loc3_ && _loc3_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr919);
                                                                                 }
                                                                              }
                                                                              facade.registerCommand(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,ShowImprovementInUiInfolayerCommand);
                                                                              if(_loc3_ && _loc2_)
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr850);
                                                                     }
                                                                     §§goto(addr976);
                                                                  }
                                                                  §§goto(addr812);
                                                               }
                                                               §§goto(addr950);
                                                            }
                                                            §§goto(addr881);
                                                         }
                                                         addr793:
                                                         facade.registerCommand(ApplicationNotificationConstants.SHOW_PLAYFIELDITEM_IN_UI_INFOLAYER,ShowPlayfieldItemInUiInfolayerCommand);
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            §§goto(addr805);
                                                         }
                                                         §§goto(addr812);
                                                      }
                                                      §§goto(addr988);
                                                   }
                                                }
                                                addr767:
                                                facade.registerCommand(ApplicationNotificationConstants.SHOW_TREASAURY_ITEM_IN_UI_INFOLAYER,ShowTreasauryItemInUiInfolayerCommand);
                                                if(!_loc3_)
                                                {
                                                   addr774:
                                                   facade.registerCommand(ApplicationNotificationConstants.SHOW_BOOSTER_PACK_IN_UI_INFOLAYER,ShowBoosterPackInUiInfolayerCommand);
                                                   if(_loc2_)
                                                   {
                                                      facade.registerCommand(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,ShowItemInUiInfolayerCommand);
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         §§goto(addr793);
                                                      }
                                                   }
                                                   addr950:
                                                   facade.registerCommand(ApplicationNotificationConstants.CITY_TREASURY_TAB_CHANGED,CityTreasuryTabChangedCommand);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   §§goto(addr976);
                                                }
                                                §§goto(addr857);
                                             }
                                             facade.registerCommand(ApplicationNotificationConstants.OPEN_MASTERY_TRAIT_SELECTION_LAYER,OpenMasteryTraitSelectionLayerCommand);
                                             if(_loc2_)
                                             {
                                                §§goto(addr900);
                                             }
                                          }
                                          addr371:
                                          facade.registerCommand(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_INFO,OpenClickInfoImprovementMiniLayerCommand);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             addr383:
                                             facade.registerCommand(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_REPLACE,OpenReplaceImprovementMiniLayerCommand);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                facade.registerCommand(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_REPLACE_EXPIRED,OpenReplaceExpiredImprovementMiniLayerCommand);
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   facade.registerCommand(ApplicationNotificationConstants.OPEN_FRIENDBOOK_POPUP,OpenFriendBookCommand);
                                                   if(_loc2_)
                                                   {
                                                      facade.registerCommand(ApplicationNotificationConstants.FRIENDBOOK_TAB_CHANGE,FriendBookTabChangeCommand);
                                                      if(_loc2_)
                                                      {
                                                         facade.registerCommand(ApplicationNotificationConstants.OPEN_RESIDENTIALBOOK,OpenResidentialBookCommand);
                                                         if(!_loc3_)
                                                         {
                                                            facade.registerCommand(ApplicationNotificationConstants.RESIDENTIAL_TAB_CHANGED,ResidentialTabChangeCommand);
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               facade.registerCommand(ApplicationNotificationConstants.HARVEST_BUILDING,HarvestBuildingCommand);
                                                               if(!(_loc3_ && Boolean(param1)))
                                                               {
                                                                  facade.registerCommand(ApplicationNotificationConstants.OPEN_INGAME_STORE_POPUP,OpenIngameStorePopupCommand);
                                                                  if(!_loc3_)
                                                                  {
                                                                     facade.registerCommand(ApplicationNotificationConstants.INGAME_STORE_TAB_CHANGED,IngameStoreTabChangeCommand);
                                                                     if(_loc3_)
                                                                     {
                                                                     }
                                                                     §§goto(addr919);
                                                                  }
                                                               }
                                                               §§goto(addr608);
                                                            }
                                                            addr594:
                                                            facade.registerCommand(ApplicationNotificationConstants.OPEN_NEWSSCREEN_POPUP,OpenNewsScreenCommand);
                                                            if(!_loc3_)
                                                            {
                                                               §§goto(addr601);
                                                            }
                                                            §§goto(addr919);
                                                         }
                                                         §§goto(addr653);
                                                      }
                                                      §§goto(addr691);
                                                   }
                                                }
                                             }
                                             addr499:
                                             facade.registerCommand(ApplicationNotificationConstants.OPEN_PAYMENT_WITH_ITEM_BYJSCOMMAND,OpenPaymentWithItemByJSCommand);
                                             if(!_loc3_)
                                             {
                                                facade.registerCommand(ApplicationNotificationConstants.PAYMENT_SEND_BONUSCODE,SendBonusCodeToPHPCommand);
                                                if(!_loc3_)
                                                {
                                                   facade.registerCommand(ApplicationNotificationConstants.OPEN_LEVEL_UP_SCREEN,OpenLevelUpPopUpCommand);
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      facade.registerCommand(ApplicationNotificationConstants.OPEN_FEATURESCREEN,OpenFeatureScreenCommand);
                                                      if(_loc2_ || Boolean(param1))
                                                      {
                                                         facade.registerCommand(ApplicationNotificationConstants.OPEN_RESIDENT_SELECTION,OpenResidentSelectionCommand);
                                                         if(!_loc3_)
                                                         {
                                                            addr551:
                                                            facade.registerCommand(ApplicationNotificationConstants.OPEN_RESIDENT_SWAP,OpenResidentSwapCommand);
                                                            if(_loc3_ && Boolean(param1))
                                                            {
                                                            }
                                                            §§goto(addr691);
                                                         }
                                                         facade.registerCommand(MiniLayerConstants.OPEN_MINI_CITYSQUARE_DEPOSIT,OpenCitysquareDepositMinilayerCommand);
                                                         if(!(_loc3_ && Boolean(this)))
                                                         {
                                                            facade.registerCommand(MiniLayerConstants.OPEN_MINI_CITYSQUARE_REWARD_PREVIEW,OpenCitysquareRewardPreviewMinilayerCommand);
                                                            if(_loc2_)
                                                            {
                                                            }
                                                            §§goto(addr615);
                                                         }
                                                         §§goto(addr608);
                                                      }
                                                      §§goto(addr988);
                                                   }
                                                   §§goto(addr1002);
                                                }
                                                §§goto(addr976);
                                             }
                                             §§goto(addr601);
                                          }
                                          §§goto(addr900);
                                       }
                                       addr938:
                                       facade.registerCommand(ApplicationNotificationConstants.QUEST_TAB_CHANGED,QuestTabChangeCommand);
                                       if(_loc2_ || Boolean(param1))
                                       {
                                          §§goto(addr950);
                                       }
                                       §§goto(addr988);
                                    }
                                    facade.registerCommand(MiniLayerConstants.OPEN_MINI_MOVE_BLOCKED,OpenMoveBlockedByEmergencyMiniLayerCommand);
                                    if(_loc2_)
                                    {
                                       facade.registerCommand(MiniLayerConstants.OPEN_MINI_REMOVE_INVENTORY_ITEM,OpenRemoveInventoryItemMiniLayerCommand);
                                       if(!_loc3_)
                                       {
                                          facade.registerCommand(MiniLayerConstants.OPEN_MINI_INFRA_UPGRADE,OpenInfraUpgradeMiniLayerCommand);
                                          if(_loc2_)
                                          {
                                             addr333:
                                             facade.registerCommand(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_LEVELUP,OpenMiniProfessionalLevelUp);
                                             if(_loc2_)
                                             {
                                                facade.registerCommand(MiniLayerConstants.OPEN_MINI_FLASH_PLAYER_UPDATE_PROMOTION,OpenMiniFlashUpgradePromotionCommand);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   facade.registerCommand(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_EQUIP,OpenEquipImprovementMiniLayerCommand);
                                                   if(_loc2_ || _loc2_)
                                                   {
                                                      facade.registerCommand(MiniLayerConstants.OPEN_MINI_IMPROVEMENT_EXPIRED,OpenExpiredImprovementMiniLayerCommand);
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      §§goto(addr691);
                                                   }
                                                }
                                                §§goto(addr371);
                                             }
                                             §§goto(addr672);
                                          }
                                          §§goto(addr703);
                                       }
                                       §§goto(addr912);
                                    }
                                    §§goto(addr774);
                                 }
                                 facade.registerCommand(ApplicationNotificationConstants.OPEN_RENTCOLLECTOR_ACTIVATED_LAYER,OpenRentCollectorActivatedLayerCommand);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr976);
                                 }
                                 §§goto(addr1035);
                              }
                              addr819:
                              facade.registerCommand(ApplicationNotificationConstants.OPEN_CITYSQUARE_QUEST_BY_ID,OpenCitySquareQuestByIdCommand);
                              if(!_loc3_)
                              {
                                 addr826:
                                 facade.registerCommand(ApplicationNotificationConstants.OPEN_CITYSQUARE_EVENT_SELECTION,OpenCitySquareEventSelectionCommand);
                                 if(_loc2_ || _loc3_)
                                 {
                                    §§goto(addr608);
                                 }
                                 §§goto(addr869);
                              }
                              §§goto(addr938);
                           }
                           addr480:
                           facade.registerCommand(ApplicationNotificationConstants.OPEN_MARKETPLACE_PHP,OpenMarketPlaceByPHPCommand);
                           if(_loc2_ || _loc2_)
                           {
                              facade.registerCommand(ApplicationNotificationConstants.OPEN_PAYMENT_BYJSCOMMAND,OpenPaymentByJSCommand);
                              if(_loc2_)
                              {
                                 §§goto(addr499);
                              }
                           }
                           §§goto(addr710);
                        }
                        addr205:
                        facade.registerCommand(MiniLayerConstants.OPEN_MINI_MYSTERY_CONSTRUCTION,OpenMysteryConstructionMiniLayerCommand);
                        if(_loc2_ || Boolean(param1))
                        {
                           facade.registerCommand(MiniLayerConstants.OPEN_MINI_UPGRADE,OpenUpgradeMiniLayerCommand);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              facade.registerCommand(MiniLayerConstants.OPEN_MINI_LOGOUT,OpenLogoutMiniLayerCommand);
                              if(_loc2_)
                              {
                                 facade.registerCommand(MiniLayerConstants.OPEN_MINI_LEVEL,OpenLevelPreviewMiniLayerCommand);
                                 if(_loc2_)
                                 {
                                    facade.registerCommand(MiniLayerConstants.OPEN_MINI_MARKET_MAINTANCE,OpenMarketPlaceInMaintanceMinilayerCommand);
                                    if(!_loc3_)
                                    {
                                       facade.registerCommand(MiniLayerConstants.OPEN_MINI_FATAL_ERROR,OpenFatalErrorMinilayerCommand);
                                       if(_loc2_)
                                       {
                                          facade.registerCommand(MiniLayerConstants.OPEN_MINI_EMERGENCY_TIMEUP,OpenEmergencyTimeUpMiniLayerCommand);
                                          if(!_loc3_)
                                          {
                                             facade.registerCommand(MiniLayerConstants.OPEN_MINI_EMERGENCY_CLEANUP,OpenEmergencyCleanupMiniLayerCommand);
                                             if(_loc2_ || Boolean(this))
                                             {
                                                §§goto(addr276);
                                             }
                                          }
                                          §§goto(addr950);
                                       }
                                       §§goto(addr333);
                                    }
                                    §§goto(addr1035);
                                 }
                                 §§goto(addr672);
                              }
                              §§goto(addr819);
                           }
                           §§goto(addr703);
                        }
                        §§goto(addr729);
                     }
                     facade.registerCommand(MiniLayerConstants.OPEN_MINI_CITYSQUARE_UPSELL_REWARD,OpenCitysquareUpsellRewardMinilayerCommand);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr594);
                     }
                  }
                  facade.registerCommand(ApplicationNotificationConstants.OPEN_STORAGE_POPUP,OpenStoragePopupCommand);
                  if(_loc2_)
                  {
                     addr473:
                     facade.registerCommand(ApplicationNotificationConstants.OPEN_SLAYER_EMAIL_DIALOG,OpenSlayerEMailCommand);
                     if(!_loc3_)
                     {
                        §§goto(addr480);
                     }
                     §§goto(addr938);
                  }
                  §§goto(addr919);
               }
               facade.registerCommand(MiniLayerConstants.OPEN_MINI_FRIENDINVITE,OpenFriendInviteMiniLayerCommand);
               if(_loc2_)
               {
                  facade.registerCommand(MiniLayerConstants.OPEN_MINI_PLACEMENT,OpenPlacementMiniLayerCommand);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     facade.registerCommand(MiniLayerConstants.OPEN_MINI_NO_PERMISSION,OpenNoPermissionsLeftMiniLayerCommand);
                     if(!(_loc3_ && _loc3_))
                     {
                        facade.registerCommand(MiniLayerConstants.OPEN_MINI_DEMOLITION,OpenDemolitionMiniLayerCommand);
                        if(!(_loc3_ && _loc2_))
                        {
                           facade.registerCommand(MiniLayerConstants.OPEN_MINI_PRODUCTION_CANCEL,OpenProductionCancelMiniLayerCommand);
                           if(_loc2_ || Boolean(this))
                           {
                              facade.registerCommand(MiniLayerConstants.OPEN_MINI_CONSTRUCTION,OpenConstructionMiniLayerCommand);
                              if(!_loc3_)
                              {
                                 §§goto(addr205);
                              }
                              §§goto(addr710);
                           }
                           §§goto(addr473);
                        }
                        addr276:
                        facade.registerCommand(MiniLayerConstants.OPEN_MINI_EMERGENCY_REHIRE_PROFESSIONAL,OpenEmergencyRehireProfessionalMiniLayerCommand);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§goto(addr288);
                        }
                        §§goto(addr976);
                     }
                     §§goto(addr383);
                  }
                  §§goto(addr551);
               }
               §§goto(addr615);
            }
            facade.registerCommand(ApplicationNotificationConstants.SHOW_GOOD_IN_UI_INFOLAYER,ShowGoodInUiInfolayerCommand);
            if(!_loc3_)
            {
               facade.registerCommand(ApplicationNotificationConstants.SHOW_RESSOURCE_IN_UI_INFOLAYER,ShowRessourceInUiInfolayerCommand);
               if(_loc2_)
               {
                  §§goto(addr767);
               }
               §§goto(addr826);
            }
            addr976:
            facade.registerCommand(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,OpenCurrencyPurchaseCommand);
            if(!(_loc3_ && Boolean(this)))
            {
               addr988:
               facade.registerCommand(ApplicationNotificationConstants.OPEN_ITEM_IN_ARCHITECT_BOOK,OpenItemInArchitectBookCommand);
               if(!_loc3_)
               {
                  addr995:
                  facade.registerCommand(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,OpenConstructionLayerCommand);
                  if(!_loc3_)
                  {
                     addr1002:
                     facade.registerCommand(ApplicationNotificationConstants.OPEN_RENTCOLLECTOR_LAYER,OpenRentCollectorLayerCommand);
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr1040);
            }
            facade.registerCommand(ApplicationNotificationConstants.OPEN_WORLD_MAP,OpenWorldMapCommand);
            if(_loc2_)
            {
               addr1035:
               facade.registerCommand(ApplicationNotificationConstants.OPEN_WORLD_MAP_OR_LOAD_PLAYFIELD,OpenWorldMapOrLoadPlayfieldCommand);
            }
            addr1040:
            return;
         }
         facade.registerCommand(ApplicationNotificationConstants.OPEN_CITY_TREASURY,OpenCityTreasuryCommand);
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr900);
         }
         §§goto(addr995);
      }
   }
}

