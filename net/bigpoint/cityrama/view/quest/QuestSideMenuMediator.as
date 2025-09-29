package net.bigpoint.cityrama.view.quest
{
   import flash.events.Event;
   import flash.geom.Point;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.detailViews.QuestGUIProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.quest.QuestTabProxy;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.quest.ui.QuestTabbedBookMediator;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestSideItemRenderer;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestSideMenu;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestTabbedPopup;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestToolTipComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.supportClasses.ItemRenderer;
   
   public class QuestSideMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "QuestSideMenuMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "QuestSideMenuMediator";
      }
      
      private var _point:Point;
      
      private var _tooltip:QuestToolTipComponent;
      
      private var _soundProxy:SoundProxy;
      
      private var _questGUIProxy:QuestGUIProxy;
      
      private var _serverStorageProxy:ServerStorageProxy;
      
      public function QuestSideMenuMediator(param1:QuestSideMenu)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.onRegister();
            if(_loc1_ || _loc2_)
            {
               this._questGUIProxy = facade.retrieveProxy(QuestGUIProxy.NAME) as QuestGUIProxy;
               if(_loc1_)
               {
                  this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr78);
               }
            }
            §§goto(addr76);
         }
         this._serverStorageProxy = facade.retrieveProxy(ServerStorageProxy.NAME) as ServerStorageProxy;
         if(!_loc2_)
         {
            this.component.data = this._questGUIProxy.getQuestSideDetailVo();
            if(!_loc2_)
            {
               addr76:
               this.setupListeners();
               §§goto(addr78);
            }
         }
         addr78:
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§push(QuestSideItemRenderer.QUEST_SIDE_ITEM_CLICKED);
               if(!_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.handleItemClicked);
                  if(_loc2_)
                  {
                     §§push(this.component);
                     if(_loc1_)
                     {
                     }
                     addr70:
                     §§pop().addEventListener(QuestSideItemRenderer.SHOW_QUEST_INFOLAYER,this.handleShowToolTip);
                  }
                  §§goto(addr73);
               }
               §§goto(addr56);
            }
            §§push(QuestSideItemRenderer.HIDE_QUEST_INFOLAYER);
            if(_loc2_ || Boolean(this))
            {
               addr56:
               §§pop().addEventListener(§§pop(),this.handleHideToolTip);
               if(_loc2_ || _loc2_)
               {
               }
               addr73:
               return;
            }
         }
         §§goto(addr70);
         §§push(this.component);
      }
      
      private function handleHideToolTip(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            param1.stopPropagation();
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr40);
         }
         this.component.elementContainer.removeAllElements();
         addr40:
      }
      
      private function handleShowToolTip(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            param1.stopPropagation();
            if(_loc4_)
            {
            }
            §§goto(addr24);
         }
         this.component.elementContainer.removeAllElements();
         addr24:
         var _loc2_:ItemRenderer = param1.target as ItemRenderer;
         var _loc3_:Point = new Point(_loc2_.width,_loc2_.height / 2);
         _loc3_ = _loc2_.localToGlobal(_loc3_);
         _loc3_ = this.component.elementContainer.globalToLocal(_loc3_);
         if(_loc5_ || Boolean(_loc2_))
         {
            this._point = _loc3_;
            if(_loc5_)
            {
               this._tooltip = new QuestToolTipComponent();
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§push(this._tooltip);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§pop().minWidth = 320;
                     if(_loc4_ && Boolean(_loc3_))
                     {
                     }
                  }
                  addr131:
                  §§pop().addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleTipCreationComplete);
                  if(_loc4_ && Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr179);
            }
            §§push(this._tooltip);
            if(!_loc4_)
            {
               §§pop().data = _loc2_.data as QuestDetailViewVo;
               if(_loc5_)
               {
                  §§push(this._tooltip);
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr131);
               }
            }
            §§pop().visible = false;
            if(_loc5_ || Boolean(param1))
            {
               §§goto(addr131);
               §§push(this._tooltip);
            }
         }
         this.component.elementContainer.addElement(this._tooltip);
         if(_loc5_ || Boolean(this))
         {
            if(!this._serverStorageProxy.isQuestViewed(QuestDetailViewVo(_loc2_.data).questID))
            {
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§goto(addr179);
               }
            }
         }
         addr179:
         sendNotification(ApplicationNotificationConstants.QUEST_VIEWED,QuestDetailViewVo(_loc2_.data).questID);
      }
      
      private function handleTipCreationComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§push(this._tooltip);
            if(_loc2_)
            {
               §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleTipCreationComplete);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(this._tooltip);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr66);
               }
            }
            §§pop().x = this._point.x + 5;
            if(!_loc3_)
            {
               §§push(this._tooltip);
               if(_loc2_)
               {
                  §§goto(addr66);
               }
               §§goto(addr87);
            }
         }
         addr87:
         §§pop().visible = true;
         addr66:
         §§pop().y = -2 + this._point.y - this._tooltip.height / 2;
         if(_loc2_ || _loc3_)
         {
         }
         this._tooltip;
      }
      
      private function handleItemClicked(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            param1.stopPropagation();
            if(_loc3_ || _loc3_)
            {
               this._soundProxy.playButtonClick();
            }
         }
         var _loc2_:QuestDetailViewVo = param1.target.data as QuestDetailViewVo;
         if(!_loc4_)
         {
            this.openQuestPopup(_loc2_.questID);
         }
      }
      
      private function openQuestPopup(param1:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(!(_loc5_ && Boolean(param1)))
         {
            _loc2_.modal = true;
            if(!_loc5_)
            {
               _loc2_.viewClass = QuestTabbedPopup;
               if(_loc6_)
               {
               }
               addr47:
               _loc2_.mediatorName = QuestTabbedBookMediator.NAME;
            }
            _loc2_.mediatorClass = QuestTabbedBookMediator;
            if(!(_loc5_ && _loc3_))
            {
               §§goto(addr47);
            }
         }
         var _loc3_:Object = {};
         var _loc4_:QuestDetailViewVo = this._questGUIProxy.getQuestDetailViewVo(param1);
         if(_loc6_ || Boolean(_loc3_))
         {
            _loc3_.quest = _loc4_;
            if(_loc6_ || Boolean(_loc2_))
            {
               _loc3_.index = QuestTabProxy.QUEST_DETAIL_TAB_INDEX;
               if(!_loc5_)
               {
                  §§push(_loc4_.isQuestComplete);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc6_ || Boolean(this))
                        {
                           this._soundProxy.playQuestReward();
                           if(_loc6_)
                           {
                           }
                        }
                     }
                     _loc2_.data = _loc3_;
                     if(_loc6_)
                     {
                     }
                     addr147:
                     §§push(this._serverStorageProxy.isQuestViewed(param1));
                  }
                  if(!§§pop())
                  {
                     if(_loc6_ || Boolean(this))
                     {
                        addr159:
                        sendNotification(ApplicationNotificationConstants.QUEST_VIEWED,param1);
                     }
                  }
                  return;
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc2_);
            if(_loc5_ && Boolean(param1))
            {
            }
            §§goto(addr159);
         }
         facade.sendNotification(ApplicationNotificationConstants.QUEST_LAYER_OPENED);
         if(_loc6_ || Boolean(this))
         {
            §§goto(addr147);
         }
         §§goto(addr159);
      }
      
      override public function getMediatorName() : String
      {
         return QuestSideMenuMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.QUEST_STATE_CHANGED,ApplicationNotificationConstants.SHOW_GUI,ApplicationNotificationConstants.QUEST_SYSTEM_INITIALIZED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(param1))
         {
            §§push(ApplicationNotificationConstants.QUEST_STATE_CHANGED);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.QUEST_SYSTEM_INITIALIZED);
                     if(_loc4_)
                     {
                     }
                     addr145:
                     if(§§pop() !== _loc2_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr155);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr155);
               }
               addr119:
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(1);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        addr142:
                     }
                  }
                  §§goto(addr155);
               }
               else
               {
                  §§goto(addr145);
                  §§push(ApplicationNotificationConstants.SHOW_GUI);
               }
               §§goto(addr147);
            }
            §§push(_loc2_);
            if(_loc3_)
            {
               §§goto(addr119);
            }
            §§goto(addr145);
         }
         §§push(0);
         if(!_loc3_)
         {
            §§goto(addr142);
         }
         addr155:
         switch(§§pop())
         {
            case 0:
            case 1:
               §§push(this.component);
               if(!_loc3_)
               {
                  §§pop().visible = param1.getBody();
                  addr67:
                  if(_loc3_)
                  {
                     addr81:
                     this.component.invalidateProperties();
                     if(_loc3_)
                     {
                     }
                  }
                  break;
               }
               §§pop().data = this._questGUIProxy.getQuestSideDetailVo();
               if(!(_loc4_ && Boolean(param1)))
               {
                  sendNotification(ApplicationNotificationConstants.QUEST_LAYER_DATA_CHANGED);
                  if(!_loc4_)
                  {
                     break;
                  }
               }
               addr84:
               break;
            case 2:
               if(facade.hasMediator(WelcomeScreenMediator.NAME))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     return;
                  }
               }
               else
               {
                  §§push(this.component);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr67);
                  }
                  §§goto(addr81);
               }
               §§goto(addr84);
         }
      }
      
      public function get component() : QuestSideMenu
      {
         return super.viewComponent as QuestSideMenu;
      }
      
      public function kill() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.component.visible = false;
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               §§push(QuestSideItemRenderer.QUEST_SIDE_ITEM_CLICKED);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§pop().removeEventListener(§§pop(),this.handleItemClicked);
                  if(!_loc1_)
                  {
                     §§push(this.component);
                     if(_loc2_ || _loc2_)
                     {
                        §§push(QuestSideItemRenderer.HIDE_QUEST_INFOLAYER);
                        if(_loc2_)
                        {
                        }
                        addr75:
                        §§pop().removeEventListener(§§pop(),this.handleShowToolTip);
                        if(!_loc1_)
                        {
                           addr80:
                           super.onRemove();
                        }
                     }
                  }
                  return;
               }
               §§pop().removeEventListener(§§pop(),this.handleHideToolTip);
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr80);
            }
            addr73:
            §§goto(addr75);
            §§push(QuestSideItemRenderer.SHOW_QUEST_INFOLAYER);
         }
         §§goto(addr73);
         §§push(this.component);
      }
   }
}

