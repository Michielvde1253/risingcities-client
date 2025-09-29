package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.vo.EventQuestVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.quest.QuestSystemTaskTargetTypeConstants;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestTaskDTO;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.components.CitySquareDepositItemRenderer;
   import net.bigpoint.cityrama.view.miniLayer.ui.CitysquareDepositMinilayer;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CitysquareDepositMinilayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "CitysquareDepositMinilayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "CitysquareDepositMinilayerMediator";
      }
      
      private var _goodStockProxy:PlayerGoodsStockProxy;
      
      public function CitysquareDepositMinilayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._goodStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
            if(_loc1_ && _loc2_)
            {
            }
            addr60:
            §§push(this.component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                  if(!_loc1_)
                  {
                     §§push(this.component);
                     if(_loc1_ && _loc2_)
                     {
                     }
                     addr145:
                     §§push(CitySquareDepositItemRenderer.PLUS_CLICKED_FOR_MARKET);
                     if(_loc2_ || Boolean(this))
                     {
                        addr154:
                        §§pop().addEventListener(§§pop(),this.handlePlusClicked);
                        if(_loc1_)
                        {
                        }
                        §§goto(addr166);
                     }
                  }
                  addr161:
                  §§push(this.component);
                  §§push(CitysquareDepositMinilayer.DEPOSIT_CLICKED);
               }
               §§pop().addEventListener(§§pop(),this.onDepositClicked);
               addr166:
               return;
            }
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
            if(!(_loc1_ && Boolean(this)))
            {
               §§pop().addEventListener(§§pop(),this.component_ITEM_OVERHandler);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop().addEventListener(Event.CLOSE,this.handleClose);
                     if(!(_loc1_ && _loc1_))
                     {
                        addr134:
                        §§push(this.component);
                        if(!_loc1_)
                        {
                           §§goto(addr145);
                        }
                     }
                  }
               }
               §§goto(addr161);
            }
            §§goto(addr154);
         }
         facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
         if(_loc2_ || _loc1_)
         {
            §§goto(addr60);
         }
         §§goto(addr134);
      }
      
      private function handlePlusClicked(param1:Event) : void
      {
         var event:Event;
         var listdata:Object;
         var goodID:int;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(_loc4_ || Boolean(this))
         {
            §§pop().§§slot[1] = param1;
            if(_loc4_)
            {
               §§push(§§newactivation());
               if(_loc4_)
               {
                  §§pop().§§slot[2] = (this.component.itemList.dataGroup.getElementAt(this.component.itemList.dataGroup.getItemIndicesInView()[0]) as CitySquareDepositItemRenderer).listData;
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§newactivation());
                  }
               }
            }
            try
            {
               addr69:
               ExternalInterface.call("showMarketOffers",goodID);
               if(_loc4_ || _loc2_)
               {
                  addr102:
                  this.handleClose();
               }
            }
            catch(e:Error)
            {
               §§goto(addr102);
            }
            return;
         }
         §§pop().§§slot[3] = int(listdata.goodCid);
         §§goto(addr69);
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      private function onDepositClicked(param1:Event) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:QuestTaskDTO = null;
         var _loc6_:* = NaN;
         if(!_loc10_)
         {
            param1.stopPropagation();
            if(_loc9_ || Boolean(param1))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
               if(_loc10_ && _loc2_)
               {
               }
               §§goto(addr47);
            }
         }
         this.component.removeEventListener(CitysquareDepositMinilayer.DEPOSIT_CLICKED,this.onDepositClicked);
         addr47:
         var _loc2_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         var _loc3_:EventQuestVo = _loc2_.runningEventQuest;
         var _loc4_:Object = (this.component.itemList.dataGroup.getElementAt(this.component.itemList.dataGroup.getItemIndicesInView()[0]) as CitySquareDepositItemRenderer).listData;
         var _loc7_:int = 0;
         var _loc8_:* = _loc3_.currentChallenge.tasks;
         while(true)
         {
            for each(_loc5_ in _loc8_)
            {
               if(_loc5_.taskConfig.questTaskTarget.questTaskItem[0].questTaskItemID != _loc4_.goodCid)
               {
                  continue;
               }
               if(_loc10_ && Boolean(_loc2_))
               {
                  continue;
               }
               §§push(Number(_loc4_.amount));
               if(_loc9_ || Boolean(param1))
               {
                  _loc6_ = §§pop();
                  §§push(_loc6_);
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     addr163:
                     §§push(this._goodStockProxy.getGoodByConfigId(_loc4_.goodCid).playerStock);
                     if(_loc9_)
                     {
                        if(§§pop() > §§pop())
                        {
                           if(_loc9_)
                           {
                              §§push(this._goodStockProxy.getGoodByConfigId(_loc4_.goodCid).playerStock);
                              if(_loc10_ && Boolean(param1))
                              {
                              }
                           }
                           this.component.removeEventListener(Event.CLOSE,this.handleClose);
                           addr199:
                           if(_loc10_)
                           {
                              break;
                           }
                           addr215:
                           facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
                           if(_loc9_ || Boolean(_loc2_))
                           {
                              break;
                           }
                           continue;
                        }
                        addr161:
                        §§push(_loc6_);
                     }
                     if(§§pop() > §§pop())
                     {
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           sendNotification(ApplicationNotificationConstants.QUEST_DEPOSIT_TASK,{
                              "taskId":_loc5_.configQuestTaskID,
                              "questConfigId":_loc3_.quests[0].config.id,
                              "questType":QuestSystemTypeConstants.EVENT,
                              "category":QuestSystemTaskTargetTypeConstants.GOOD,
                              "amount":_loc6_,
                              "itemCid":_loc4_.goodCid
                           });
                           if(_loc10_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr215);
                     }
                     §§goto(addr199);
                  }
                  _loc6_ = §§pop();
                  if(!_loc10_)
                  {
                     §§goto(addr161);
                  }
                  §§goto(addr199);
               }
               §§goto(addr163);
               §§push(0);
            }
            return;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.component.data = param1 as CitySquareDetailViewVo;
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§goto(addr106);
         }
         §§push(this.component);
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(CitySquareDepositItemRenderer.PLUS_CLICKED_FOR_MARKET);
            if(!_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.handlePlusClicked);
               if(_loc1_)
               {
                  §§push(this.component);
                  if(_loc1_)
                  {
                  }
                  §§goto(addr106);
               }
               §§goto(addr113);
            }
            addr69:
            §§pop().removeEventListener(§§pop(),this.onDepositClicked);
            if(_loc1_)
            {
               §§push(this.component);
               if(_loc1_ || _loc2_)
               {
                  §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                  if(_loc1_ || Boolean(this))
                  {
                     addr99:
                     §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
                     if(_loc1_)
                     {
                        §§goto(addr104);
                     }
                     addr106:
                     §§goto(addr108);
                  }
                  addr108:
                  §§push(this.component);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().removeEventListener(Event.CLOSE,this.handleClose);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr104:
                     §§push(this.component);
                  }
                  §§pop().addEventListener(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,this.component_ITEM_OVERHandler);
                  if(_loc1_)
                  {
                     addr113:
                     super.onRemove();
                  }
                  return;
               }
               §§goto(addr106);
            }
            §§goto(addr113);
         }
         §§push(CitysquareDepositMinilayer.DEPOSIT_CLICKED);
         if(_loc1_)
         {
            §§goto(addr69);
         }
         §§goto(addr99);
      }
      
      public function get component() : CitysquareDepositMinilayer
      {
         return super.viewComponent as CitysquareDepositMinilayer;
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Point = null;
         §§push(param1.cid);
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc4_)
         {
            if(param1.target is CitySquareDepositItemRenderer)
            {
               if(_loc4_ || _loc2_)
               {
                  §§push((param1.target as CitySquareDepositItemRenderer).goodCardBoard);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     if(!§§pop())
                     {
                     }
                  }
                  addr61:
                  _loc3_ = §§pop().localToGlobal(new Point());
                  if(_loc4_ || Boolean(param1))
                  {
                     _loc3_.x += (param1.target as CitySquareDepositItemRenderer).goodCardBoard.width / 2;
                     if(_loc4_)
                     {
                     }
                  }
                  sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
                     "cid":_loc2_,
                     "lineId":0,
                     "pt":_loc3_,
                     "type":param1.callerType
                  },NAME);
               }
            }
            return;
         }
         §§goto(addr61);
         §§push((param1.target as CitySquareDepositItemRenderer).goodCardBoard);
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
   }
}

