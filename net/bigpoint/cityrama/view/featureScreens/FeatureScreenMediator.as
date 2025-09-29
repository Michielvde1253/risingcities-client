package net.bigpoint.cityrama.view.featureScreens
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureScreenVo;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.view.architectBook.ArchitectBookMediator;
   import net.bigpoint.cityrama.view.featureScreens.ui.components.FeatureScreenPopup;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FeatureScreenMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "FeatureScreenMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "FeatureScreenMediator";
      }
      
      private var _featureData:FeatureScreenVo;
      
      private var _questProxy:QuestProxy;
      
      private var _mainMenuePopedUpProxy:MainMenuPopedUpProxy;
      
      private var _openedByQuest:Boolean;
      
      private var _onTopOfArchBook:Boolean;
      
      private var _architectBookMediator:ArchitectBookMediator;
      
      public function FeatureScreenMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
            if(_loc3_ || Boolean(this))
            {
               this._mainMenuePopedUpProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
               if(_loc3_)
               {
               }
               §§goto(addr62);
            }
         }
         this.component.addEventListener(Event.CLOSE,this.finalCall);
         addr62:
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.component.removeEventListener(Event.CLOSE,this.finalCall);
            if(!(_loc3_ && _loc2_))
            {
               if(this._onTopOfArchBook)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr92);
               }
            }
            this._architectBookMediator.component.sideMenuComponent.visible = true;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr89);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         if(_loc2_ || _loc2_)
         {
            this._architectBookMediator = null;
            if(!(_loc3_ && _loc2_))
            {
               addr89:
               this._onTopOfArchBook = false;
               §§goto(addr92);
            }
         }
         addr92:
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(param1)
            {
               if(_loc2_)
               {
                  this._featureData = param1.feature;
                  if(_loc2_ || Boolean(this))
                  {
                     this._openedByQuest = param1.quest;
                     if(!(_loc3_ && _loc3_))
                     {
                        this.component.data = this._featureData;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     this.checkForArchBook();
                  }
               }
            }
         }
      }
      
      public function get component() : FeatureScreenPopup
      {
         return super.viewComponent as FeatureScreenPopup;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc2_)
            {
               this._questProxy = QuestProxy(facade.retrieveProxy(QuestProxy.NAME));
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this._openedByQuest)
            {
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§push(this._questProxy);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§pop().currentScreenQuestConfigId);
                     if(_loc3_)
                     {
                        addr80:
                        §§push(§§pop());
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc1_ = §§pop();
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              §§push(this._questProxy);
                           }
                        }
                        _loc2_ = §§pop();
                        if(_loc3_)
                        {
                        }
                     }
                     addr79:
                     §§goto(addr80);
                     §§push(§§pop());
                  }
                  §§push(§§pop().currentScreenTaskConfigId);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr80);
               }
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_QUEST_TASK_PROCESS,{
                  "questConfigId":_loc1_,
                  "taskConfigId":_loc2_,
                  "questType":QuestSystemTypeConstants.TUTORIAL
               });
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               §§goto(addr121);
            }
         }
         this.finalCall(null);
         if(_loc3_ || Boolean(_loc1_))
         {
            super.onRemove();
         }
         addr121:
      }
      
      private function checkForArchBook() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._mainMenuePopedUpProxy.activePoppupConnectedWithMainMenu == ArchitectBookMediator.NAME)
            {
               if(_loc2_ && Boolean(this))
               {
               }
               addr68:
               §§push(this._architectBookMediator);
               if(_loc1_)
               {
                  addr117:
                  §§push(§§pop().component);
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        addr113:
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(this._architectBookMediator);
                           if(_loc1_ || _loc1_)
                           {
                           }
                           addr115:
                           §§push(§§pop().component);
                        }
                        §§goto(addr115);
                        §§push(this._architectBookMediator);
                     }
                  }
                  §§pop().sideMenuComponent.visible = false;
               }
               §§push(§§pop().component);
               if(!_loc2_)
               {
                  §§push(§§pop().sideMenuComponent);
                  if(_loc1_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr113);
                        }
                     }
                  }
               }
               §§goto(addr117);
            }
            §§goto(addr119);
         }
         this._architectBookMediator = facade.retrieveMediator(ArchitectBookMediator.NAME) as ArchitectBookMediator;
         if(_loc1_)
         {
            §§push(this._architectBookMediator);
            if(_loc1_)
            {
               if(§§pop() != null)
               {
                  if(!_loc2_)
                  {
                     this._onTopOfArchBook = true;
                     if(_loc1_ || Boolean(this))
                     {
                        §§goto(addr68);
                     }
                  }
               }
               addr119:
               return;
            }
            §§goto(addr117);
         }
         §§goto(addr113);
      }
   }
}

