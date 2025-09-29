package net.bigpoint.cityrama.controller.friend
{
   import flash.display.StageDisplayState;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.LayoutProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.friendBook.FriendPopupMediator;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBook;
   import net.bigpoint.cityrama.view.mainMenu.MainMenuMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenFriendBookCommand extends SimpleCommand
   {
      public function OpenFriendBookCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc6_:PopupSettingsVo = null;
         var _loc2_:String = "messages";
         if(_loc8_ || Boolean(param1))
         {
            if(param1.getBody() != null)
            {
               if(!_loc7_)
               {
                  if(param1.getBody() is String)
                  {
                     if(_loc8_)
                     {
                     }
                  }
               }
               _loc2_ = param1.getBody() as String;
            }
         }
         var _loc3_:MainMenuMediator = facade.retrieveMediator(MainMenuMediator.NAME) as MainMenuMediator;
         var _loc4_:LayoutProxy = facade.retrieveProxy(LayoutProxy.NAME) as LayoutProxy;
         if(_loc4_.displayState == StageDisplayState.FULL_SCREEN)
         {
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               _loc4_.inFullScreenBeforeOpenFriendBook = true;
               if(_loc8_)
               {
                  _loc4_.changeDisplayState();
               }
            }
         }
         var _loc5_:FriendPopupMediator = facade.retrieveMediator(FriendPopupMediator.NAME) as FriendPopupMediator;
         if(!_loc5_)
         {
            if(_loc8_)
            {
               _loc6_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
               _loc6_.modal = true;
               if(_loc8_)
               {
                  _loc6_.viewClass = FriendBook;
                  if(_loc7_ && Boolean(param1))
                  {
                  }
                  §§goto(addr131);
               }
               _loc6_.mediatorClass = FriendPopupMediator;
               if(_loc8_)
               {
                  _loc6_.mediatorName = FriendPopupMediator.NAME;
                  if(!_loc7_)
                  {
                     §§goto(addr131);
                  }
                  §§goto(addr148);
               }
               §§goto(addr131);
            }
         }
         else
         {
            _loc5_.setData(_loc2_);
         }
         §§push(_loc3_.component);
         if(_loc8_)
         {
            §§push(§§pop().friends);
            if(_loc8_)
            {
               if(!§§pop().selected)
               {
                  addr203:
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     §§push(_loc3_.component);
                     if(_loc8_ || Boolean(param1))
                     {
                     }
                     addr205:
                     §§push(§§pop().friends);
                  }
                  §§goto(addr205);
                  §§push(_loc3_.component);
               }
               §§goto(addr131);
            }
            addr207:
            §§pop().selected = true;
            §§goto(addr131);
         }
         §§push(§§pop().friends);
         if(_loc8_ || Boolean(_loc2_))
         {
            §§push(false);
            if(!(_loc7_ && Boolean(param1)))
            {
               §§pop().dispatchChangeFlag = §§pop();
               if(!_loc7_)
               {
                  §§goto(addr203);
               }
               addr131:
               _loc6_.data = _loc2_;
               if(_loc8_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc6_);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     addr148:
                  }
               }
               return;
            }
         }
         §§goto(addr207);
      }
   }
}

