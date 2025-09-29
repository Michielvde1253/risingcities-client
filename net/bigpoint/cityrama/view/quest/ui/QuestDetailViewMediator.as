package net.bigpoint.cityrama.view.quest.ui
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.detailViews.QuestGUIProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestTaskVo;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.quest.QuestTabProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.events.LinkedTextEvent;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestDetailTaskComponent;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestDetailViewComponent;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestTabbedPopup;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class QuestDetailViewMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "QuestDetailViewMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "QuestDetailViewMediator";
         if(_loc1_ || _loc1_)
         {
         }
         §§goto(addr42);
      }
      
      public static const UI_LINE_ID:uint = 0;
      
      if(!(_loc2_ && QuestDetailViewMediator))
      {
         §§goto(addr42);
      }
      addr42:
      
      private static const UI_MEDIATOR_NAME:String = UserInterfaceInfoLayerMediator.NAME + NAME;
      
      private var _component:QuestDetailViewComponent;
      
      private var _tabP:QuestTabProxy;
      
      private var _qGP:QuestGUIProxy;
      
      private var _sP:SoundProxy;
      
      public function QuestDetailViewMediator(param1:String, param2:QuestTabbedPopup)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            super(param1,param2);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(!this._component)
            {
               if(_loc2_ || Boolean(this))
               {
                  this._component = new QuestDetailViewComponent();
                  if(_loc1_)
                  {
                  }
                  addr92:
                  this.addListener();
               }
            }
            facade.removeMediator(UI_MEDIATOR_NAME);
            if(!_loc1_)
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this.component.uiInfolayerAlignmentLine],this));
               if(!(_loc1_ && _loc2_))
               {
                  this.setDetailData();
                  if(_loc1_)
                  {
                  }
               }
            }
            this.container.contentGroup.addElement(this.component);
            if(_loc2_)
            {
               §§goto(addr92);
            }
         }
      }
      
      private function setDetailData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.component.data = this.tabProxy.currentQuest;
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().addEventListener(§§pop(),this.showRewardUIInfoLayer);
                  if(_loc1_)
                  {
                     §§push(this.component);
                     if(_loc1_ || _loc1_)
                     {
                        §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                        if(_loc1_)
                        {
                           §§pop().addEventListener(§§pop(),this.hideRewardUiInfoLayer);
                           if(_loc1_)
                           {
                              §§push(this.component);
                              if(_loc2_)
                              {
                              }
                              addr161:
                              §§pop().addEventListener(LinkedTextEvent.LINK_CLICKED,this.handleLinkClicked);
                           }
                           addr86:
                           §§push(this.component);
                           if(_loc2_ && _loc1_)
                           {
                           }
                           addr143:
                           §§push(QuestDetailTaskComponent.EVENT_DEPOSIT);
                           if(_loc2_ && _loc2_)
                           {
                           }
                           §§goto(addr161);
                        }
                        addr99:
                        §§pop().addEventListener(§§pop(),this.handleGetRealCurrency);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(this.component);
                           if(_loc1_ || _loc1_)
                           {
                              §§push(QuestDetailTaskComponent.EVENT_SKIP_TASK);
                              if(!_loc2_)
                              {
                                 §§pop().addEventListener(§§pop(),this.handleSkipTask);
                                 if(_loc1_ || _loc2_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr143);
                        }
                     }
                     §§push(QuestDetailViewComponent.EVENT_COLLECT_REWARD);
                     if(_loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.handleCollectRewards);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr86);
                        }
                     }
                  }
                  §§goto(addr164);
               }
               §§pop().addEventListener(§§pop(),this.handleDeposit);
               if(_loc1_)
               {
                  §§goto(addr161);
                  §§push(this.component);
               }
               addr164:
               return;
            }
            §§push(QuestDetailTaskComponent.EVENT_GET_RC);
            if(!_loc2_)
            {
               §§goto(addr99);
            }
            §§goto(addr161);
         }
         §§push(this.component);
         if(_loc1_)
         {
            §§goto(addr86);
         }
         §§goto(addr161);
      }
      
      private function handleLinkClicked(param1:LinkedTextEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(param1.linkType == LinkedTextEvent.LINK_TYPE_PLAYFIELDITEM);
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§push(§§pop());
                     if(!_loc3_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§pop();
                              addr106:
                              if(!_loc3_)
                              {
                                 §§push(param1.linkParams);
                                 if(!_loc3_)
                                 {
                                    §§push(§§pop());
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                    addr103:
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 addr100:
                                 §§goto(addr103);
                                 §§push(§§pop().length > 0);
                              }
                              sendNotification(ApplicationNotificationConstants.OPEN_ITEM_IN_ARCHITECT_BOOK,param1.linkParams[0]);
                           }
                        }
                     }
                     addr75:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr103);
                  }
                  §§goto(addr75);
                  §§push(§§pop());
               }
               §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr100);
                  §§push(param1.linkParams);
               }
               §§goto(addr106);
            }
         }
      }
      
      private function handleDeposit(param1:Event) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:QuestTaskVo = null;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         if(!(_loc6_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(_loc6_ && Boolean(param1))
            {
            }
            §§goto(addr188);
         }
         if(param1.target is QuestDetailTaskComponent)
         {
            if(_loc5_ || Boolean(param1))
            {
               _loc2_ = QuestDetailTaskComponent(param1.target).data;
            }
            §§goto(addr188);
         }
         if(_loc2_)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               addr112:
               §§push(_loc2_.neededItemDepositAmount);
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§push(_loc2_.depositedItemAmount);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(§§pop() - §§pop());
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(!_loc6_)
                        {
                           _loc3_ = §§pop();
                           if(_loc5_)
                           {
                           }
                        }
                     }
                  }
                  addr127:
                  if(§§pop() < §§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           addr133:
                           §§push(§§pop());
                           if(_loc6_ && Boolean(this))
                           {
                           }
                           addr150:
                           if(§§pop() > 0)
                           {
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 sendNotification(ApplicationNotificationConstants.QUEST_DEPOSIT_TASK,{
                                    "taskId":_loc2_.configQuestTaskId,
                                    "questConfigId":_loc2_.questId,
                                    "questType":QuestSystemTypeConstants.TUTORIAL,
                                    "category":_loc2_.depositType,
                                    "amount":_loc4_,
                                    "itemCid":_loc2_.depositItemConfigId
                                 });
                              }
                           }
                        }
                        addr141:
                        _loc4_ = §§pop();
                        if(_loc6_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr150);
                  §§push(_loc4_);
               }
               §§push(§§pop());
               if(!_loc6_)
               {
                  _loc4_ = §§pop();
                  if(!_loc6_)
                  {
                     §§push(_loc3_);
                     if(_loc5_ || Boolean(this))
                     {
                        addr126:
                        §§goto(addr127);
                        §§push(_loc4_);
                     }
                     §§goto(addr141);
                  }
               }
               §§goto(addr133);
            }
            §§push(_loc2_.currentDepositStock);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§goto(addr112);
            }
            §§goto(addr126);
         }
         addr188:
      }
      
      private function handleSkipTask(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:QuestTaskVo = null;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(this)))
            {
               if(param1.target is QuestDetailTaskComponent)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr54);
            }
            _loc2_ = QuestDetailTaskComponent(param1.target).data;
            §§goto(addr54);
         }
         sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_QUEST_ELEMENT_INSTANT_FINISH,{
            "elementId":_loc2_.configQuestTaskId,
            "questId":_loc2_.questId,
            "questType":_loc2_.questSubType
         });
         addr54:
         if(_loc2_)
         {
            if(_loc4_)
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
         }
      }
      
      private function handleGetRealCurrency(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr31);
         }
         sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         addr31:
      }
      
      private function handleCollectRewards(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.stopPropagation();
            if(!_loc2_)
            {
               this.triggerDrops();
            }
         }
      }
      
      private function triggerDrops() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:DropIconVO = null;
         var _loc4_:DropInfoVo = null;
         var _loc1_:Point = new Point(this.component.width / 2,this.component.height / 2);
         _loc1_ = this.component.localToGlobal(_loc1_);
         var _loc2_:* = 0;
         if(!_loc7_)
         {
            §§push(this.tabProxy);
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               §§push(§§pop().currentQuest);
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§goto(addr90);
               }
               addr86:
               addr90:
               §§push(Boolean(§§pop().drops));
               if(!(_loc7_ && Boolean(_loc1_)))
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(_loc2_)))
                     {
                        §§pop();
                        if(_loc8_)
                        {
                           §§push(this.tabProxy);
                        }
                     }
                  }
               }
               if(!§§pop())
               {
               }
               addr262:
               TweenMax.delayedCall(_loc2_,this.closeLayerOnCollect);
               return;
               §§push(§§pop().drops.length > 0);
            }
            §§goto(addr86);
            §§push(§§pop().currentQuest);
         }
         for each(_loc4_ in this.tabProxy.currentQuest.drops)
         {
            §§push(_loc4_.type);
            if(!_loc7_)
            {
               §§push(ServerOutputConstants.GOOD);
               if(_loc8_)
               {
                  addr165:
                  if(§§pop() == §§pop())
                  {
                     if(!_loc7_)
                     {
                        _loc3_ = new DropIconVO(_loc4_.gfxId.toString(),_loc1_);
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           TweenMax.delayedCall(_loc2_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc3_]);
                           if(_loc8_)
                           {
                           }
                           addr159:
                           continue;
                        }
                        §§push(_loc2_);
                        if(_loc8_)
                        {
                           §§push(§§pop() + 0.1);
                           if(_loc7_)
                           {
                           }
                           addr158:
                           _loc2_ = §§pop();
                           §§goto(addr159);
                        }
                        §§goto(addr158);
                        §§push(§§pop());
                     }
                  }
                  else
                  {
                     §§push(_loc4_.type);
                  }
                  _loc3_ = new DropIconVO(_loc4_.type,_loc1_);
                  if(_loc8_)
                  {
                     TweenMax.delayedCall(_loc2_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc3_]);
                     if(!_loc7_)
                     {
                        §§push(_loc2_);
                        if(_loc8_ || Boolean(this))
                        {
                           §§push(§§pop() + 0.1);
                           if(_loc7_)
                           {
                           }
                           addr198:
                           _loc2_ = §§pop();
                        }
                        §§goto(addr198);
                        §§push(§§pop());
                     }
                  }
                  continue;
               }
               addr164:
               if(§§pop() == §§pop())
               {
                  §§goto(addr165);
               }
               else
               {
                  _loc3_ = new DropIconVO(_loc4_.type,_loc1_);
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     TweenMax.delayedCall(_loc2_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,_loc3_]);
                     if(_loc7_ && Boolean(_loc3_))
                     {
                        continue;
                     }
                  }
                  §§push(_loc2_);
                  if(_loc8_ || Boolean(this))
                  {
                     §§push(§§pop() + 0.1);
                     if(_loc7_ && Boolean(_loc1_))
                     {
                     }
                     addr255:
                     _loc2_ = §§pop();
                     continue;
                  }
                  §§goto(addr255);
                  §§push(§§pop());
               }
            }
            §§goto(addr164);
            §§push(ServerTagConstants.GOOD_KEY);
         }
         if(!_loc7_)
         {
            §§goto(addr262);
         }
         §§goto(addr90);
      }
      
      private function closeLayerOnCollect() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            sendNotification(ApplicationNotificationConstants.QUEST_COLLECTREWARD,this.tabProxy.currentQuest.questID);
            if(_loc2_ || _loc1_)
            {
               this.component.dispatchEvent(new Event(Event.CLOSE,true,true));
            }
         }
      }
      
      private function hideRewardUiInfoLayer(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr24);
         }
         sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         addr24:
      }
      
      private function showRewardUIInfoLayer(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc3_)
         {
            param1.stopPropagation();
         }
         §§push(param1.cid);
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!_loc5_)
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc4_)
            {
            }
            §§goto(addr83);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":0,
            "pt":_loc3_,
            "type":param1.callerType
         },NAME);
         addr83:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.QUEST_LAYER_DATA_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(param1)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(0);
                        if(!_loc3_)
                        {
                           addr112:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
                     if(_loc3_)
                     {
                     }
                     addr107:
                     if(§§pop() !== _loc2_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr117);
                  if(!_loc4_)
                  {
                     §§goto(addr112);
                  }
                  §§goto(addr117);
               }
               addr81:
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr117);
               }
               else
               {
                  §§goto(addr107);
                  §§push(ApplicationNotificationConstants.QUEST_LAYER_DATA_CHANGED);
               }
               §§goto(addr109);
            }
            §§push(_loc2_);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr81);
            }
            §§goto(addr107);
         }
         §§push(1);
         if(_loc4_ && Boolean(this))
         {
            §§goto(addr112);
         }
         addr117:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
               this.updateData();
               if(_loc3_ || Boolean(this))
               {
                  break;
               }
         }
      }
      
      private function updateData() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuestDetailViewVo = this.layerProxy.getQuestDetailViewVo(this.tabProxy.currentQuest.questID);
         if(!_loc2_)
         {
            this.tabProxy.currentQuest = _loc1_;
            if(_loc3_)
            {
               if(_loc1_.isQuestComplete)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr67);
               }
               §§goto(addr65);
            }
         }
         this.soundProxy.playQuestReward();
         if(_loc3_ || _loc3_)
         {
            addr65:
            this.setDetailData();
            §§goto(addr67);
         }
         addr67:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.onRemove();
            if(_loc1_ || _loc2_)
            {
               this.removeListener();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
               if(_loc2_ || _loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.showRewardUIInfoLayer);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(this.component);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                        if(_loc2_)
                        {
                           §§pop().removeEventListener(§§pop(),this.hideRewardUiInfoLayer);
                           if(!_loc1_)
                           {
                              §§push(this.component);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§push(QuestDetailViewComponent.EVENT_COLLECT_REWARD);
                                 if(_loc2_)
                                 {
                                    §§pop().removeEventListener(§§pop(),this.handleCollectRewards);
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       §§push(this.component);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          §§push(QuestDetailTaskComponent.EVENT_GET_RC);
                                          if(_loc1_ && Boolean(this))
                                          {
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        addr128:
                        §§pop().removeEventListener(§§pop(),this.handleSkipTask);
                        if(_loc1_ && Boolean(this))
                        {
                        }
                        §§goto(addr175);
                     }
                     §§goto(addr154);
                  }
                  addr138:
                  §§push(this.component);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr154);
                  }
                  §§goto(addr170);
               }
               §§pop().removeEventListener(§§pop(),this.handleGetRealCurrency);
               if(_loc1_)
               {
               }
               §§goto(addr138);
            }
            §§goto(addr119);
         }
         §§push(this.component);
         if(_loc2_ || _loc1_)
         {
            addr119:
            §§push(QuestDetailTaskComponent.EVENT_SKIP_TASK);
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr128);
            }
            §§goto(addr154);
         }
         addr154:
         §§push(QuestDetailTaskComponent.EVENT_DEPOSIT);
         if(_loc2_)
         {
            §§pop().removeEventListener(§§pop(),this.handleDeposit);
            if(_loc2_ || Boolean(this))
            {
               addr170:
               §§push(this.component);
               §§push(LinkedTextEvent.LINK_CLICKED);
            }
            §§goto(addr175);
         }
         §§pop().removeEventListener(§§pop(),this.handleLinkClicked);
         addr175:
      }
      
      private function get container() : QuestTabbedPopup
      {
         return super.viewComponent as QuestTabbedPopup;
      }
      
      public function get component() : QuestDetailViewComponent
      {
         return this._component;
      }
      
      private function get tabProxy() : QuestTabProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._tabP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr39:
               §§push(this._tabP);
            }
            return §§pop();
         }
         this._tabP = facade.retrieveProxy(QuestTabProxy.NAME) as QuestTabProxy;
         §§goto(addr39);
      }
      
      private function get layerProxy() : QuestGUIProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._qGP);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc2_)
                  {
                     this._qGP = facade.retrieveProxy(QuestGUIProxy.NAME) as QuestGUIProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._qGP;
         return §§pop();
      }
      
      private function get soundProxy() : SoundProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._sP);
            if(_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._sP);
            }
            return §§pop();
         }
         this._sP = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
         §§goto(addr43);
      }
   }
}

