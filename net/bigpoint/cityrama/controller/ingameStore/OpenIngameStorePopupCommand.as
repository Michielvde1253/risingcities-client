package net.bigpoint.cityrama.controller.ingameStore
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.view.ingameStore.IngameStoreBookMediator;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenIngameStorePopupCommand extends SimpleCommand
   {
      public function OpenIngameStorePopupCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Object = param1.getBody() as Object;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            if(_loc2_)
            {
            }
            §§goto(addr32);
         }
         _loc2_ = new Object();
         addr32:
         var _loc3_:PopupSettingsVo = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
         if(_loc4_ || Boolean(param1))
         {
            _loc3_.modal = true;
            if(!(_loc5_ && Boolean(this)))
            {
               _loc3_.viewClass = IngameStoreBook;
               if(_loc4_)
               {
                  _loc3_.mediatorClass = IngameStoreBookMediator;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     _loc3_.mediatorName = IngameStoreBookMediator.NAME;
                     if(_loc4_)
                     {
                        _loc3_.data = _loc2_;
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
            }
         }
      }
   }
}

