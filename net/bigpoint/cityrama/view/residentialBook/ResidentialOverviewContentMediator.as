package net.bigpoint.cityrama.view.residentialBook
{
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.ResidentialDetailViewVo;
   import net.bigpoint.cityrama.model.featureScreens.FeatureScreenProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.mastery.BuildingMasteryProxy;
   import net.bigpoint.cityrama.model.mastery.MasteryBonusVo;
   import net.bigpoint.cityrama.model.mastery.MasteryChallengeVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.residentialBook.ResidentialTabProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.MasteryComponent;
   import net.bigpoint.cityrama.view.common.components.ShowMasteryInfolayerEvent;
   import net.bigpoint.cityrama.view.common.components.UpgradeProgressComponent;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialOverviewContentComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialPopup;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.MasteryChallengeUiInfolayerComponentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ResidentialOverviewContentMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ResidentialOverviewContentMediator";
      
      private static const UI_MEDIATOR_NAME:String;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "ResidentialOverviewContentMediator";
         if(_loc2_)
         {
            UI_MEDIATOR_NAME = UserInterfaceInfoLayerMediator.NAME + NAME;
         }
      }
      
      private var _residentialData:ResidentialDetailViewVo;
      
      private var _sP:SoundProxy;
      
      private var _tabP:ResidentialTabProxy;
      
      private var _mLP:MainLayerProxy;
      
      private var _mP:BuildingMasteryProxy;
      
      private var _component:ResidentialOverviewContentComponent;
      
      private var _waitingForPhaseUpdate:Boolean = false;
      
      public function ResidentialOverviewContentMediator(param1:String, param2:ResidentialPopup)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super(param1,param2);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            facade.sendNotification(VirtualTaskNotificationInterest.RESIDENTIALLAYED_OPENED);
            if(_loc1_)
            {
               if(!this._component)
               {
                  if(!_loc2_)
                  {
                     this._component = new ResidentialOverviewContentComponent();
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr110);
                  }
                  §§goto(addr92);
               }
               this.setOverviewData();
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr92);
            }
            this.container.contentGroup.addElement(this.component);
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr92);
         }
         this.addListener();
         if(!(_loc2_ && _loc1_))
         {
            facade.removeMediator(UI_MEDIATOR_NAME);
            if(_loc1_)
            {
               addr92:
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this._component.masteryComponent.uiInfolayerAlignmentLine],this));
               §§goto(addr110);
            }
         }
         addr110:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            RandomUtilities.removestackCall(this.updateDynamicData);
            if(_loc2_ || _loc2_)
            {
               RandomUtilities.removestackCall(this.updateData);
               if(_loc2_)
               {
                  super.onRemove();
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr63);
               }
            }
         }
         this.removeListener();
         addr63:
      }
      
      private function handleBuyPermits(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         facade.sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"cat":ServerTagConstants.GOOD_KEY});
         addr39:
      }
      
      private function handleChangeResidents(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_RESIDENT_SWAP,_loc2_.getObjectByVo(this._residentialData.residentialFieldObjectVo) as ResidentialFieldObject);
         }
      }
      
      private function handleOpenBalanceFeature(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = new Object();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc2_.feature = FeatureScreenProxy.FEATURE_BALANCE;
            if(!_loc3_)
            {
               _loc2_.quest = false;
               if(_loc4_ || _loc3_)
               {
                  sendNotification(ApplicationNotificationConstants.OPEN_FEATURESCREEN,_loc2_);
               }
            }
         }
      }
      
      private function handleOpenUpgradeFeature(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = new Object();
         if(!_loc4_)
         {
            _loc2_.feature = FeatureScreenProxy.FEATURE_PERMISSIONS;
            if(_loc3_ || Boolean(_loc2_))
            {
            }
            §§goto(addr46);
         }
         _loc2_.quest = false;
         if(!_loc4_)
         {
            §§goto(addr46);
         }
         addr46:
         sendNotification(ApplicationNotificationConstants.OPEN_FEATURESCREEN,_loc2_);
      }
      
      private function handleOpenNeedFeature(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = new Object();
         if(_loc3_ || _loc3_)
         {
            _loc2_.feature = FeatureScreenProxy.FEATURE_NEEDS;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc2_.quest = false;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr63);
         }
         addr63:
         sendNotification(ApplicationNotificationConstants.OPEN_FEATURESCREEN,_loc2_);
      }
      
      private function handleUpgradeBuilding(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            param1.stopPropagation();
            if(_loc4_ || _loc2_)
            {
               this.soundProxy.playButtonClick();
            }
         }
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:BillboardObject = _loc2_.getObjectByVo(this._residentialData.residentialFieldObjectVo) as BillboardObject;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,_loc3_);
         }
      }
      
      private function handleBuyDD(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function handleBuyUpgrade(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(param1)))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(_loc2_)
               {
                  if(this._residentialData.residentialFieldObjectVo.isHarvestReady)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr89);
            }
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_HARVESTPHASE_PROCESS,{
               "vo":this._residentialData.residentialFieldObjectVo,
               "silent":true
            });
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr85);
         }
         sendNotification(ApplicationNotificationConstants.INSTANT_UPGRADE_REQUEST,this._residentialData.residentialFieldObjectVo.buildingDTO.id);
         if(_loc2_)
         {
            addr85:
            sendNotification(ApplicationNotificationConstants.RESIDENTIAL_CLOSE_REQUEST);
            §§goto(addr89);
         }
         addr89:
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               addr56:
               §§push(UpgradeProgressComponent.UPGRADE_BUILDING);
               if(!(_loc2_ && _loc1_))
               {
                  §§pop().addEventListener(§§pop(),this.handleUpgradeBuilding);
                  if(_loc1_ || _loc2_)
                  {
                  }
                  addr145:
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§push(ResidentialOverviewContentComponent.CHANGE_RESIDENTS_EVENT);
                     if(_loc1_)
                     {
                        addr153:
                        §§pop().addEventListener(§§pop(),this.handleChangeResidents);
                        addr277:
                        if(_loc1_)
                        {
                           §§push(this.component);
                           if(_loc1_)
                           {
                              §§push(ResidentialOverviewContentComponent.BUY_PERMITS);
                              if(_loc2_)
                              {
                              }
                              §§goto(addr182);
                           }
                           addr279:
                           §§goto(addr280);
                           §§push(§§pop().masteryComponent);
                        }
                        §§goto(addr279);
                        §§push(this.component);
                     }
                     §§pop().addEventListener(§§pop(),this.handleBuyPermits);
                     if(_loc1_)
                     {
                        addr171:
                        §§push(this.component);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        §§goto(addr196);
                     }
                     §§goto(addr277);
                  }
                  addr180:
                  addr182:
                  §§pop().addEventListener(§§pop(),this.handleCloseAndHarvest);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr192:
                     §§push(this.component);
                     if(_loc1_)
                     {
                        addr196:
                        §§push(§§pop().masteryComponent);
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(ShowMasteryInfolayerEvent.SHOW);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§pop().addEventListener(§§pop(),this.showMasteryInfolayerHandler);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(this.component);
                                 if(_loc1_)
                                 {
                                    §§push(§§pop().masteryComponent);
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§push(MasteryComponent.HIDE_MASTERY_INFOLAYER);
                                       if(_loc1_)
                                       {
                                       }
                                       addr282:
                                       §§pop().addEventListener(§§pop(),this.instantFinishMasteryHandler);
                                    }
                                 }
                              }
                              addr249:
                              §§push(this.component);
                              if(_loc1_)
                              {
                                 addr253:
                                 §§push(§§pop().masteryComponent);
                                 if(_loc2_)
                                 {
                                 }
                                 addr280:
                                 §§goto(addr282);
                                 §§push(MasteryComponent.INSTANT_FINISH_MASTERY);
                              }
                           }
                           §§pop().addEventListener(§§pop(),this.hideMasteryInfolayerHandler);
                           if(_loc1_ || _loc2_)
                           {
                              §§goto(addr249);
                           }
                        }
                        §§push(MasteryComponent.COLLECT_MASTERY_CLICKED);
                        if(_loc1_)
                        {
                           §§pop().addEventListener(§§pop(),this.collectMasteryHandler);
                           if(_loc1_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr282);
                     }
                  }
                  return;
                  §§push(ResidentialOverviewContentComponent.CLOSE_AND_HARVEST);
               }
               §§pop().addEventListener(§§pop(),this.handleBuyDD);
               if(_loc1_)
               {
                  §§push(this.component);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(UpgradeProgressComponent.BUY_UPGRADE);
                     if(!_loc2_)
                     {
                        addr74:
                        §§pop().addEventListener(§§pop(),this.handleBuyUpgrade);
                        if(!_loc2_)
                        {
                           §§push(this.component);
                           if(_loc1_ || _loc1_)
                           {
                              §§push(ResidentialOverviewContentComponent.OPEN_NEED_FEATURE);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§pop().addEventListener(§§pop(),this.handleOpenNeedFeature);
                                 if(!_loc2_)
                                 {
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr180);
                                 }
                                 §§goto(addr192);
                              }
                              §§goto(addr182);
                           }
                           §§push(ResidentialOverviewContentComponent.OPEN_UPGRADE_FEATURE);
                           if(_loc1_ || _loc1_)
                           {
                              §§pop().addEventListener(§§pop(),this.handleOpenUpgradeFeature);
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr182);
                        }
                        §§goto(addr171);
                     }
                     §§goto(addr153);
                  }
                  §§goto(addr253);
               }
               §§push(this.component);
               if(_loc1_)
               {
                  §§push(ResidentialOverviewContentComponent.OPEN_BALANCE_FEATURE);
                  if(!_loc2_)
                  {
                     §§pop().addEventListener(§§pop(),this.handleOpenBalanceFeature);
                     if(_loc1_ || _loc2_)
                     {
                        §§goto(addr145);
                     }
                     §§goto(addr182);
                  }
                  §§goto(addr153);
               }
               §§goto(addr253);
            }
            addr52:
            §§push(UpgradeProgressComponent.BUY_DD);
            if(!_loc2_)
            {
               §§goto(addr56);
            }
            §§goto(addr74);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§goto(addr52);
         }
         §§goto(addr279);
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§push(UpgradeProgressComponent.UPGRADE_BUILDING);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().removeEventListener(§§pop(),this.handleUpgradeBuilding);
                  if(_loc1_)
                  {
                     §§push(this.component);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(UpgradeProgressComponent.BUY_DD);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§pop().removeEventListener(§§pop(),this.handleBuyDD);
                           if(_loc1_)
                           {
                              §§push(this.component);
                              if(_loc1_ || Boolean(this))
                              {
                                 addr150:
                                 §§push(UpgradeProgressComponent.BUY_UPGRADE);
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§pop().removeEventListener(§§pop(),this.handleBuyUpgrade);
                                    if(!_loc2_)
                                    {
                                       §§push(this.component);
                                       if(_loc1_ || Boolean(this))
                                       {
                                          §§push(ResidentialOverviewContentComponent.CHANGE_RESIDENTS_EVENT);
                                          if(_loc2_ && _loc2_)
                                          {
                                          }
                                          addr207:
                                          §§pop().removeEventListener(§§pop(),this.handleCloseAndHarvest);
                                          if(_loc1_ || _loc1_)
                                          {
                                             addr217:
                                             §§push(this.component);
                                             if(_loc1_ || Boolean(this))
                                             {
                                                addr226:
                                                §§push(§§pop().masteryComponent);
                                                if(_loc1_)
                                                {
                                                   §§push(ShowMasteryInfolayerEvent.SHOW);
                                                   if(_loc1_)
                                                   {
                                                      §§pop().removeEventListener(§§pop(),this.showMasteryInfolayerHandler);
                                                      if(_loc1_ || _loc1_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr281);
                                                }
                                                addr279:
                                                addr281:
                                                §§pop().removeEventListener(§§pop(),this.collectMasteryHandler);
                                                return;
                                                §§push(MasteryComponent.COLLECT_MASTERY_CLICKED);
                                             }
                                          }
                                          §§push(this.component);
                                          if(_loc1_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr187:
                                       §§push(ResidentialOverviewContentComponent.OPEN_BALANCE_FEATURE);
                                       if(_loc1_)
                                       {
                                          addr191:
                                          §§pop().removeEventListener(§§pop(),this.handleOpenBalanceFeature);
                                          if(_loc1_ || Boolean(this))
                                          {
                                          }
                                          §§goto(addr281);
                                       }
                                       §§goto(addr207);
                                    }
                                    addr276:
                                    §§push(this.component);
                                 }
                                 §§pop().removeEventListener(§§pop(),this.handleOpenNeedFeature);
                                 if(!_loc2_)
                                 {
                                    addr155:
                                    §§push(this.component);
                                    if(_loc1_ || Boolean(this))
                                    {
                                       addr164:
                                       §§push(ResidentialOverviewContentComponent.OPEN_UPGRADE_FEATURE);
                                       if(!_loc2_)
                                       {
                                          addr168:
                                          §§pop().removeEventListener(§§pop(),this.handleOpenUpgradeFeature);
                                          if(_loc1_ || _loc2_)
                                          {
                                             §§push(this.component);
                                             if(_loc1_ || _loc1_)
                                             {
                                                §§goto(addr187);
                                             }
                                          }
                                          §§goto(addr276);
                                       }
                                       §§goto(addr191);
                                    }
                                    §§goto(addr207);
                                    §§push(ResidentialOverviewContentComponent.CLOSE_AND_HARVEST);
                                 }
                                 §§goto(addr217);
                              }
                              §§push(§§pop().masteryComponent);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(MasteryComponent.HIDE_MASTERY_INFOLAYER);
                                 if(!_loc2_)
                                 {
                                    §§pop().removeEventListener(§§pop(),this.hideMasteryInfolayerHandler);
                                    if(_loc1_)
                                    {
                                       §§goto(addr276);
                                    }
                                 }
                                 §§goto(addr281);
                              }
                              §§goto(addr279);
                           }
                        }
                     }
                  }
                  addr130:
                  §§push(this.component);
                  if(_loc1_)
                  {
                     §§push(ResidentialOverviewContentComponent.OPEN_NEED_FEATURE);
                     if(_loc1_ || _loc1_)
                     {
                        §§goto(addr150);
                     }
                     §§goto(addr168);
                  }
                  §§goto(addr164);
               }
               §§pop().removeEventListener(§§pop(),this.handleChangeResidents);
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                     §§push(ResidentialOverviewContentComponent.BUY_PERMITS);
                     if(_loc1_ || _loc1_)
                     {
                        §§pop().removeEventListener(§§pop(),this.handleBuyPermits);
                        if(_loc1_)
                        {
                           §§goto(addr130);
                        }
                        §§goto(addr217);
                     }
                     §§goto(addr150);
                  }
               }
               §§goto(addr155);
            }
            §§goto(addr279);
            §§push(§§pop().masteryComponent);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§goto(addr155);
         }
         §§goto(addr226);
      }
      
      private function handleCloseAndHarvest(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.stopPropagation();
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         sendNotification(ApplicationNotificationConstants.RESIDENTIAL_CLOSE_AND_HARVEST);
         addr28:
      }
      
      private function get container() : ResidentialPopup
      {
         return super.viewComponent as ResidentialPopup;
      }
      
      private function setOverviewData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._residentialData = this.layerProxy.getResidentialDetailViewVo(this.tabProxy.currentResidential);
            if(_loc1_)
            {
            }
            §§goto(addr57);
         }
         this.component.data = this._residentialData;
         if(_loc1_)
         {
            if(this._residentialData.upgradeReady)
            {
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr57);
               }
            }
         }
         addr57:
         facade.sendNotification(VirtualTaskNotificationInterest.UPGRADEREADY_RESIDENTIAL_LAYEROPENED);
      }
      
      public function get component() : ResidentialOverviewContentComponent
      {
         return this._component;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.RESIDENTIAL_BUILDING_STATE_CHANGED,ApplicationNotificationConstants.IMPROVEMENT_EQUIPPED,ApplicationNotificationConstants.IMPROVEMENT_DELETED,ApplicationNotificationConstants.IMPROVEMENT_UPDATED,ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.MASTERY_CHALLENGE_UPDATE,ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(ApplicationNotificationConstants.RESIDENTIAL_BUILDING_STATE_CHANGED);
            if(!_loc4_)
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(0);
                        if(!(_loc3_ || Boolean(_loc2_)))
                        {
                           addr133:
                        }
                     }
                     else
                     {
                        addr163:
                        §§push(3);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.IMPROVEMENT_DELETED);
                     if(_loc3_)
                     {
                        §§push(_loc2_);
                        if(_loc4_)
                        {
                        }
                        addr174:
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(4);
                              if(!_loc4_)
                              {
                                 addr180:
                              }
                           }
                           else
                           {
                              addr208:
                              §§push(5);
                              if(!_loc3_)
                              {
                                 addr224:
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                           if(!_loc4_)
                           {
                              addr185:
                              §§push(_loc2_);
                              if(_loc3_ || Boolean(param1))
                              {
                                 addr193:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr208);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
                                 }
                                 addr216:
                                 §§push(6);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§goto(addr224);
                                 }
                              }
                              addr215:
                              if(§§pop() === §§pop())
                              {
                                 §§goto(addr216);
                              }
                              else
                              {
                                 §§push(7);
                              }
                           }
                           §§goto(addr215);
                           §§push(_loc2_);
                        }
                     }
                     addr138:
                     §§push(_loc2_);
                     if(!_loc4_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_)
                           {
                              addr144:
                              §§push(2);
                              if(_loc4_)
                              {
                                 §§goto(addr224);
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.IMPROVEMENT_UPDATED);
                           if(_loc4_ && Boolean(this))
                           {
                           }
                           §§goto(addr185);
                        }
                        §§goto(addr216);
                     }
                     §§goto(addr193);
                  }
                  §§goto(addr229);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr144);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.IMPROVEMENT_EQUIPPED);
                  if(!_loc4_)
                  {
                     §§goto(addr138);
                  }
               }
               §§goto(addr229);
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr163);
                  }
                  §§goto(addr229);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.MASTERY_CHALLENGE_UPDATE);
                  if(!_loc4_)
                  {
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        §§goto(addr174);
                     }
                  }
                  §§goto(addr185);
               }
            }
            §§goto(addr193);
         }
         §§push(1);
         if(_loc3_)
         {
            §§goto(addr133);
         }
         else
         {
            §§goto(addr180);
         }
      }
      
      private function updateDynamicData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this._residentialData = this.layerProxy.getResidentialDetailViewVo(this.tabProxy.currentResidential);
            if(_loc1_)
            {
            }
            §§goto(addr43);
         }
         this.component.updateDynamicData = this._residentialData;
         addr43:
      }
      
      private function updateData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._residentialData = this.layerProxy.getResidentialDetailViewVo(this.tabProxy.currentResidential);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr48);
         }
         this.component.data = this._residentialData;
         addr48:
      }
      
      private function get layerProxy() : MainLayerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._mLP);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr49:
               §§push(this._mLP);
            }
            return §§pop();
         }
         this._mLP = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
         §§goto(addr49);
      }
      
      private function get tabProxy() : ResidentialTabProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._tabP);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc1_)
                  {
                     this._tabP = facade.retrieveProxy(ResidentialTabProxy.NAME) as ResidentialTabProxy;
                  }
               }
            }
            §§goto(addr63);
         }
         addr63:
         this._tabP;
         return §§pop();
      }
      
      private function get soundProxy() : SoundProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._sP);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr49:
               §§push(this._sP);
            }
            return §§pop();
         }
         this._sP = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         §§goto(addr49);
      }
      
      private function get masteryProxy() : BuildingMasteryProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._mP);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                     this._mP = facade.retrieveProxy(BuildingMasteryProxy.NAME) as BuildingMasteryProxy;
                  }
               }
            }
            §§goto(addr40);
         }
         addr40:
         this._mP;
         return §§pop();
      }
      
      private function showMasteryInfolayerHandler(param1:ShowMasteryInfolayerEvent) : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc2_:Point = null;
         var _loc3_:* = null;
         var _loc5_:String = null;
         var _loc6_:SimpleTextUiInfolayerContentVo = null;
         var _loc7_:* = 0;
         var _loc8_:MasteryChallengeVo = null;
         var _loc9_:* = null;
         var _loc10_:* = NaN;
         var _loc11_:* = NaN;
         var _loc12_:Vector.<MasteryBonusVo> = null;
         var _loc13_:MasteryChallengeUiInfolayerComponentVo = null;
         var _loc4_:FeatureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         if(!_loc4_.isFeatureEnabled(ServerFeatureConstants.BUILDING_MASTERY))
         {
            if(_loc14_ || Boolean(_loc2_))
            {
               _loc2_ = param1.target.localToGlobal(new Point());
               if(_loc14_)
               {
                  _loc2_.x = _loc2_.x + param1.target.width / 2 - 5;
                  if(_loc14_ || Boolean(_loc3_))
                  {
                     §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.locked.header.capital"));
                     if(!_loc15_)
                     {
                        §§push(§§pop());
                        if(!_loc15_)
                        {
                           _loc3_ = §§pop();
                           if(_loc15_)
                           {
                           }
                        }
                     }
                     addr113:
                     _loc5_ = §§pop();
                     addr112:
                  }
                  §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.locked.flavor",[_loc4_.masteryFeatureUnlockLevel]));
                  if(!_loc15_)
                  {
                     §§goto(addr112);
                  }
                  §§goto(addr113);
               }
               _loc6_ = new SimpleTextUiInfolayerContentVo(0,_loc2_,_loc5_,_loc3_,"levellocked");
               _loc6_.width = 230;
               if(!_loc15_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc6_);
               }
            }
            §§goto(addr405);
         }
         else
         {
            §§push(param1.index);
            if(!(_loc15_ && Boolean(this)))
            {
               §§push(§§pop());
            }
            _loc7_ = §§pop();
         }
         _loc2_ = this.component.masteryComponent.uiInfolayerAlignmentLine.localToGlobal(new Point());
         if(_loc14_ || Boolean(_loc3_))
         {
            _loc2_.x += this.component.masteryComponent.uiInfolayerAlignmentLine.width / 5 * (_loc7_ + 0.5) - 5;
            addr256:
            if(!_loc15_)
            {
               §§push(_loc7_);
               if(!_loc15_)
               {
                  addr223:
                  §§push(0);
                  if(_loc14_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() < §§pop());
                     if(!_loc15_)
                     {
                        if(!§§pop())
                        {
                           if(!(_loc15_ && Boolean(this)))
                           {
                              §§pop();
                              if(!_loc15_)
                              {
                                 §§push(_loc7_);
                                 if(_loc15_ && Boolean(_loc3_))
                                 {
                                 }
                                 addr241:
                                 _loc7_ = §§pop();
                                 if(_loc14_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     addr224:
                     if(§§pop())
                     {
                        if(!_loc15_)
                        {
                           addr258:
                           §§push(this._residentialData);
                           if(!_loc15_)
                           {
                              addr259:
                              §§push(§§pop().currentMasteryChallenge);
                              if(_loc14_ || Boolean(param1))
                              {
                                 §§goto(addr241);
                                 §§push(int(§§pop().currentMasteryIndex));
                              }
                              _loc8_ = §§pop().challenges[_loc7_];
                              if(_loc8_ == null)
                              {
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    return;
                                 }
                                 addr308:
                                 §§push(LocaUtils);
                                 §§push("rcl.booklayer.residential");
                                 §§push("rcl.booklayer.residential.guiinfolayer.mastery.challenge.flavor.");
                                 if(!_loc15_)
                                 {
                                    §§push(§§pop() + _loc8_.challengeType);
                                 }
                                 §§push(§§pop().getString(§§pop(),§§pop()));
                                 if(_loc14_)
                                 {
                                 }
                                 _loc9_ = §§pop();
                                 if(!(_loc15_ && Boolean(param1)))
                                 {
                                    addr328:
                                    §§push(_loc8_.targetProgress);
                                    if(_loc14_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop());
                                       if(!_loc15_)
                                       {
                                          _loc10_ = §§pop();
                                          if(_loc14_)
                                          {
                                          }
                                          §§goto(addr354);
                                       }
                                       §§goto(addr353);
                                    }
                                    addr352:
                                    addr353:
                                    _loc11_ = §§pop();
                                    addr354:
                                    _loc12_ = this.masteryProxy.getMasteryBonusForChallenge(this._residentialData.residentialFieldObjectVo,_loc8_.bonusId,_loc7_ + 1);
                                    _loc13_ = new MasteryChallengeUiInfolayerComponentVo(0,_loc2_,_loc9_,_loc10_,_loc11_,_loc12_,this._residentialData.currentMasteryChallenge.currentMasteryIndex > _loc7_,_loc3_);
                                    if(!(_loc15_ && Boolean(_loc2_)))
                                    {
                                       facade.sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc13_,this.getMediatorName());
                                    }
                                    addr405:
                                    return;
                                    §§push(§§pop());
                                 }
                                 §§push(_loc8_.currentProgress);
                                 if(!(_loc15_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr352);
                                 }
                                 §§goto(addr353);
                              }
                              else
                              {
                                 §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.running.header.capital",[_loc7_ + 1]));
                                 if(_loc14_)
                                 {
                                    §§push(§§pop());
                                    if(!(_loc15_ && Boolean(_loc3_)))
                                    {
                                       _loc3_ = §§pop();
                                       if(_loc14_ || Boolean(_loc3_))
                                       {
                                          §§goto(addr308);
                                       }
                                       §§goto(addr328);
                                    }
                                 }
                              }
                              §§goto(addr308);
                              §§push(§§pop());
                           }
                           §§goto(addr259);
                           §§push(§§pop().currentMasteryChallenge);
                        }
                     }
                  }
                  §§goto(addr224);
                  §§push(§§pop() > §§pop());
               }
               §§goto(addr223);
               §§push(4);
            }
            §§goto(addr258);
            §§push(this._residentialData);
         }
         _loc2_.x += this.component.masteryComponent.uiInfolayerAlignmentLine.width / 2;
         §§goto(addr256);
      }
      
      private function hideMasteryInfolayerHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function collectMasteryHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.collectMastery();
         }
      }
      
      private function instantFinishMasteryHandler(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(!_loc3_)
         {
            if(_loc2_.realCurrency >= this._residentialData.currentMasteryChallenge.instantFinishPrice)
            {
               if(_loc3_)
               {
               }
               addr63:
            }
            else
            {
               facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
            §§goto(addr70);
         }
         this.collectMastery(true);
         if(_loc4_)
         {
            StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
            if(_loc4_ || Boolean(_loc2_))
            {
            }
            addr70:
            return;
         }
         §§goto(addr63);
      }
      
      private function collectMastery(param1:Boolean = false) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:int = 1;
         if(_loc5_)
         {
            §§push(this._residentialData);
            if(!_loc6_)
            {
               addr37:
               §§push(§§pop().residentialFieldObjectVo);
               if(_loc5_ || param1)
               {
                  if(§§pop().buildingDTO.currentMasteryBonus)
                  {
                     if(!_loc6_)
                     {
                        §§push(this._residentialData);
                     }
                  }
               }
               _loc2_ = §§pop().buildingDTO.currentMasteryBonus.highestUnlockedBonusGroup + 1;
            }
            §§goto(addr37);
            §§push(§§pop().residentialFieldObjectVo);
         }
         var _loc3_:Vector.<MasteryBonusVo> = this.masteryProxy.getMasteryBonusForChallenge(this._residentialData.residentialFieldObjectVo,this._residentialData.residentialFieldObjectVo.buildingDTO.currentMasteryChallenge.config.bonusID,_loc2_);
         if(_loc5_)
         {
            facade.sendNotification(MiniLayerConstants.OPEN_MINI_MASTERY_CHALLENGE_COMPLETE_LAYER,{
               "masteryIndex":_loc2_,
               "rewards":_loc3_
            });
         }
         var _loc4_:Object = new Object();
         _loc4_.buildingId = this._residentialData.residentialFieldObjectVo.buildingDTO.id;
         if(!_loc6_)
         {
            _loc4_.masteryChallengeId = this._residentialData.residentialFieldObjectVo.buildingDTO.currentMasteryChallenge.id;
            if(_loc6_)
            {
            }
            §§goto(addr113);
         }
         _loc4_.instantFinish = param1;
         if(!_loc6_)
         {
            §§goto(addr113);
         }
         addr113:
         facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_MASTERY_BUILDING_PROCESS,_loc4_);
      }
   }
}

