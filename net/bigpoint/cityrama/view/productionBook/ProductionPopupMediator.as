package net.bigpoint.cityrama.view.productionBook
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.net.SharedObject;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.model.FormulaProxy;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionDetailViewVo;
   import net.bigpoint.cityrama.model.featureScreens.FeatureScreenProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.good.vo.ProductionGoodObjectVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.UpgradeProgressComponent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.productionBook.ui.components.ProductionPopup;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProductionPopupMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "ProductionPopupMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NAME = "ProductionPopupMediator";
      }
      
      private var _productionData:ProductionDetailViewVo;
      
      private var _billboardDetailViewProxy:MainLayerProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _storage:SharedObject;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _formulaProxy:FormulaProxy;
      
      private var _intervalId:uint;
      
      private var _intervalRunning:Boolean;
      
      private var _instantFinishCosts:Array;
      
      public function ProductionPopupMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._storage = SharedObject.getLocal(OptionsMenuProxy.NAME);
            if(_loc1_)
            {
               this._billboardDetailViewProxy = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
               if(!_loc2_)
               {
                  this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                  if(_loc1_)
                  {
                     sendNotification(VirtualTaskNotificationInterest.PRODUCTIONLAYER_OPENED);
                     if(_loc2_)
                     {
                     }
                  }
                  sendNotification(ApplicationNotificationConstants.HUD_SWITCH_RESCOURCE,ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                  if(_loc1_)
                  {
                     facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.addListener();
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§push(ProductionPopup.START_PRODUCTION);
               if(_loc2_ || _loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.handleStartProduction);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                        §§push(ProductionPopup.INSTANT_PRODUCTION);
                        if(!(_loc1_ && _loc1_))
                        {
                           §§pop().addEventListener(§§pop(),this.handleInstantProduction);
                           if(_loc2_ || _loc1_)
                           {
                              addr183:
                              §§push(this.component);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(ProductionPopup.STOP_PRODUCTION);
                                 if(!_loc1_)
                                 {
                                    §§pop().addEventListener(§§pop(),this.handleStopProduction);
                                    if(_loc1_)
                                    {
                                    }
                                    addr249:
                                    §§push(this.component);
                                    §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                                 }
                              }
                              §§pop().addEventListener(Event.CLOSE,this.handleClose);
                              if(_loc2_)
                              {
                                 addr190:
                                 §§push(this.component);
                                 if(_loc2_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr249);
                              }
                           }
                           addr222:
                           §§push(this.component);
                           if(_loc2_)
                           {
                              addr233:
                              §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 addr242:
                                 §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                                 if(!_loc1_)
                                 {
                                    §§goto(addr249);
                                 }
                                 §§goto(addr254);
                              }
                           }
                           §§goto(addr249);
                        }
                        addr169:
                        §§pop().addEventListener(§§pop(),this.handleClose);
                        if(_loc1_ && _loc2_)
                        {
                        }
                        §§goto(addr254);
                     }
                     addr199:
                     §§push("openBalanceFeature");
                     if(_loc2_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleOpenBalanceFeature);
                        if(!_loc1_)
                        {
                           §§push(this.component);
                           if(!_loc1_)
                           {
                              addr211:
                              §§push("openCurrencyFeature");
                           }
                        }
                        §§goto(addr249);
                     }
                     §§pop().addEventListener(§§pop(),this.handleOpenCurrencyFeature);
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr222);
                     }
                     §§goto(addr249);
                  }
                  §§push(this.component);
                  if(!_loc1_)
                  {
                     §§goto(addr183);
                  }
                  §§goto(addr211);
               }
               §§pop().addEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
               addr254:
               return;
            }
            addr107:
            §§push(UpgradeProgressComponent.BUY_DD);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().addEventListener(§§pop(),this.handleBuyDD);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(UpgradeProgressComponent.BUY_UPGRADE);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr242);
                  }
                  §§goto(addr199);
               }
               §§goto(addr190);
            }
            §§pop().addEventListener(§§pop(),this.handleBuyUpgrade);
            if(!_loc1_)
            {
               §§push(this.component);
               if(_loc2_ || _loc1_)
               {
                  addr160:
                  §§push(TimerBarComponent.EVENT_TIMER_UP);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr169);
                  }
                  §§goto(addr242);
               }
               §§goto(addr233);
            }
            §§goto(addr249);
         }
         §§push(this.component);
         if(!(_loc1_ && _loc2_))
         {
            §§push(UpgradeProgressComponent.UPGRADE_BUILDING);
            if(_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.handleUpgradeBuilding);
               if(!_loc1_)
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                     §§goto(addr107);
                  }
                  §§goto(addr160);
               }
               §§goto(addr222);
            }
            §§goto(addr107);
         }
         §§goto(addr233);
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
         }
      }
      
      private function handleOpenBalanceFeature(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc2_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = {};
         if(_loc3_)
         {
            _loc2_.feature = FeatureScreenProxy.FEATURE_BALANCE;
            if(_loc3_ || Boolean(this))
            {
               _loc2_.quest = false;
               if(_loc3_)
               {
               }
               §§goto(addr62);
            }
         }
         sendNotification(ApplicationNotificationConstants.OPEN_FEATURESCREEN,_loc2_);
         addr62:
      }
      
      private function handleOpenCurrencyFeature(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = {};
         if(!_loc3_)
         {
            _loc2_.feature = QuestGFXIDLayerConstants.BIG_FEATURE_PRODUCTION_POINTS;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc2_.quest = false;
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN,_loc2_);
         addr63:
      }
      
      private function handleUpgradeBuilding(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(this)))
         {
            param1.stopPropagation();
            if(_loc4_ && Boolean(param1))
            {
            }
            var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            var _loc3_:BillboardObject = _loc2_.getObjectByVo(this._productionData.productionFieldObjectVo) as BillboardObject;
            §§goto(addr40);
         }
         this._soundProxy.playButtonClick();
         addr40:
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_CONSTRUCTION_LAYER,_loc3_);
         }
      }
      
      private function handleBuyDD(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function handleBuyUpgrade(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            param1.stopImmediatePropagation();
            if(!_loc3_)
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(_loc2_)
               {
                  sendNotification(ApplicationNotificationConstants.INSTANT_UPGRADE_REQUEST,this._productionData.productionFieldObjectVo.buildingDTO.id);
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.handleClose();
         addr62:
      }
      
      private function handleStartProduction(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._soundProxy.playButtonClick();
            if(_loc3_)
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_REQUEST_PRODUCTION,{
                  "building":this._productionData.productionFieldObjectVo,
                  "good":this.component.data.productionOptions[this.component.currentGoodIndex],
                  "boost":false
               });
               if(_loc3_ || Boolean(param1))
               {
                  sendNotification(ApplicationNotificationConstants.SHOW_PRODUCTION_FLOATER,{
                     "pro":this._productionData.productionFieldObjectVo,
                     "good":this.component.data.productionOptions[this.component.currentGoodIndex]
                  });
                  if(!(_loc2_ && _loc2_))
                  {
                     sendNotification(ApplicationNotificationConstants.SHOW_PRODUCTION_ANIMATION,{
                        "buildingId":this._productionData.productionFieldObjectVo.buildingDTO.id,
                        "isEvent":this.component.data.productionOptions[this.component.currentGoodIndex].config.isEventGood
                     });
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.handleClose();
         }
      }
      
      private function handleInstantProduction(param1:Event) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:* = NaN;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc6_:Object = null;
         var _loc7_:PhaseDTO = null;
         var _loc2_:FormulaProxy = facade.retrieveProxy(FormulaProxy.NAME) as FormulaProxy;
         var _loc3_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(!_loc9_)
         {
            if(this._productionData.harvestEndTime != 0)
            {
               _loc6_ = {};
               _loc6_.buildingId = this._productionData.productionFieldObjectVo.buildingDTO.id;
               if(!(_loc9_ && Boolean(param1)))
               {
                  _loc6_.boost = true;
               }
               _loc7_ = this.getRunningPhase();
               if(_loc7_)
               {
                  if(_loc8_ || Boolean(this))
                  {
                     _loc6_.phaseId = _loc7_.config.phaseId;
                     if(_loc9_)
                     {
                     }
                     addr327:
                  }
                  §§push(_loc2_.getInstantFinishCostForProductionPhase(_loc7_.config,_loc7_));
                  if(_loc8_)
                  {
                     §§push(§§pop());
                     if(_loc8_ || Boolean(param1))
                     {
                        _loc4_ = §§pop();
                        if(_loc9_ && Boolean(this))
                        {
                        }
                     }
                  }
                  addr258:
                  §§push(§§pop() == -1);
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     §§push(!§§pop());
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        if(§§pop())
                        {
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              §§pop();
                              if(_loc8_ || Boolean(this))
                              {
                                 addr294:
                                 §§push(_loc3_.realCurrency >= _loc4_);
                              }
                              §§goto(addr327);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_BOOSTPHASE,_loc6_);
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           this.clearTimerCostInterval();
                           if(_loc8_)
                           {
                              §§goto(addr327);
                           }
                        }
                     }
                  }
                  else
                  {
                     facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                  }
               }
               else
               {
                  _loc5_ = this.getConfigPhase(this.component.data.currentProductionIndex);
                  if(_loc5_)
                  {
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        §§push(_loc2_.getInstantFinishCostForProductionPhase(_loc5_));
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           §§push(§§pop());
                        }
                        _loc4_ = §§pop();
                     }
                  }
               }
               §§push(_loc4_);
               if(_loc8_)
               {
                  §§goto(addr258);
               }
               §§goto(addr294);
            }
            §§goto(addr334);
         }
         _loc5_ = this.getConfigPhase(this.component.data.currentProductionIndex);
         if(_loc5_)
         {
            if(_loc8_)
            {
               §§push(_loc2_.getInstantFinishCostForProductionPhase(_loc5_));
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(_loc8_)
                  {
                     _loc4_ = §§pop();
                     if(_loc8_)
                     {
                     }
                     §§goto(addr154);
                  }
               }
               addr106:
               if(§§pop() >= _loc4_)
               {
                  if(_loc8_)
                  {
                  }
               }
               else
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                  if(!(_loc9_ && Boolean(_loc2_)))
                  {
                     addr154:
                     §§goto(addr334);
                  }
               }
               §§goto(addr334);
            }
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_REQUEST_PRODUCTION,{
               "building":this._productionData.productionFieldObjectVo,
               "good":this.component.data.productionOptions[this.component.currentGoodIndex],
               "boost":true
            });
            if(!(_loc9_ && Boolean(this)))
            {
               this.clearTimerCostInterval();
               if(_loc8_)
               {
                  addr140:
               }
               addr334:
               this.handleClose();
               return;
            }
            §§goto(addr154);
         }
         §§push(_loc4_);
         if(!_loc9_)
         {
            §§push(§§pop() == -1);
            if(_loc8_)
            {
               §§push(!§§pop());
               if(_loc8_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(_loc9_ && Boolean(param1))
                     {
                     }
                  }
               }
               §§goto(addr106);
            }
            §§pop();
            if(!(_loc9_ && Boolean(param1)))
            {
               §§push(_loc3_.realCurrency);
            }
            §§goto(addr140);
         }
         §§goto(addr106);
      }
      
      private function handleStopProduction(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._soundProxy.playButtonClick();
            if(!_loc3_)
            {
               this.clearTimerCostInterval();
               if(_loc2_)
               {
                  facade.sendNotification(MiniLayerConstants.OPEN_MINI_PRODUCTION_CANCEL,this._productionData.productionFieldObjectVo);
               }
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return super.mediatorName;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.PRODUCTION_BUILDING_STATE_CHANGED,ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.PRODUCTIONPOINTS_CHANGED,ApplicationNotificationConstants.ENERGY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(param1))
         {
            §§push(ApplicationNotificationConstants.PRODUCTION_BUILDING_STATE_CHANGED);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(_loc2_);
               if(!(_loc4_ && _loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(_loc4_)
                        {
                           addr102:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                     if(_loc4_)
                     {
                     }
                     addr165:
                     if(§§pop() !== _loc2_)
                     {
                        §§push(5);
                     }
                  }
                  §§goto(addr175);
                  if(_loc3_)
                  {
                     addr170:
                  }
                  §§goto(addr175);
               }
               addr139:
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     addr154:
                     §§push(3);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        addr162:
                     }
                  }
                  §§goto(addr175);
               }
               else
               {
                  §§goto(addr165);
                  §§push(ApplicationNotificationConstants.ENERGY_CHANGED);
               }
               §§goto(addr167);
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(1);
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr102);
                     }
                     else
                     {
                        §§goto(addr170);
                     }
                  }
                  else
                  {
                     §§goto(addr154);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
                  if(!_loc4_)
                  {
                     §§push(_loc2_);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     §§goto(addr139);
                  }
                  addr131:
                  §§push(_loc2_);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr139);
                  }
                  §§goto(addr165);
               }
               §§goto(addr175);
            }
            if(§§pop() === §§pop())
            {
               if(_loc4_)
               {
               }
               §§goto(addr175);
            }
            else
            {
               §§push(ApplicationNotificationConstants.PRODUCTIONPOINTS_CHANGED);
               if(!_loc4_)
               {
                  §§goto(addr131);
               }
               §§goto(addr165);
            }
         }
         §§push(2);
         if(_loc4_ && _loc3_)
         {
            §§goto(addr162);
         }
         addr175:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
               this.saveCurrentGoodIndex();
               if(_loc3_ || Boolean(_loc2_))
               {
                  this.setData(this._billboardDetailViewProxy.getProductionDetailViewVo(this._productionData.productionFieldObjectVo));
                  if(_loc3_)
                  {
                  }
                  break;
               }
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._productionData = param1 as ProductionDetailViewVo;
            if(!(_loc2_ && Boolean(param1)))
            {
               this.component.data = this._productionData;
               if(_loc3_ || _loc3_)
               {
                  this.setTimerCost();
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr70);
         }
         this.startTimerCostInterval();
         addr70:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.saveCurrentGoodIndex();
            if(!_loc1_)
            {
               this.removeListener();
               if(_loc1_)
               {
               }
               §§goto(addr53);
            }
         }
         this.clearTimerCostInterval();
         if(!(_loc1_ && _loc2_))
         {
            super.onRemove();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr53);
         }
         facade.sendNotification(VirtualTaskNotificationInterest.PRODUCTIONLAYER_CLOSED);
         addr53:
      }
      
      private function saveCurrentGoodIndex() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(Boolean(this._productionData));
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr60:
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     this._storage.data[this._productionData.productionFieldObjectVo.buildingDTO.id] = this.component.currentGoodIndex;
                  }
               }
            }
            §§pop();
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr60);
               §§push(Boolean(this._storage));
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(!_loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(this.component);
                     if(!_loc2_)
                     {
                        §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                        if(!_loc2_)
                        {
                           §§pop().removeEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
                           addr117:
                           if(!(_loc2_ && Boolean(this)))
                           {
                              addr180:
                              §§push(this.component);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(ProductionPopup.START_PRODUCTION);
                                 if(_loc1_)
                                 {
                                    §§pop().removeEventListener(§§pop(),this.handleStartProduction);
                                    if(!_loc2_)
                                    {
                                       §§push(this.component);
                                       if(_loc1_)
                                       {
                                       }
                                    }
                                    addr130:
                                    §§push(this.component);
                                    if(_loc2_)
                                    {
                                    }
                                    §§pop().removeEventListener(Event.CLOSE,this.handleClose);
                                    addr232:
                                    if(!_loc2_)
                                    {
                                       addr203:
                                       §§push(this.component);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr219:
                                          §§push("openBalanceFeature");
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§pop().removeEventListener(§§pop(),this.handleOpenBalanceFeature);
                                             if(_loc1_)
                                             {
                                             }
                                             §§goto(addr238);
                                          }
                                          §§goto(addr235);
                                       }
                                       addr234:
                                       addr235:
                                       §§pop().removeEventListener(§§pop(),this.handleOpenCurrencyFeature);
                                       addr238:
                                       return;
                                       §§push("openCurrencyFeature");
                                    }
                                    §§goto(addr234);
                                    §§push(this.component);
                                 }
                              }
                              §§push(TimerBarComponent.EVENT_TIMER_UP);
                           }
                           §§push(this.component);
                           if(_loc1_)
                           {
                              §§push(UpgradeProgressComponent.UPGRADE_BUILDING);
                              if(_loc1_)
                              {
                              }
                              addr138:
                              §§pop().removeEventListener(§§pop(),this.handleBuyDD);
                              if(_loc1_ || _loc1_)
                              {
                                 §§push(this.component);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    addr157:
                                    §§push(UpgradeProgressComponent.BUY_UPGRADE);
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       addr166:
                                       §§pop().removeEventListener(§§pop(),this.handleBuyUpgrade);
                                       if(_loc1_)
                                       {
                                       }
                                       §§goto(addr232);
                                    }
                                 }
                                 §§goto(addr219);
                              }
                           }
                           §§goto(addr180);
                        }
                        addr125:
                        §§pop().removeEventListener(§§pop(),this.handleUpgradeBuilding);
                        if(_loc1_)
                        {
                           §§goto(addr130);
                        }
                        §§goto(addr238);
                     }
                     §§push(UpgradeProgressComponent.BUY_DD);
                     if(!_loc2_)
                     {
                        §§goto(addr138);
                     }
                     §§goto(addr166);
                  }
                  §§push(this.component);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr180);
                  }
                  §§goto(addr219);
               }
               §§pop().removeEventListener(§§pop(),this.handleClose);
               if(_loc1_)
               {
               }
               §§goto(addr130);
            }
            §§push(ProductionPopup.INSTANT_PRODUCTION);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().removeEventListener(§§pop(),this.handleInstantProduction);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§push(ProductionPopup.STOP_PRODUCTION);
                     if(!_loc2_)
                     {
                        §§pop().removeEventListener(§§pop(),this.handleStopProduction);
                        if(!_loc2_)
                        {
                           §§goto(addr117);
                        }
                        §§goto(addr203);
                     }
                     §§goto(addr125);
                  }
                  §§goto(addr157);
               }
               §§goto(addr130);
            }
            §§goto(addr138);
         }
         §§push(this.component);
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr130);
         }
         §§goto(addr203);
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1.cid);
         if(_loc5_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(_loc5_ || Boolean(this))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc5_ || Boolean(this))
            {
            }
            §§goto(addr80);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":0,
            "pt":_loc3_,
            "type":param1.callerType
         },NAME);
         addr80:
      }
      
      private function component_HIDE_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      public function get component() : ProductionPopup
      {
         return super.viewComponent as ProductionPopup;
      }
      
      private function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._resourceProxy);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr60:
               §§push(this._resourceProxy);
            }
            return §§pop();
         }
         this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr60);
      }
      
      private function get formulaProxy() : FormulaProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._formulaProxy);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     this._formulaProxy = facade.retrieveProxy(FormulaProxy.NAME) as FormulaProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._formulaProxy;
         return §§pop();
      }
      
      private function setTimerCost() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc1_:Object = {};
         if(_loc5_ || Boolean(this))
         {
            _loc1_.rcStock = this.resourceProxy.realCurrency;
            if(_loc5_ || Boolean(this))
            {
               if(this._instantFinishCosts == null)
               {
                  if(_loc6_)
                  {
                  }
                  addr51:
                  _loc3_ = 0;
               }
               §§goto(addr111);
            }
            this._instantFinishCosts = [];
            if(_loc5_)
            {
               §§goto(addr51);
            }
         }
         while(_loc3_ < this.component.data.productionOptions.length)
         {
            _loc4_ = this.getConfigPhase(_loc3_);
            if(_loc4_)
            {
               if(_loc5_ || Boolean(this))
               {
                  §§push(this._instantFinishCosts);
                  if(_loc5_)
                  {
                     §§push(_loc3_);
                     if(!_loc6_)
                     {
                        §§pop()[§§pop()] = this.formulaProxy.getInstantFinishCostForProductionPhase(_loc4_);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                        }
                     }
                  }
                  addr99:
                  §§pop()[§§pop()] = -1;
                  if(!_loc5_)
                  {
                     continue;
                  }
               }
               _loc3_++;
               continue;
            }
            §§push(this._instantFinishCosts);
            §§goto(addr99);
            §§push(_loc3_);
         }
         addr111:
         var _loc2_:PhaseDTO = this.getRunningPhase();
         if(_loc5_ || Boolean(this))
         {
            if(_loc2_)
            {
               if(_loc5_ || Boolean(this))
               {
               }
            }
            §§goto(addr158);
         }
         this._instantFinishCosts[this.component.data.currentProductionIndex] = this.formulaProxy.getInstantFinishCostForProductionPhase(_loc2_.config,_loc2_);
         if(_loc5_ || Boolean(_loc1_))
         {
            §§goto(addr158);
         }
         addr158:
         _loc1_.cost = this._instantFinishCosts;
         if(_loc5_)
         {
            this.component.instantFinishData = _loc1_;
         }
      }
      
      private function getRunningPhase() : PhaseDTO
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:PhaseDTO = null;
         var _loc4_:ConfigOutputDTO = null;
         §§push(this.component.data.currentProductionIndex);
         if(!_loc10_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(!_loc10_)
         {
            §§push(_loc1_);
            if(_loc9_ || _loc2_)
            {
               if(§§pop() == -1)
               {
                  if(!(_loc10_ && Boolean(this)))
                  {
                     §§push(0);
                  }
               }
            }
            _loc1_ = §§pop();
         }
         var _loc2_:ProductionGoodObjectVo = this.component.data.productionOptions[_loc1_];
         for each(_loc3_ in this._productionData.productionFieldObjectVo.activePhases)
         {
            if(!_loc10_)
            {
               var _loc7_:int = 0;
               if(!_loc10_)
               {
                  var _loc8_:* = _loc3_.config.listEntryOutputs;
                  loop1:
                  while(true)
                  {
                     for each(_loc4_ in _loc8_)
                     {
                        §§push(_loc4_.goodConfig);
                        if(!_loc10_)
                        {
                           §§push(§§pop());
                           if(_loc10_)
                           {
                              §§pop();
                              if(_loc9_ || _loc1_)
                              {
                                 §§push(_loc4_.goodConfig);
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc10_)
                              {
                              }
                           }
                           addr129:
                           if(§§pop())
                           {
                              if(!_loc10_)
                              {
                                 break loop1;
                              }
                           }
                           continue loop1;
                           break loop1;
                        }
                        §§goto(addr129);
                        §§push(§§pop().id == _loc2_.config.id);
                     }
                  }
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function getConfigPhase(param1:int) : ConfigPhaseDTO
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:ConfigPhaseDTO = null;
         var _loc4_:ConfigOutputDTO = null;
         if(_loc9_ || Boolean(_loc3_))
         {
            §§push(param1);
            if(_loc9_ || Boolean(param1))
            {
               if(§§pop() == -1)
               {
                  if(_loc9_)
                  {
                     §§push(0);
                  }
               }
            }
            param1 = §§pop();
         }
         var _loc2_:ProductionGoodObjectVo = this.component.data.productionOptions[param1];
         if(_loc9_)
         {
            if(!this._productionData.productionFieldObjectVo.buildingDTO.config)
            {
            }
            §§goto(addr158);
         }
         for each(_loc3_ in this._productionData.productionFieldObjectVo.buildingDTO.config.activePhases)
         {
            if(_loc9_)
            {
               var _loc7_:int = 0;
               if(_loc9_ || Boolean(_loc3_))
               {
                  var _loc8_:* = _loc3_.listEntryOutputs;
                  loop1:
                  while(true)
                  {
                     for each(_loc4_ in _loc8_)
                     {
                        §§push(_loc4_.goodConfig);
                        if(!(_loc10_ && Boolean(_loc2_)))
                        {
                           addr145:
                           §§push(§§pop());
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 if(!_loc10_)
                                 {
                                    §§pop();
                                    if(_loc9_ || Boolean(param1))
                                    {
                                       §§push(_loc4_.goodConfig);
                                    }
                                    break loop1;
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(!_loc10_)
                              {
                                 break loop1;
                              }
                           }
                           continue loop1;
                        }
                        §§goto(addr145);
                        §§push(§§pop().id == _loc2_.config.id);
                     }
                  }
                  return _loc3_;
               }
            }
         }
         addr158:
         return null;
      }
      
      private function startTimerCostInterval() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PhaseDTO = this.getRunningPhase();
         if(_loc3_ || _loc3_)
         {
            if(_loc1_ == null)
            {
               if(!_loc2_)
               {
                  this.clearTimerCostInterval();
                  if(_loc3_)
                  {
                  }
               }
               return;
            }
            if(!this._intervalRunning)
            {
               if(!_loc2_)
               {
                  this._intervalRunning = true;
                  if(_loc3_)
                  {
                  }
               }
               this._intervalId = setInterval(this.setTimerCost,1000);
            }
         }
      }
      
      private function clearTimerCostInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            if(this._intervalRunning)
            {
               if(_loc2_)
               {
                  this._instantFinishCosts = null;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr52);
         }
         clearInterval(this._intervalId);
         if(_loc2_)
         {
            this._intervalRunning = false;
         }
         addr52:
      }
   }
}

