package net.bigpoint.cityrama.view.featureScreens
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.featureScreens.vo.BigFeatureScreenVO;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.view.architectBook.ArchitectBookMediator;
   import net.bigpoint.cityrama.view.featureScreens.ui.components.BigFeatureScreenPopup;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BigFeatureScreenMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "BigFeatureScreenMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "BigFeatureScreenMediator";
      }
      
      private var _featureData:BigFeatureScreenVO;
      
      private var _questProxy:QuestProxy;
      
      private var _mainMenuePopedUpProxy:MainMenuPopedUpProxy;
      
      private var _openedByQuest:Boolean;
      
      private var _onTopOfArchBook:Boolean;
      
      private var _architectBookMediator:ArchitectBookMediator;
      
      public function BigFeatureScreenMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
            if(_loc4_)
            {
               this._mainMenuePopedUpProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
               if(_loc4_ || Boolean(param2))
               {
                  this.component.addEventListener(Event.CLOSE,this.finalCall);
               }
            }
         }
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.component.removeEventListener(Event.CLOSE,this.finalCall);
            if(_loc3_ || _loc2_)
            {
               if(this._onTopOfArchBook)
               {
                  if(_loc3_ || _loc3_)
                  {
                     this._architectBookMediator.component.sideMenuComponent.visible = true;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
               if(_loc2_)
               {
               }
            }
            §§goto(addr83);
         }
         this._architectBookMediator = null;
         if(!_loc2_)
         {
            this._onTopOfArchBook = false;
         }
         addr83:
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._featureData = param1.feature;
                  if(!_loc2_)
                  {
                     this._openedByQuest = param1.quest;
                     if(_loc3_ || _loc3_)
                     {
                        this.component.data = this._featureData;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.checkForArchBook();
            }
         }
      }
      
      public function get component() : BigFeatureScreenPopup
      {
         return super.viewComponent as BigFeatureScreenPopup;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRegister();
            if(!(_loc2_ && _loc1_))
            {
               this._questProxy = QuestProxy(facade.retrieveProxy(QuestProxy.NAME));
            }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = NaN;
         var _loc2_:Number = NaN;
         if(_loc4_)
         {
            if(this._openedByQuest)
            {
               if(_loc4_ || Boolean(_loc1_))
               {
                  §§push(this._questProxy);
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     addr70:
                     §§push(§§pop().currentScreenQuestConfigId);
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§push(§§pop());
                        if(!_loc3_)
                        {
                           _loc1_ = §§pop();
                           if(_loc4_)
                           {
                              §§push(this._questProxy);
                           }
                        }
                     }
                     _loc2_ = §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_QUEST_TASK_PROCESS,{
                           "questConfigId":_loc1_,
                           "taskConfigId":_loc2_,
                           "questType":QuestSystemTypeConstants.TUTORIAL
                        });
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§push(§§pop().currentScreenTaskConfigId);
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr70);
               }
            }
            this.finalCall(null);
            if(_loc4_ || Boolean(_loc1_))
            {
            }
            §§goto(addr117);
         }
         super.onRemove();
         addr117:
      }
      
      private function checkForArchBook() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._mainMenuePopedUpProxy.activePoppupConnectedWithMainMenu == ArchitectBookMediator.NAME)
            {
               addr73:
               if(!(_loc2_ && _loc1_))
               {
                  this._architectBookMediator = facade.retrieveMediator(ArchitectBookMediator.NAME) as ArchitectBookMediator;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr93:
                  §§push(this._architectBookMediator);
                  if(_loc1_ || Boolean(this))
                  {
                     addr109:
                     §§push(§§pop().component);
                     if(!_loc2_)
                     {
                        addr122:
                        §§push(§§pop().sideMenuComponent);
                        if(_loc1_)
                        {
                           if(§§pop())
                           {
                              if(_loc1_)
                              {
                                 addr118:
                                 §§push(this._architectBookMediator);
                              }
                           }
                        }
                        §§pop().visible = false;
                     }
                     addr121:
                     §§goto(addr122);
                     §§push(§§pop().sideMenuComponent);
                  }
                  §§goto(addr121);
                  §§push(§§pop().component);
               }
               §§push(this._architectBookMediator);
               if(!_loc2_)
               {
                  §§push(§§pop().component);
                  if(_loc1_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr93);
                        }
                     }
                  }
                  §§goto(addr121);
               }
               §§goto(addr109);
            }
            §§goto(addr124);
         }
         §§push(this._architectBookMediator);
         if(!_loc2_)
         {
            if(§§pop() != null)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._onTopOfArchBook = true;
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr73);
                  }
                  §§goto(addr118);
               }
               §§goto(addr93);
            }
            addr124:
            return;
         }
         §§goto(addr93);
      }
   }
}

